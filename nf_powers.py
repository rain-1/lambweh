"""Score and compare some beta normal forms by symbolic Church arithmetic."""

from blc import parse
from church import literal
from refine import beta


# Negative atoms -1,...,-32 mean those exact Church numerals.
# -(100+h) means some positive numeral bounded by tower(h), tower(0)=2.
def height(a):
    return (
        -a - 100
        if a <= -100
        else (0 if -a <= 2 else 1 if -a <= 4 else 2 if -a <= 16 else 3)
    )


def step(t, substitute=beta):
    if type(t) == int:
        return t
    if literal(t):
        u = t[0][0]
        n = 0
        while u != 0:
            n += 1
            u = u[1]
        if n <= 32:
            return -n
    if len(t) == 1:
        return (step(t[0], substitute),)
    f, a = step(t[0], substitute), step(t[1], substitute)
    if type(f) == tuple and len(f) == 1:
        return substitute(f[0], a)
    if type(f) == int and f < 0:
        if type(a) == int and a < 0:
            if min(f, a) >= -32 and (-a) ** (-f) <= 32:
                return -((-a) ** (-f))
            return -(100 + max(height(f), height(a)) + 2)
        if f >= -32:
            v = 0
            for _ in range(-f):
                v = 1, v
            return substitute((v,), a)
    return f, a


def powers(t, substitute=beta):
    for i in range(1, 25):
        t = step(t, substitute)
        if type(t) == int and t < 0:
            return {"rule": "powers", "height": height(t), "passes": i}
        if len(str(t)) > 6000:
            return


S = (((1, (1, 0)),),)
H = (((0, S), 0),)
J = (((0, (0, S)), 0),)


def rank(bits):
    t = parse(bits)
    if t == ((((0, 0), 0),), H):
        return "champion"
    if t == (((0, (0, 0)),), H):
        return "runner"
    if t == (((0, 0),), J):
        return "third"
