"""Compile rows 11–13 to finite rounds of composition (note 124)."""

import csv
from functools import cache
from itertools import islice
from pathlib import Path

import blc


def source(order, power):
    # Under a, use de Bruijn 2 for y, 1 for z.
    end = 0
    for i in reversed(order):
        end = (2 - i, end)
    body = ((end,),)
    for _ in range(power):
        body = (1, body)
    return (((0, 0),), ((0, (body,)),))


def rounds(order, power, limit=60000):
    # N denotes a rigid, Q = H (H F), X is opaque during compilation.
    nodes = []
    ids = {}
    ranks = []

    def pack(op, *args):
        key = op, *args
        if key not in ids:
            if len(nodes) >= limit:
                raise OverflowError
            ids[key] = len(nodes)
            nodes.append(key)
            if op == "N":
                r = 0
            elif op in ("b", "cat") and all(ranks[x] >= 0 for x in args):
                r = max(ranks[x] for x in args) + (op == "b")
            else:
                r = -1
            ranks.append(r)
        return ids[key]

    n, q, x = [pack(k) for k in ("N", "Q", "X")]

    def b(u):
        return pack("b", u)

    def h(u):
        return pack("h", u)

    def composition(u, v):
        parts = [(u, v)[i] for i in order]
        out = parts.pop()
        while parts:
            out = pack("cat", parts.pop(), out)
        return out

    @cache
    def insert(t, v):
        if t == x:
            return v
        op, *args = nodes[t]
        return pack(op, *(insert(a, v) for a in args))

    @cache
    def act(t, v):
        op, *args = nodes[t]
        if op == "N":
            return n, frozenset([v])
        if op == "Q":
            return insert(template, v), frozenset()
        if op == "b":
            return composition(args[0], v), frozenset()
        if op == "cat":
            a, c = args
            y, r = act(c, v)
            z, s = act(a, y)
            return z, r | s
        if op == "h":
            y = b(v)
            demands = frozenset()
            for _ in range(power):
                y, r = act(args[0], y)
                demands = demands | r
            return y, demands
        raise ValueError("the template inspected the unknown argument")

    def hf(t):
        # H F t = F^power (B t). Contract the first F explicitly.
        v = composition(t, h(b(t)))
        for _ in range(power - 1):
            v, children = act(v, h(v))
            if children:
                raise ValueError("unexpected neutral")
        return v

    # Compile Q once with an opaque operand. No call to Q or X is needed.
    template = b(x)
    for _ in range(power):
        template = hf(template)

    pending = {hf(q)}
    seen = set()
    for i in range(100):
        if not pending:
            return
        yield (i, len(pending), len(nodes))
        try:
            following = set()
            for t in sorted(pending):
                seen.add(t)
                z, children = act(t, n)
                following.update(children)
                following.add(z)
            pending = {v for v in following - seen if ranks[v] < 0}
        except (OverflowError, RecursionError):
            return


def main():
    with (Path(__file__).parent / "results/arguments/remaining45.csv").open() as f:
        rows = list(csv.DictReader(f))
    for j, (order, power) in enumerate(
        [((1, 1, 0), 1), ((0, 1, 1), 1), ((1, 0), 2)], 11
    ):
        assert blc.encode(source(order, power)) == rows[j - 1]["input"]
        print(j, list(islice(rounds(order, power), 12)))


if __name__ == "__main__":
    main()
