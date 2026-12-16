"""Full normalization by finite iteration after eta contraction. See note 23."""

from algebra import free
from nf_powers import step
from refine import beta


def eta(t):
    if type(t) == int:
        return t
    if len(t) == 2:
        return tuple(map(eta, t))
    u = eta(t[0])
    if type(u) == tuple and len(u) == 2 and u[1] == 0 and 0 not in free(u[0]):
        return beta(u[0], 0)
    return (u,)


def safe(t, d=0):
    if type(t) == int:
        return t >= 0
    if len(t) == 1:
        return safe(t[0], d + 1)
    return (
        t[0] != d
        and (type(t[0]) == int or len(t[0]) == 2)
        and all(safe(x, d) for x in t)
    )


def search(t, substitute=beta):
    v = eta(t)
    for j in range(20):
        if type(v) == int:
            if v < 0:
                return {"rule": "iteration", "rounds": j, "terminal": "numeral"}
            return
        if len(v) == 2:
            a, b = v
            if (
                type(a) == int
                and a < 0
                and type(b) == tuple
                and len(b) == 1
                and safe(b[0])
            ):
                return {"rule": "iteration", "rounds": j, "terminal": "map"}
        if len(str(v)) > 3000:
            return
        v = step(v, substitute)
