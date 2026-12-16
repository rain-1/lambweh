"""Infer a delay-removal rate for a unary constructor. See note 39."""

from algebra import free
from indexed import X, Y, trace
from induction import split
from refine import beta


def repeat(t, x):
    n = 0
    while type(t) == tuple and len(t) == 2 and t[0] == x:
        t = t[1]
        n += 1
    return t, n


def laws(f):
    if type(f) != tuple or len(f) != 1:
        return
    u, p = repeat(beta(f[0], X), X)
    if not p or type(u) != tuple or len(u) != 1:
        return
    v = beta(u[0], Y)
    if v == (((X, (X,)), Y), (Y,)):
        return "clamp", p, 1
    w, m = repeat(v, X)
    if m < 2:
        return
    j = ((Y, (1,)),)
    if w == j:
        return "sum", p, m
    if w == (Y, j):
        return "slack", p, m


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 7):
        f, args = split(u)
        if not args:
            continue
        law = laws(f)
        if not law:
            continue
        # F F and F (F ... (F F)) have bottom type.
        tail, n = repeat(args[0], f)
        if tail == f:
            return {
                "rule": "delay_rates",
                "cut": cut,
                "law": law[0],
                "outer": law[1],
                "inner": law[2],
                "nest": n,
            }
