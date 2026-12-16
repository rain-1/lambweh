"""Two closure rules for spines of even Church numerals and argument pushers. Note 26."""

from algebra import free
from church import literal
from indexed import X, Y, reaches, trace
from induction import split
from refine import beta


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 5):
        f, args = split(u)
        if type(f) == int or not args or args[0] != f:
            continue
        for outer, v in trace((f, X)):
            h, vs = split(v)
            if h != X:
                continue
            if len(vs) == 2:
                d, q = vs
                push = reaches((q, Y), (Y, X))
                kind = "post"
            elif len(vs) == 1:
                q = vs[0]
                if type(q) != tuple or len(q) != 1:
                    continue
                h, ws = split(beta(q[0], Y))
                if h != Y or len(ws) != 2 or ws[1] != X:
                    continue
                d = ws[0]
                push = 1
                kind = "pre"
            else:
                continue
            if not push or not literal(d):
                continue
            n = 0
            y = d[0][0]
            while y != 0:
                n += 1
                y = y[1]
            if n % 2 or (kind == "post" and n != 2):
                continue
            if len(args) != 1:
                continue
            return {
                "rule": "block_halt",
                "cut": cut,
                "outer": outer,
                "push": push,
                "lemma": kind,
                "numeral": n,
            }
