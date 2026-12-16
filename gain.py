"""Infer a recurrence for argument counts along nested calls. See note 18."""

from algebra import free
from indexed import X, Y, atoms, trace
from induction import apply, split
from refine import beta


def nesting(u):
    """Collect the lengths of the side lists along X (X ... (X y ...) ...) ... ."""
    lengths = []
    while u != Y:
        f, args = split(u)
        if f != X or not args:
            return
        lengths.append(len(args) - 1)
        u = args[0]
    return lengths


def infer(f, available, full):
    for outer, t in trace((f, X)):
        head, args = split(t)
        if head != X or not args or atoms(args[0]) != {X}:
            continue
        g0 = len(args)
        for r in range(6):
            # Preserve the symbolic first argument, keep the other ones opaque.
            u = apply(args[0], [Y, *[-3 - i for i in range(r)]])
            for inner, v in trace(u):
                sizes = nesting(v)
                if not sizes:
                    continue
                slope = max(0, r - sizes[0])
                g1 = len(sizes) * g0 + sum(sizes) - r
                if g1 < max(g0, 1 + slope):
                    continue
                padding = max(0, r - available - (g0 - 1))
                if padding and not full:
                    continue
                return {
                    "rule": "gain",
                    "outer": outer,
                    "inner": inner,
                    "arity": r + 1,
                    "sides": sizes,
                    "g0": g0,
                    "g1": g1,
                    "padding": padding,
                }


def search(t, full=False):
    if not free(t) <= {0}:
        return
    for cut, u in trace(beta(t, -100)):
        f, args = split(u)
        if not args or args[0] != f or type(f) == int or free(f):
            continue
        p = infer(f, len(args) - 1, full)
        if p:
            return dict(p, cut=cut)
