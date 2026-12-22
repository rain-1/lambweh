"""Rank inference by memoizing principal simple constraints. See note 154."""

import argparse
import sys
from functools import cache

from blc import parse
from intersections import Budget
from rank_types import Impossible, down


@cache
def free(t):
    if type(t) is int:
        return frozenset([t])
    if len(t) == 1:
        return frozenset(i - 1 for i in free(t[0]) if i)
    return free(t[0]) | free(t[1])


class Local:
    """An equation system for one call. Only simple arrows cross the boundary."""

    __slots__ = ("engine", "instances", "nodes", "parent", "ports")

    def __init__(self, engine):
        self.engine = engine
        self.parent = []
        self.nodes = []
        self.ports = {}
        self.instances = []

    def new(self, node=None):
        j = len(self.nodes)
        self.parent.append(j)
        self.nodes.append(node)
        return j

    def port(self, i):
        if i not in self.ports:
            self.ports[i] = self.new()
        return self.ports[i]

    def find(self, i):
        p = self.parent
        while p[i] != i:
            p[i] = p[p[i]]
            i = p[i]
        return i

    def unify(self, i, j):
        todo = [(i, j)]
        while todo:
            x, y = todo.pop()
            x = self.find(x)
            y = self.find(y)
            if x == y:
                continue
            l, r = self.nodes[x], self.nodes[y]
            if l is None:
                self.parent[x] = y
            else:
                self.parent[y] = x
                if r is not None:
                    todo.append((l[0], r[0]))
                    todo.append((l[1], r[1]))

    def use(self, signature):
        # Each copy is fresh internally. Only port names force equality.
        nodes, ports, root = signature
        self.engine.spend(len(nodes))
        off = len(self.nodes)
        if self.engine.tape is not None:
            self.instances.append(range(off, off + len(nodes)))
        for t in nodes:
            self.new(None if t is None else (t[0] + off, t[1] + off))
        for i, j in ports:
            self.unify(self.port(i), j + off)
        return root + off

    def finish(self, out):
        # Check ALL components first. A hidden infinite type is still fatal.
        graph = []
        ids = {}
        arrows = {}

        def close(x):
            x = self.find(x)
            if x in ids:
                if ids[x] is None:
                    raise Impossible
                return ids[x]
            ids[x] = None
            t = self.nodes[x]
            if t is not None:
                t = (close(t[0]), close(t[1]))
                if t in arrows:
                    ids[x] = arrows[t]
                    return ids[x]
                arrows[t] = len(graph)
            ids[x] = len(graph)
            graph.append(t)
            return ids[x]

        root = close(out)
        ports = tuple((i, close(x)) for i, x in self.ports.items())
        sig = tuple(graph), ports, root
        for j in range(len(self.nodes)):
            close(j)
        self.engine.spend(len(graph))
        if self.engine.tape is not None:
            maps = [[close(j) for j in block] for block in self.instances]
            self.engine.tape.append((graph, len(sig[0]), ports, root, maps))
        return sig


