"""An exact weak-head clock for a self-application of Church iterators. Note 134."""

import blc
from digits import Window

I = (0,)
K = (I,)
DELTA = ((0, 0),)
WITH_K = (((0, 0), K),)


def family(p, inside=False):
    if p < 1:
        raise ValueError(p)
    term = 0
    for _ in range(p):
        term = (1, term)
    church = ((term,),)
    f = (((0, church), 0),)
    return (WITH_K, f) if inside else ((DELTA, f), K)


def search(t):
    if type(t) != tuple or len(t) != 2:
        return
    a, f = t
    if a != WITH_K:
        if f != K or type(a) != tuple or len(a) != 2 or a[0] != DELTA:
            return
        f = a[1]
    if type(f) != tuple or len(f) != 1:
        return
    body = f[0]
    if type(body) != tuple or len(body) != 2 or body[1] != 0:
        return
    pair = body[0]
    if type(pair) != tuple or len(pair) != 2 or pair[0] != 0:
        return
    t = pair[1]
    for _ in range(2):
        if type(t) != tuple or len(t) != 1:
            return
        t = t[0]
    p = 0
    while type(t) == tuple and len(t) == 2 and t[0] == 1:
        p += 1
        t = t[1]
    if t == 0 and p:
        return {"rule": "fixed_clock", "p": p, "bits": 6}


def clock(p, scalar=int):
    """Use exact integers only for small powers. Window bounds larger costs."""
    if p < 1 or (scalar is int and p > 2):
        raise ValueError(p)

    def transform(i, a, b):
        if i == 0:
            u, v = scalar(1), scalar(0)
            for _ in range(p):
                u, v = a * u, a * v + b
            return u, v + 2
        for _ in range(p):
            a, b = transform(i - 1, a, b)
        return a, b + 2

    return transform(p, scalar(2), scalar(3))[1] + 5


def certify(p):
    old = Window.precision
    try:
        Window.precision = max(old, 200)
        w = clock(p, Window)
    finally:
        Window.precision = old
    lower, upper = str(w.lo), str(w.hi)
    if len(lower) != len(upper) or lower[:20] != upper[:20]:
        raise ArithmeticError("increase precision")
    return len(lower) + w.exp, lower[:20], str(w.tail).zfill(20)


if __name__ == "__main__":
    for p in range(1, 5):
        print(p, len(blc.encode(family(p))), *certify(p))
