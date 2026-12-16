"""A spine-sensitive rank for forced calls. See note 21."""

from algebra import free
from indexed import X, Y, Z, atoms, trace
from induction import apply, split


def rank(t, weights):
    """An atom has its supplied weight. An application makes its spine available."""
    if t in weights:
        return weights[t]
    h, args = split(t)
    if not args:
        raise ValueError("outside the applicative grammar")
    return required(h, args, weights, len(args))


def required(h, args, weights, extra):
    debt = rank(h, weights) - extra
    for j, a in enumerate(args):
        debt = max(debt, rank(a, weights) - extra + max(0, j - 1))
    return max(debt, 0)


def preserves(t):
    # Test at m=1. All upper bounds grow at most one-for-one with m.
    h, args = split(t)
    if not args or (len(args) == 1 and type(args[0]) == int):
        return False
    try:
        return required(h, args, {X: 0, Y: 2, Z: 1}, len(args) - 1) == 0
    except ValueError:
        return False


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 6):
        f, vs = split(u)
        if not vs or len(vs) == 1 and vs[0] == f:
            continue
        try:
            if required(f, vs, {f: 0}, len(vs) - 1):
                continue
        except ValueError:
            continue
        for outer, v in trace((f, X)):
            h, args = split(v)
            if h != X or len(args) != 1 or atoms(args[0]) != {X}:
                continue
            for inner, w in trace(apply(args[0], [Y, Z])):
                if inner and preserves(w):
                    return {
                        "rule": "credit",
                        "cut": cut,
                        "outer": outer,
                        "inner": inner,
                    }
