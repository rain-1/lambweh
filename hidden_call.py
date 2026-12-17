"""A nonerasing divergence test by finding copies that pass on a call. Note 64."""

from algebra import free
from indexed import trace
from nonerasing import app, lam, nonerasing


def ordered(t):
    """At each application the right operand mentions a strictly later binder."""
    if type(t) is int:
        return True
    if app(t):
        left, right = map(free, t)
        if not right or (left and min(left) <= min(right)):
            return False
    return all(map(ordered, t))


def calls(t, depth=0):
    """All application nodes, counting enclosing lambdas from this root."""
    if app(t):
        yield t[0], t[1], depth
    if type(t) is tuple:
        for child in t:
            yield from calls(child, depth + lam(t))


def passes(t, x):
    # x itself, or a function with some occurrence of (x a) in its
    # body, where a is the parameter of that function.
    return t == x or (lam(t) and any(u == x + d + 1 and v == d
                                    for u, v, d in calls(t[0])))


def copies(t):
    return lam(t) and any(passes(u, d) and passes(v, d)
                          for u, v, d in calls(t[0]))


def witness(t, limit=12):
    """Return a sufficient full-divergence witness or None for unknown."""
    if not nonerasing(t):
        return None
    for step, reduct in trace(t, limit):
        for i, (u, v, _) in enumerate(calls(reduct)):
            if copies(u) and copies(v):
                return step, i
