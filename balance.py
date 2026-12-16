"""Divergence by a pair of synchronised argument-stack operations."""

from blc import encode, parse, subst
from induction import apply, split
from refine import bounded

# Distinct atoms represent arbitrary closed terms. Never evaluate an atom.
X, Y, Z = -1, -2, -3


def reductions(t, limit=24):
    for step in range(limit + 1):
        if not bounded(t):
            break
        yield step, t
        f, args = split(t)
        if isinstance(f, int) or not args:
            break
        t = apply(subst(f[0], args[0]), args[1:])


def reaches(t, target):
    return next((i for i, u in reductions(t) if u == target), None)


def prove(bits):
    for i, t in reductions(parse(bits), 6):
        result = check_round(t)
        if result:
            return dict(result, steps=i)


def check_round(t):
    if len(t) != 2 or len(t[0]) != 2:
        return
    (h, a), b = t
    left = reaches((a, Z), Z)
    right = reaches((b, Z), Z)
    if left is None or right is None:
        return
    for outer, u in reductions(((h, X), Y)):
        if not outer or isinstance(u, int) or len(u) != 2 or u[0] != (X, Y):
            continue
        tail = u[1]
        if not isinstance(tail, tuple) or len(tail) != 2:
            continue
        first, v = tail
        if not isinstance(first, tuple) or len(first) != 2 or first[0] != h:
            continue
        for push, w in reductions((first[1], Z)):
            op, args = split(w)
            if op != X or len(args) < 2 or args[0] != Z:
                continue
            width = len(args) - 1
            pop = reaches(apply(v, [-4 - i for i in range(width)]), Y)
            if pop is not None:
                return {
                    "rule": "balance",
                    "outer": outer,
                    "left": left,
                    "right": right,
                    "push": push,
                    "pop": pop,
                    "width": width,
                }


def example():
    # R = λf x y. x y (f f (λz. x z z) (λz. y))
    successor = (((2, 0), 0),)
    body = ((1, 0), (((2, 2), successor), (1,)))
    r = (((body,),),)
    return encode((((((0, 0),), r), (0,)), (0,)))


if __name__ == "__main__":
    import json
    import sys

    bits = sys.argv[1] if len(sys.argv) > 1 else example()
    print(json.dumps({"bits": bits, "length": len(bits), "proof": prove(bits)}))
