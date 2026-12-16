"""Automatic propagation of a demand through towers with identity operands. Note 27."""

from algebra import free
from indexed import X, Y, Z, atoms, fill, reaches, trace
from induction import split
from refine import beta

I = (0,)


def cancellation(f, b, w):
    # Infer C from B(x) y -> x (x C(y)).
    if type(w) != tuple or len(w) != 2 or w[0] != X:
        return
    pair = w[1]
    if type(pair) != tuple or len(pair) != 2 or pair[0] != X:
        return
    c = pair[1]
    if atoms(c) != {Y}:
        return
    if pop := reaches((f, c), Y):
        return {"lemma": "cancel", "pop": pop}
    if atoms(b) != {X}:
        return
    for wrap, v in trace((c, Z)):
        if type(v) != tuple or len(v) != 2 or v[0] != Y or atoms(v[1]) != {Z}:
            continue
        # The constructor C with E(z) substituted for y.
        ce = replace(c, Y, v[1])
        if unwind := reaches((fill(b, f), ce), Z):
            return {"lemma": "restore", "wrap": wrap, "unwind": unwind}


def replace(t, y, v):
    if type(t) == int:
        return v if t == y else t
    return tuple(replace(x, y, v) for x in t)


def infer(f):
    for outer, v in trace((f, X)):
        h, vs = split(v)
        if h != X or len(vs) not in (1, 2):
            continue
        b = vs[0]
        for inner, w in trace((b, Y)):
            ky = (Y,)
            p = cancellation(f, b, w)
            if p and (p["lemma"] == "cancel" or len(vs) == 1):
                return dict(p, outer=outer, inner=inner)
            if vs[1:] not in ([], [I]):
                continue
            if len(vs) == 2 and w == (X, ((X, ky), Y)):
                return {"lemma": "even", "outer": outer, "inner": inner}
            if len(vs) == 1 and w == ((X, ((X, ky), Y)), I):
                return {"lemma": "odd", "outer": outer, "inner": inner}
            if len(vs) == 2 and w == ((X, ky), (X, Y)):
                return {"lemma": "left", "outer": outer, "inner": inner}
            if len(vs) != 1:
                continue
            if w in ((((X, ky), (X, Y)), I), ((X, ky), ((X, Y), I))):
                return {"lemma": "right", "outer": outer, "inner": inner}
            if w == ((Y, I), (X, (X, ky))):
                return {"lemma": "two", "outer": outer, "inner": inner}


def search(t):
    if not free(t) <= {0}:
        return
    for cut, u in trace(beta(t, -10), 5):
        f, args = split(u)
        if type(f) != int and args and f == args[0]:
            p = infer(f)
            if p:
                return dict(p, rule="relay", cut=cut)
