"""Synthesize strict set-intersection proofs. See report 148."""

import argparse
import json
from functools import cache
from itertools import count

from blc import parse
from intersection_check import check
from refine import beta


class Budget(Exception):
    pass


class Clash(Exception):
    pass


def lam(t):
    return type(t) is tuple and len(t) == 1


def simple(t, arena):
    """Solve simple equations with a *new* variable at each free occurrence."""
    equations = {}
    syntax = []
    fresh = count()

    def resolve(x):
        if type(x) is int and x in equations:
            equations[x] = resolve(equations[x])
            return equations[x]
        return x

    def occurs(v, x, seen):
        x = resolve(x)
        if type(x) is int:
            return x == v
        if id(x) in seen:
            return False
        seen.add(id(x))
        return any(occurs(v, y, seen) for y in x)

    def equate(x, y):
        x, y = resolve(x), resolve(y)
        if x is y or type(x) is int and x == y:
            return
        if type(x) is int:
            if occurs(x, y, set()):
                raise Clash
            equations[x] = y
        elif type(y) is int:
            equate(y, x)
        else:
            equate(x[0], y[0])
            equate(x[1], y[1])

    def infer(u, env):
        v = next(fresh)
        if type(u) is int:
            row = (0, env[u] if u < len(env) else v)
        elif lam(u):
            b = infer(u[0], (v,) + env)
            row = (1, (v, syntax[b][1]), b)
        else:
            f, a = (infer(x, env) for x in u)
            equate(syntax[f][1], (syntax[a][1], v))
            row = (2, v, f, a)
        syntax.append(row)
        return len(syntax) - 1

    try:
        infer(t, ())
    except Clash:
        return None

    ground = {}

    def closed(x):
        x = resolve(x)
        if type(x) is int:
            return 0
        if id(x) not in ground:
            ground[id(x)] = arena.arrow((closed(x[0]),), closed(x[1]))
        return ground[id(x)]

    ids = []
    for tag, x, *kids in syntax:
        ids.append(arena.node(tag, closed(x), *(ids[k] for k in kids)))
    return ids[-1]


