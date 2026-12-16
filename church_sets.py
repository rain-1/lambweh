"""Positive numerals, a semigroup of iterates and a guarded return. Note 38."""

from algebra import free, lambdas
from blc import encode
from church import literal
from indexed import trace
from induction import split
from nonerasing import nonerasing, spine_contains

N, O = "numeral", "iterate"


def normal(t):
    if type(t) == int:
        return True
    if len(t) == 2 and type(t[0]) == tuple and len(t[0]) == 1:
        return False
    return all(map(normal, t))


def infer(t, base, product=None):
    if t == base:
        return O
    if literal(t):
        return N
    if type(t) == int or len(t) == 1:
        return
    a, b = (infer(x, base, product) for x in t)
    if a and b:
        if a == N:
            return b
        return N if b == N else product


def laws(f):
    # F must preserve both positive numerals and neutral normal forms.
    if free(f) or split(f[0])[0] != 0 or not normal(f):
        return
    # With x a numeral, every application of two numerals is a numeral.
    if infer(f[0], 0, N) is None:
        return
    # With x an iterate, try computing F x without an iterate * iterate rule.
    return infer(f[0], 0) or "partial"


def search(t, full):
    if free(t) and not full:
        return
    bases = {f: law for f in dict.fromkeys(lambdas(t)) if (law := laws(f))}
    for cut, u in trace(t, 6):
        if full:
            while type(u) == tuple and len(u) == 1:
                u = u[0]
        if type(u) == int:
            continue
        for f, law in [(None, "partial"), *bases.items()]:
            product = None if law == "partial" else law
            tag = infer(u, f, product)
            if (
                not tag
                and len(u) == 2
                and (not full or type(u[1]) == int)
                and infer(u[0], f, product) == N
            ):
                tag = "prefix"
            if tag:
                return {
                    "rule": "church_sets",
                    "cut": cut,
                    "base": encode(f) if f else None,
                    "product": law,
                    "class": tag,
                }
        if full and nonerasing(t) and len(u) == 2:
            for steps, v in trace(u, 4):
                if steps and spine_contains(v, u):
                    return {"rule": "proper_return", "cut": cut, "steps": steps}