class Machine:
    def __init__(self, k, limit, cut=True, *, tape=None, volume=None, weak=False):
        self.k = k
        self.limit = limit
        self.cut = cut
        self.weak = weak
        self.tape = tape
        self.max_volume = volume if volume is not None else limit * 12
        self.closures = []
        self.index = {}
        self.memo = {}
        self.fresh = 0
        self.hits = 0
        self.calls = 0
        self.volume = 0
        self.visits = 0
        self.stack_cost = 0

    def spend(self, n):
        self.volume += n
        if self.volume > self.max_volume:
            raise Budget

    def closure(self, t, env):
        fv = free(t)
        if not fv:
            env = ()
        elif len(env) != len(fv):
            env = tuple(env[i] if i in fv else None for i in range(max(fv) + 1))
        key = t, env
        if key not in self.index:
            self.index[key] = len(self.closures)
            self.closures.append(key)
        return self.index[key]

    def visit(self, c, d, stack=()):
        key = c, d, stack
        if key in self.memo:
            self.hits += 1
            sig, weight = self.memo[key]
            self.visits += weight
            return sig
        self.calls += 1
        self.stack_cost += len(stack)
        if self.calls > self.limit or self.stack_cost > self.limit * 150:
            raise Budget
        start = self.visits
        self.visits += 1
        t, env = self.closures[c]
        sig = self.infer(t, env, d, stack)
        self.memo[key] = sig, self.visits - start
        return sig

    def infer(self, t, env, d, stack):
        if self.cut and stack:
            i = 0
            while d and i < len(stack):
                i += 1
                if stack[i - 1][1] == 0:
                    break
            if i < len(stack):
                s = Local(self)
                op = s.use(self.visit(self.closure(t, env), d, stack[:i]))
                for arg, _ in stack[i:]:
                    a = s.use(self.visit(arg, 0))
                    y = s.new()
                    s.unify(op, s.new((a, y)))
                    op = y
                return s.finish(op)
        if type(t) is int:
            cap, thunk = env[t]
            if cap >= 0:
                h = min(cap, d)
                if thunk is not None:
                    return self.visit(thunk, h, stack)
            else:
                h = 0
            s = Local(self)
            op = s.port(cap) if cap < 0 else None
            for arg, after in stack:
                a = s.use(self.visit(arg, down(h)))
                if op is not None:
                    y = s.new()
                    s.unify(op, s.new((a, y)))
                    op = y
                h = min(h, after)
            return s.finish(op if op is not None else s.new())

        if len(t) == 2:
            slot = self.closure(t[1], env), d
            return self.visit(self.closure(t[0], env), self.k, (slot,) + stack)

        arg, after = stack[0] if stack else (None, d)
        used = 0 in free(t[0])
        if d:
            binding = down(d), arg
            if self.cut and arg is not None:
                # Inline a forwarding binding, keeping the tighter ceiling.
                sub, outer = self.closures[arg]
                if type(sub) is int:
                    ceiling, ptr = outer[sub]
                    binding = min(ceiling, down(d)), ptr
        else:
            self.fresh -= 1
            binding = self.fresh, None
        body = self.closure(t[0], (binding,) + env)
        if d and (arg is None or used or self.weak):
            return self.visit(body, min(d, after), stack[1:])
        s = Local(self)
        if arg is not None:
            operand = s.use(self.visit(arg, down(d)))
            if not d:
                s.unify(operand, s.port(binding[0]))
        y = s.use(self.visit(body, min(d, after), stack[1:]))
        if not d:
            x = s.port(binding[0])
            del s.ports[binding[0]]
            if arg is None:
                y = s.new((x, y))
        return s.finish(y)


def decide(bits, k, limit=18000, cut=True, *, volume=None, weak=False):
    if k < 0:
        raise ValueError(k)
    a = Machine(k if k != 1 else 0, limit, cut, volume=volume, weak=weak)
    try:
        a.visit(a.closure(parse(bits), ()), a.k)
        result = "yes"
    except Impossible:
        result = "no"
    except (Budget, RecursionError):
        result = "unknown"
    return result, a.calls, a.hits, a.volume, a.visits


if __name__ == "__main__":
    sys.setrecursionlimit(50000)
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("start", type=int)
    cli.add_argument("--limit", type=int, default=18000)
    cli.add_argument(
        "--weak",
        action="store_true",
        help="seek only a full normal form, permitting erasure",
    )
    args = cli.parse_args()
    print("rank status states cache_hits volume visits_on_success")
    for k in range(args.start, max(args.start, 24) + 1):
        if k == 1:
            continue
        stats = decide(args.bits, k, args.limit, volume=600000, weak=args.weak)
        print(k, *stats[:-1], stats[-1] if stats[0] == "yes" else "-", flush=True)
        if stats[0] != "no":
            break
