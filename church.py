"""A sufficient halting rule using positive Church numerals and their endomorphisms."""

from balance import reductions
from blc import parse
from church_cost import certificate


# 0 means positive Church numeral. Level j>0 preserves every lower level.
def literal(t):
    if type(t) != tuple or len(t) != 1:
        return False
    u = t[0]
    if type(u) != tuple or len(u) != 1:
        return False
    v = u[0]
    n = 0
    while type(v) == tuple and len(v) == 2 and v[0] == 1:
        n += 1
        v = v[1]
    return n > 0 and v == 0


def levels(t, env=()):
    if type(t) == int:
        return env[t]
    if len(t) == 1:
        out = {0} if literal(t) else set()
        for i in range(3):
            arg = set(range(1, i + 1)) if i else {0}
            if i not in levels(t[0], (arg,) + env):
                break
            out.add(i + 1)
        return out
    f, x = (levels(u, env) for u in t)
    return {b for a in f for b in x if a == 0 or a > b}


def prove(bits):
    term = parse(bits)
    cost = certificate(term)
    for i, t in reductions(term, 10):
        if len(t) == 1:
            return
        # Every numeral has a second lambda, even on arbitrary input.
        if 0 in levels(t[0]):
            return {
                "rule": "church",
                "cost": cost,
                "prefix": i,
                "reason": "numeral operator",
            }
        tags = levels(t)
        if tags:
            return {
                "rule": "church",
                "cost": cost,
                "prefix": i,
                "reason": "level",
                "level": min(tags),
            }
