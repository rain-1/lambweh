"""An infinite full reduction by unrestricted tower payloads. Note 143a."""

from functools import lru_cache

from algebra import free
from indexed import X, Y, Z, trace
from nonerasing import app, lam, nonerasing
from refine import beta


def contains(t, part):
    return t == part or (type(t) == tuple and any(contains(v, part) for v in t))


@lru_cache(maxsize=4096)
def law(f):
    """F x y z = x ((x z) A), A starts with x and contains x y."""
    if not lam(f) or free(f):
        return False
    term = f
    for atom in (X, Y, Z):
        if not lam(term):
            return False
        term = beta(term[0], atom)
    if not app(term) or term[0] != X or not app(term[1]):
        return False
    op, a = term[1]
    return op == (X, Z) and app(a) and a[0] == X and contains(a, (X, Y))


def levels(t):
    if type(t) == int:
        return
    if app(t) and app(t[1]) and t[0] == t[1][0] and law(t[0]):
        f, u = t[0], t[1][1]
        height = 0
        while app(u) and app(u[0]) and u[0][0] == f:
            height += 1
            u = u[0][1]
        if u == f:
            yield height
    for sub in t:
        yield from levels(sub)


def search(t):
    for steps, u in trace(t, 8):
        height = next(levels(u), None)
        if height is not None and nonerasing(u):
            return steps, height
