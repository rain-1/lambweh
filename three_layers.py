"""Weak-head divergence via three successive removals of composition boxes. Note 42."""

from algebra import free
from composing import F, profile
from indexed import X, Y, Z, reaches, trace
from induction import split

A = -4


def law(f):
    # F x = x (G x) x, G x y z u = x (z u), independent of y.
    for outer, v in trace((f, X)):
        head, args = split(v)
        if head == X and len(args) == 2 and args[1] == X:
            inner = reaches((((args[0], Y), Z), A), (X, (Z, A)))
            if inner:
                return [outer, inner]


def strip(w):
    if not w or F in w:
        raise ValueError
    return tuple(c for a in w for c in a)


def step(w, m):
    i = len(w) - 1 - w[::-1].index(F)
    p, tail = w[:i], w[i + 1 :]
    r = strip(tail)
    v = strip(r)
    t = strip(v)
    if not t or (v + t + p)[-1] != F:
        raise ValueError
    j = (v + t + p)[:-1]
    for prefix in (p, t + p, j):
        cost, gain = profile(prefix)
        if m < cost:
            raise ValueError
        m += gain
    el = r + v + (w,)
    mid = r + (el,)
    return t + v + t + w + (mid,), m


def invariant(w, m):
    i = len(w) - 1 - w[::-1].index(F)
    p, tail = w[:i], w[i + 1 :]
    t = strip(strip(strip(tail)))
    if p and p[-1] == F and t:
        bound = max(profile(x)[0] for x in (p, t, w))
        if bound <= m:
            return [bound, m, profile(t)[1]]


def action(w, x, budget):
    # A temporary singleton (None,W) means G W. Other tuples are boxes.
    for c in reversed(w):
        budget[0] -= 1
        if budget[0] < 0 or len(x) > 150:
            raise ValueError
        if c == F:
            x = action(action(x, ((None, x),), budget), x, budget)
        elif c[0] is None:
            x = (c[1],)
        else:
            x = c + x
    return x


def pure(w):
    return all(c == F or (c[0] is not None and pure(c)) for c in w)


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 6):
        f, args = split(u)
        if not args or not (steps := law(f)):
            continue

        def read(z):
            if z == f:
                return (F,)
            if type(z) != tuple or len(z) != 2:
                raise ValueError
            return action(read(z[0]), read(z[1]), [80])

        try:
            w = read(args[0])
            m = len(args) - 1
            if not pure(w):
                continue
            for k in range(3):
                if info := invariant(w, m):
                    return dict(
                        rule="three_layers", cut=cut, laws=steps, warmup=k, bound=info
                    )
                w, m = step(w, m)
        except (ValueError, RecursionError):
            continue
