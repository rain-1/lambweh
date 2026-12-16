"""Normalization by closure under finite iteration. See note 31."""

from algebra import free
from church import literal
from indexed import X, Y, Z, atoms, trace
from induction import split


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 8):
        f, args = split(u)
        if type(f) == int or args not in ([f], [f, f, f]):
            continue
        for outer, v in trace((f, X)):
            if type(v) != tuple or len(v) != 2 or v[0] != X:
                continue
            b = v[1]
            if len(args) == 1:
                for inner, w in trace((b, Y)):
                    op, xs = split(w)
                    if op != X or len(xs) != 1:
                        continue
                    h, ds = split(xs[0])
                    if h == Y and len(ds) == 1 and literal(ds[0]):
                        return {
                            "rule": "finite_actions",
                            "lemma": "numerals",
                            "cut": cut,
                            "outer": outer,
                            "inner": inner,
                        }
            elif not atoms(b):
                for inner, w in trace(((b, Y), Z)):
                    k = 0
                    while type(w) == tuple and len(w) == 2 and w[0] == Z:
                        k += 1
                        w = w[1]
                    if k and w == (Y, Z):
                        return {
                            "rule": "finite_actions",
                            "lemma": "spine",
                            "cut": cut,
                            "outer": outer,
                            "inner": inner,
                            "k": k,
                        }
