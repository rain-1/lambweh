"""Weak-head divergence by passing a boxed predecessor. See note 43."""

from algebra import free
from indexed import X, Y, Z, reaches, trace
from induction import split

F = "F"
A = -4


def law(f):
    for outer, u in trace((f, X)):
        h, args = split(u)
        if h != X or len(args) != 1:
            continue
        for middle, v in trace((args[0], Y)):
            k, vs = split(v)
            if k == Y and len(vs) == 1:
                inner = reaches(((vs[0], Z), A), (X, (Z, A)))
                if inner:
                    return [outer, middle, inner]


def passed(w):
    return (("P", w),)


def box(w):
    return (("B", w),)


def profile(w):
    need = gain = 0
    for c in w:
        if c == F or c[0] == "P":
            gain += 1
        else:
            r, s = profile(c[1])
            need = max(need, 1 + r - gain)
            gain += s
    return need, gain


def decompose(w):
    """Return the prefix, final non-box letter and stripped suffix."""
    for i in reversed(range(len(w))):
        c = w[i]
        if c == F or c[0] == "P":
            return w[:i], c, tuple(a for _, v in w[i + 1 :] for a in v)
    return (), None, ()


def invariant(w):
    u, last, s = decompose(w)
    t, p, v = decompose(s)
    if last != F or not p or p[0] != "P":
        return
    a = p[1]
    old, prev, r = decompose(a)
    if prev != F:
        return
    words = (u, s, t, v, old, r, w, a)
    profiles = [profile(x) for x in words]
    if all(cost == 0 for cost, _ in profiles):
        return [gain for _, gain in profiles]


class Found(Exception):
    pass


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 6):
        f, args = split(u)
        if not args or not (laws := law(f)):
            continue
        fuel = 60

        def act(w, x, forced):
            nonlocal fuel
            for i in reversed(range(len(w))):
                fuel -= 1
                if fuel < 0 or len(x) > 100:
                    raise ValueError
                c = w[i]
                if c == F:
                    needed = forced and profile(w[:i])[0] == 0
                    if needed and (gains := invariant(x)):
                        raise Found(60 - fuel, gains)
                    x = act(x, passed(x), needed)
                elif c[0] == "P":
                    x = act(x, box(c[1]), forced and profile(w[:i])[0] == 0)
                else:
                    x = c[1] + x
            return x

        def read(z):
            if z == f:
                return (F,)
            if type(z) != tuple or len(z) != 2:
                raise ValueError
            return act(read(z[0]), read(z[1]), False)

        try:
            w = (F,)
            for a in args:
                w = act(w, read(a), True)
        except Found as ex:
            actions, gains = ex.args
            return dict(rule="passing", cut=cut, laws=laws, actions=actions, gains=gains)
        except (ValueError, RecursionError):
            continue
