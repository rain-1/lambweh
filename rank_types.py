"""Rank-directed inference for the top-free strict intersection rules (note 151)."""

import argparse
import json
import sys

from blc import parse
from intersection_check import check, require
from intersections import Arena, Budget


class Impossible(Exception):
    """Finite obstruction at this rank."""


def rank(proof):
    """Maximum arrow rank in a top-free derivation, atom at zero."""
    ranks = [0]
    for domain, result in proof[0]:
        require(domain)
        h = max(int(len(domain) > 1), *(ranks[x] for x in domain))
        ranks.append(max(ranks[result], h + 1 if h else 0))
    return max(ranks)


def down(h):
    return h - 1 if h > 2 else 0


class Slot:
    """One pending operand. The caller limits the type AFTER it is applied."""

    __slots__ = ("after", "arg", "env", "proofs")

    def __init__(self, arg, env, after):
        self.arg = arg
        self.env = env
        self.after = after
        self.proofs = []


class Binding:
    """Exactly one of a shared simple unknown, an independent use or a thunk."""

    __slots__ = ("cap", "mono", "slot", "uses")

    def __init__(self, cap, slot, mono):
        self.cap = cap
        self.slot = slot
        self.mono = mono
        self.uses = []


class Infer:
    def __init__(self, k, limit):
        self.k = k
        self.limit = limit
        self.calls = 0
        self.types = []
        self.nodes = []
        self.eqs = []

    def fresh(self, expr=None):
        self.types.append(expr)
        return len(self.types) - 1

    def node(self, tag, ty, *args):
        self.nodes.append((tag, ty, *args))
        return len(self.nodes) - 1

    def ty(self, p):
        return self.nodes[p][1]

    def demand(self, slot, cap, stack=()):
        p = self.visit(slot.arg, slot.env, cap, stack)
        slot.proofs.append(p)
        return self.ty(p)

    def visit(self, t, env, d, stack):
        """Return a proof of t and fill the pending slots in place."""
        self.calls += 1
        if self.calls > self.limit:
            raise Budget
        if type(t) is int:
            b = env[t]
            h = min(d, b.cap)
            if b.slot is not None:
                # The actual operand gets an independent typing at every use.
                x = self.demand(b.slot, h, stack)
            else:
                # A neutral head has no preassigned domain. One premise per
                # operand suffices. Only a simple head can be shared.
                chain = []
                for slot in stack:
                    chain.append(self.demand(slot, down(h)))
                    h = min(h, slot.after)
                x = self.fresh()
                for a in reversed(chain):
                    x = self.fresh(((a,), x))
                if b.mono is not None:
                    self.eqs.append((x, b.mono))
            b.uses.append(x)
            return self.node(0, x)
        if len(t) == 2:
            slot = Slot(t[1], env, d)
            f = self.visit(t[0], env, self.k, (slot,) + stack)
            _, result = self.types[self.ty(f)]
            return self.node(2, result, f, *slot.proofs)

        slot = stack[0] if stack else None
        after = min(d, slot.after) if slot else d
        if d == 0:
            mono = self.fresh()
            if slot:
                self.eqs.append((mono, self.demand(slot, 0)))
            b = Binding(0, None, mono)
            dom = [mono]
        else:
            b = Binding(down(d), slot, None)
            dom = b.uses
        body = self.visit(t[0], (b,) + env, after, stack[1:])
        if not dom:
            # Even an erased argument has to have a proof.
            dom.append(self.demand(slot, b.cap) if slot else self.fresh())
        arrow = self.fresh((tuple(dom), self.ty(body)))
        return self.node(1, arrow, body)

    def solve(self):
        # Equality is required ONLY for simple types. Use union-find, then
        # reject cycles in the quotient. All other domains remain sets.
        parent = list(range(len(self.types)))

        def find(x):
            while parent[x] != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x

        while self.eqs:
            x, y = map(find, self.eqs.pop())
            if x == y:
                continue
            l, r = self.types[x], self.types[y]
            if l is None:
                parent[x] = y
            else:
                parent[y] = x
                if r is not None:
                    (a,), u = l
                    (b,), v = r
                    self.eqs.extend(((a, b), (u, v)))
        arena = Arena(node_limit=self.limit)
        ids = {}

        def close(x):
            x = find(x)
            if x in ids:
                if ids[x] is None:
                    raise Impossible
                return ids[x]
            ids[x] = None
            term = self.types[x]
            if term is None:
                result = 0
            else:
                dom, y = term
                result = arena.arrow(sorted({close(a) for a in dom}), close(y))
            ids[x] = result
            return result

        ps = []
        for tag, x, *kids in self.nodes:
            if tag == 2:
                f, *premises = kids
                # Several provisional demands may now have equal ground type.
                by_type = {close(self.ty(a)): ps[a] for a in premises}
                p = arena.node(
                    2, close(x), ps[f], *(by_type[a] for a in sorted(by_type))
                )
            else:
                p = arena.node(tag, close(x), *(ps[j] for j in kids))
            ps.append(p)
        return arena.export(ps[-1])


def attempt(bits, k, limit=60000):
    """A cutoff is always unknown. Rank one coincides with rank zero."""
    if k < 0:
        raise ValueError(k)
    a = Infer(k if k != 1 else 0, limit)
    try:
        a.visit(parse(bits), (), a.k, ())
        p = a.solve()
        require(check(bits, p) == "strong" and rank(p) <= k)
        return "yes", a.calls, p
    except Impossible:
        return "no", a.calls, None
    except (RecursionError, Budget):
        return "unknown", a.calls, None


def ladder(bits, maximum=18, limit=60000):
    for k in (0, *range(2, maximum + 1)):
        status, calls, p = attempt(bits, k, limit)
        yield k, status, calls, p
        if status != "no":
            break


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--max-rank", type=int, default=18)
    cli.add_argument("--limit", type=int, default=60000)
    cli.add_argument("--proof", action="store_true")
    args = cli.parse_args()
    sys.setrecursionlimit(8000)
    for k, status, calls, p in ladder(args.bits, args.max_rank, args.limit):
        row = {"rank": k, "result": status, "visits": calls}
        if p:
            row.update(nodes=len(p[1]), width=max(len(d) for d, _ in p[0]))
            if args.proof:
                row["proof"] = p
        print(json.dumps(row))
