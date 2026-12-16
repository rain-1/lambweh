"""Discover a growing sequence of pairs terminated by a rigid variable. Note 37."""

from algebra import free
from demand import contract
from indexed import X, Y, Z, reaches, trace
from induction import split
from refine import bounded


def laws(f):
    for outer, u in trace((f, X)):
        a, xs = split(u)
        if a != X or len(xs) != 2 or xs[1] != X or free(xs[0]):
            continue
        h = xs[0]
        inner = reaches((((h, X), Y), Z), (Z, ((X, Z), Y)))
        if inner:
            return h, outer, inner


def match(f, args):
    if free(f):
        return
    proof = laws(f)
    if not proof:
        return
    h, outer, inner = proof
    n, v = 0, args[0]
    while v != f:
        a, xs = split(v)
        if a != h or len(xs) != 2 or xs[1] != h:
            return
        n, v = n + 1, xs[0]
    m = 0
    while 2 * m + 2 < len(args) and args[2 * m + 1] == h:
        m += 1
    j = 2 * m + 1
    if 1 <= n <= m and j < len(args) and type(args[j]) == int:
        return {"rule": "pair_stack", "outer": outer, "inner": inner, "n": n, "m": m}


def search(t):
    """Follow only necessary normal-order work, stopping at a bounded prefix."""
    for cut in range(129):
        if not bounded(t):
            return
        f, args = split(t)
        if type(f) == int:
            if not args:
                return
            # Every argument of a rigid head must normalize.
            t = args[0]
        elif not args:
            # Retain de Bruijn indices, now free wrt the new goal.
            t = f[0]
        else:
            if p := match(f, args):
                return dict(p, cut=cut)
            t = contract(t)
