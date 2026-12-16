"""Reduction to one open goal per surviving input at 42 bits. See note 11."""

from blc import encode, parse
from induction import split
from nf_table import advance
from refine import beta
from refine import simplify as parallel


def simplify(t):
    if isinstance(t, int):
        return t
    if len(t) == 1:
        return (simplify(t[0]),)
    a, b = map(simplify, t)
    if type(a) == tuple and len(a) == 1:
        v = beta(a[0], b)
        if len(encode(v)) <= len(encode((a, b))):
            return v
    return a, b


def shrink(t):
    for _ in range(12):
        y = simplify(t)
        if y == t:
            return t
        t = y
    return t


def goals(t):
    t = shrink(t)
    f, args = split(t)
    if type(f) == int:
        for x in args:
            yield from goals(x)
    elif not args:
        yield from goals(beta(f[0], 0))
    else:
        yield t


def goal(bits):
    (u,) = goals(parse(bits))
    return encode(u)


def focus(t, cut, mode):
    for _ in range(cut):
        t = advance(t, 1, True)
        if mode == 1:
            t = simplify(t)
        elif mode == 2:
            t = parallel(t)
        elif mode != 0:
            raise ValueError("mode")
    return t
