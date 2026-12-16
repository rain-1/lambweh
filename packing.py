"""A full-normalization obstruction from alternating argument packs. Note 36."""

from algebra import free
from indexed import X, trace
from induction import apply, split


def laws(f):
    # Infer H from a trace on an unknown argument. The inner law must be
    # uniform in all five arguments, including the ones that will be packed.
    for outer, u in trace((f, X)):
        if type(u) != tuple or len(u) != 2 or u[0] != X:
            continue
        head, args = split(u[1])
        if head != X or len(args) != 2 or args[1] != X or free(args[0]):
            continue
        h = args[0]
        a, b, c, d, e = range(-1, -6, -1)
        start = apply((f, h), [a, b, c, d, e])
        for pack, v in trace(start, 32):
            if v == ((a, b), ((c, d), e)):
                return h, outer, pack


def search(t):
    """Recognize F T_n with arbitrary surplus arguments after a head prefix."""
    for cut, u in trace(t):
        f, args = split(u)
        if type(f) == int or free(f) or not args:
            continue
        proof = laws(f)
        if not proof:
            continue
        h, outer, pack = proof
        n, v = 0, args[0]
        while v != f:
            if type(v) != tuple or len(v) != 2 or v[0] != (v[1], h):
                break
            n, v = n + 1, v[1]
        else:
            return {"rule": "packing", "cut": cut, "outer": outer, "pack": pack, "n": n}