class Arena:
    def __init__(self, size=5000, *, node_limit=30000):
        self.size = size
        self.node_limit = node_limit
        self.nodes = []
        self.arrows = []
        self.numbers = {}
        self.steps = 0
        self.simple = cache(lambda t: simple(t, self))
        self.uses = cache(self.uses)
        self.free = cache(self.free)

    def arrow(self, domain, result):
        key = (tuple(domain), result)
        if key not in self.numbers:
            self.arrows.append(key)
            self.numbers[key] = len(self.arrows)
        return self.numbers[key]

    def node(self, *row):
        if row not in self.numbers:
            if len(self.nodes) >= self.node_limit:
                raise Budget
            self.numbers[row] = len(self.nodes)
            self.nodes.append(row)
        return self.numbers[row]

    def ty(self, p):
        return self.nodes[p][1]

    def export(self, root):
        live = {root}
        types = {0}
        for j in reversed(range(root + 1)):
            if j in live:
                types.add(self.ty(j))
                live.update(self.nodes[j][2:])
        for i in reversed(range(1, len(self.arrows) + 1)):
            if i in types:
                d, r = self.arrows[i - 1]
                types.update(d)
                types.add(r)
        ts = {x: i for i, x in enumerate(sorted(types))}
        ps = {x: i for i, x in enumerate(sorted(live))}
        arrows = [
            (tuple(ts[x] for x in d), ts[r])
            for i, (d, r) in enumerate(self.arrows, 1)
            if i in ts
        ]
        nodes = [
            (k, ts[x], *(ps[c] for c in kids))
            for i, (k, x, *kids) in enumerate(self.nodes)
            if i in ps
        ]
        return arrows, nodes, ps[root]

    def uses(self, t, p, depth):
        tag, x, *kids = self.nodes[p]
        if tag == 0:
            return frozenset([x] if t == depth else [])
        if tag == 1:
            return self.uses(t[0], kids[0], depth + 1)
        return self.uses(t[0], kids[0], depth).union(
            *(self.uses(t[1], k, depth) for k in kids[1:])
        )

    def free(self, t):
        if type(t) is int:
            return frozenset([t])
        if lam(t):
            return frozenset(i - 1 for i in self.free(t[0]) if i)
        return self.free(t[0]) | self.free(t[1])

    def contract(self, body, arg):
        todo = [beta(body, arg)]
        out = todo[0]
        for _ in range(self.size):
            if not todo:
                return out
            u = todo.pop()
            if type(u) is tuple:
                todo.extend(u)
        raise Budget

    def expand(self, body, arg, p, erased=None):
        """Factor a proof of body[arg] into one proof per distinct demand."""
        demands = {}

        @cache
        def pull(u, j, d):
            kind, x, *kids = self.nodes[j]
            if type(u) is int:
                if u != d:
                    return j
                demands.setdefault(x, j)
                return self.node(0, x)
            if kind == 1:
                return self.node(1, x, pull(u[0], kids[0], d + 1))
            return self.node(
                2, x, pull(u[0], kids[0], d), *(pull(u[1], k, d) for k in kids[1:])
            )

        b = pull(body, p, 0)
        if not demands:
            a = erased(arg) if erased else self.discard(arg)
            if a is not None:
                demands[self.ty(a)] = a
        domain = sorted(demands)
        x = self.ty(p)
        f = self.node(1, self.arrow(domain, x), b)
        return self.node(2, x, f, *(demands[y] for y in domain))

    def discard(self, arg):
        # At an internal redex no new assumptions on ambient binders.
        return None if self.free(arg) else self.simple(arg)

    def reduce_pair(self, policy, f, a):
        return policy != "split" or self.simple((f, a)) is None

    def spine(self, source, strong):
        active = set()

        @cache
        def visit(t):
            if t in active or self.steps > 80:
                raise Budget
            p = self.simple(t)
            if p is not None:
                return p
            active.add(t)
            if lam(t):
                b = visit(t[0])
                d = sorted(self.uses(t[0], b, 0)) or [0]
                p = self.node(1, self.arrow(d, self.ty(b)), b)
            else:
                h = t
                args = []
                while type(h) is tuple and len(h) == 2:
                    args.append(h[1])
                    h = h[0]
                if type(h) is int:
                    ps = [visit(a) for a in args]
                    x = 0
                    for a in ps:
                        x = self.arrow((self.ty(a),), x)
                    p = self.node(0, x)
                    for a in reversed(ps):
                        x = self.arrows[x - 1][1]
                        p = self.node(2, x, p, a)
                else:
                    self.steps += 1
                    arg = args.pop()
                    u = self.contract(h[0], arg)
                    for a in reversed(args):
                        u = (u, a)
                    p = visit(u)
                    tail = []
                    for _ in args:
                        _, x, p, *kids = self.nodes[p]
                        tail.append((x, kids))
                    p = self.expand(h[0], arg, p, visit if strong else None)
                    for x, kids in reversed(tail):
                        p = self.node(2, x, p, *kids)
            active.remove(t)
            return p

        return visit(source)

    def parallel(self, t, policy):
        history = {}
        redex = {}

        def step(u):
            if u in history:
                return history[u]
            if type(u) is int or (policy == "islands" and self.simple(u) is not None):
                return u
            if lam(u):
                v = (step(u[0]),)
            else:
                f, a = map(step, u)
                if lam(f) and self.reduce_pair(policy, f, a):
                    redex[u] = f[0], a
                    v = self.contract(f[0], a)
                else:
                    v = (f, a)
            history[u] = v
            return v

        @cache
        def lift(u, p):
            if u not in history or u == history[u]:
                return p
            if lam(u):
                return self.node(1, self.ty(p), lift(u[0], self.nodes[p][2]))
            if u in redex:
                p = self.expand(*redex[u], p)
            _, x, f, *kids = self.nodes[p]
            return self.node(2, x, lift(u[0], f), *(lift(u[1], k) for k in kids))

        seen = set()
        path = []
        for i in range(15):
            if t in seen:
                break
            seen.add(t)
            p = self.simple(t)
            if p is not None:
                self.steps = i
                for u in reversed(path):
                    p = lift(u, p)
                return p
            path.append(t)
            t = step(t)
            # Even a non-redex parent may contain two expanded subtrees.
            todo = [t]
            for _ in range(self.size):
                if not todo:
                    break
                x = todo.pop()
                if type(x) is tuple:
                    todo.extend(x)
            else:
                raise Budget
        raise Budget


STRATEGIES = ("strong", "spine", "parallel", "islands", "split")


def search(bits, strategy):
    t = parse(bits)
    a = Arena()
    try:
        if strategy in ("strong", "spine"):
            root = a.spine(t, strategy == "strong")
        elif strategy in STRATEGIES:
            root = a.parallel(t, strategy)
        else:
            raise ValueError(strategy)
        proof = a.export(root)
        verdict = check(bits, proof)
        return verdict, a.steps, proof
    except (Budget, RecursionError):
        return None


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--strategy", choices=STRATEGIES, help="try only this strategy")
    cli.add_argument("--proof", action="store_true", help="include the full derivation")
    args = cli.parse_args()
    answer = {"verdict": "unknown"}
    for method in [args.strategy] if args.strategy else STRATEGIES:
        hit = search(args.bits, method)
        if not hit:
            continue
        verdict, steps, proof = hit
        arrows, nodes, root = proof
        answer = {
            "verdict": verdict,
            "method": method,
            "steps": steps,
            "nodes": len(nodes),
            "width": max((len(d) for d, _ in arrows), default=0),
            "root_type_id": nodes[root][1],
        }
        if args.proof:
            answer["proof"] = proof
        if verdict == "strong":
            break
    print(json.dumps(answer))
