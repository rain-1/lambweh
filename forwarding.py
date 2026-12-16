"""Discover forwarding inductions on a symbolic stack of constructor layers. Note 24."""

from algebra import free
from demand import contract
from indexed import X, Y, Z, atoms, fill, reaches, trace
from induction import apply, split
from refine import beta, bounded

BASE = -100


def translate(t, n):
    if type(t) == int:
        return t - n if t <= BASE else t
    return tuple(translate(u, n) for u in t)


def depth(t):
    return max((BASE - i for i in atoms(t)), default=0)


def symbolic(u, b, f=None, n=None):
    for step in range(96):
        if not bounded(u):
            return
        yield step, u
        h, args = split(u)
        if h == f and args and args[0] == Y:
            return
        if not args:
            return
        if type(h) == int:
            if h > BASE:
                return
            if f is not None and h == BASE - n:
                u = apply(f, args)
            else:
                u = apply(fill(b, h - 1), args)
        else:
            u = contract(u)


def exits(v, b, f, n):
    for step, w in symbolic(v, b, f, n):
        h, args = split(w)
        if h == f and args and args[0] == Y:
            return step


def descent(f, b, tail):
    root = apply(BASE, [Y, *[fill(a, BASE) for a in tail]])
    past = []
    high = 0
    for step, t in symbolic(root, b):
        high = max(high, depth(t))
        h, args = split(t)
        if type(h) == int and h <= BASE:
            for initial, label, v, early in past:
                d = label - h
                if d <= 0:
                    continue
                old = split(v)[1]
                if len(old) > len(args) or any(
                    translate(x, d) != y for x, y in zip(old, args)
                ):
                    continue
                low = depth(v)
                bound = max(high, low + d)
                checks = [exits(root, b, f, i) for i in range(early)]
                checks.extend(exits(v, b, f, i) for i in range(low, bound))
                if all(i is not None for i in checks):
                    return {
                        "lemma": "shift",
                        "prefix": initial,
                        "repeat": step,
                        "drop": d,
                        "bounds": [low, early, bound],
                        "bases": checks,
                    }
            past.append((step, h, t, high))


def constants(f):
    # C(x) = λz. x z (K z). Look for a nest ending in K(C(x)),
    # or a self-pass x (K x) C(x).
    c = (((X, 0), (1,)),)
    for outer, u in trace((f, X)):
        if type(u) != tuple or len(u) != 2 or u[0] != X:
            continue
        t = u[1]
        n = 0
        while type(t) == tuple and len(t) == 2 and t[0] == X:
            n += 1
            t = t[1]
        if n >= 1 and t == (c,):
            return {"lemma": "drops", "copies": n + 1, "outer": outer}
        if u[1] == ((X, (X,)), c):
            return {"lemma": "self_pass", "outer": outer}


def carry(b, tail):
    # The first side argument is arbitrary and is discarded.
    if not tail:
        return
    p = reaches(((b, Y), Z), (X, ((X, Y),)))
    if p:
        return {"lemma": "carry", "inner": p}


def threaded(f, t):
    # H y z -> F (z L(y)), where L is existential and never inspected.
    for outer, v in trace((f, X)):
        h, args = split(v)
        if h != X or len(args) < 2:
            continue
        b = args[1]
        for inner, u in trace(((b, Y), Z)):
            if type(u) != tuple or len(u) != 2 or u[0] != X:
                continue
            a = u[1]
            if type(a) != tuple or len(a) != 2 or a[0] != Z or Z in atoms(a[1]):
                continue
            for start, s in trace(t, 14):
                h, xs = split(s)
                if h == f and xs and xs[0] == fill(b, f):
                    return {
                        "lemma": "thread",
                        "outer": outer,
                        "inner": inner,
                        "start": start,
                    }


def search(t, full=False):
    if not free(t) <= {0}:
        return
    t = beta(t, -10)
    for cut in range(12):
        if not bounded(t):
            return
        f, args = split(t)
        if type(f) == int:
            return
        if not args:
            if not full:
                return
            t = beta(f[0], -10)
            continue
        if not free(f) and f == args[0]:
            p = constants(f) or threaded(f, t)
            if p:
                return dict(p, rule="forward", cut=cut)
            for outer, u in trace((f, X)):
                h, vs = split(u)
                if h != X or not vs or atoms(vs[0]) != {X}:
                    continue
                p = carry(vs[0], vs[1:]) or descent(f, vs[0], vs[1:])
                if p:
                    return dict(p, rule="forward", cut=cut, outer=outer)
        t = contract(t)
