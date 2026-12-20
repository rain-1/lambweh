"""Count full unshared BLC sizes by substitution of neutral arguments (note 77)."""

from functools import cache
from itertools import count

B = ("B",)
C = ("C",)  # Tromp's TTA
U = (C,) + B  # TTTAo
S = C + C + U


# (constant, {variable: (multiplicity, sum of depths)})
def var(x):
    return 0, {x: (1, 0)}


def close(x, P):
    c, m = P
    a, b = m[x]
    return c + 2 + 2 * a + b, {i: (u, v + u) for i, (u, v) in m.items() if i != x}


def plug(P, x, Q):
    c, m = P
    k, n = Q
    r = m.copy()
    a, b = r.pop(x)
    for i, (u, v) in n.items():
        p, q = r.get(i, (0, 0))
        r[i] = p + a * u, q + a * v + b * u
    return c + a * k, r


def size(w):
    """A closed composition word over B, C and singleton boxes.

    A tuple occurring as a letter boxes the word inside. Bare integers
    are *private* names used only while opening lambdas. A recursion or
    arithmetic resource limit has no mathematical meaning.
    """
    names = count()

    def check(v):
        if not isinstance(v, tuple) or not v:
            raise ValueError("empty or malformed word")
        for a in v:
            if isinstance(a, tuple):
                check(a)
            elif a not in ("B", "C"):
                raise ValueError("invalid letter")

    check(w)

    def apply(w, t):
        for i, z in enumerate(w):
            if type(z) is int:
                c, m = apply(w[i + 1 :], t)
                m = m.copy()
                a, b = m.get(z, (0, 0))
                m[z] = a + 1, b
                return apply(w[:i], (c + 2, m))
        if not w:
            return t
        x, p = probe(w)
        return plug(p, x, t)

    @cache
    def probe(w):
        x = next(names)
        y = (x,)
        for z in reversed(w):
            if z == "C":
                y = (y, y, (y,), "B")
            elif z == "B":
                y = (y,)
            else:
                y = z + y
        u = next(names)
        return x, close(u, apply(y, var(u)))

    try:
        x = next(names)
        n, m = close(x, apply(w, var(x)))
        if m:
            raise ValueError("free variables")
        return n
    finally:
        probe.cache_clear()


def decimal(n):
    """Avoid changing the process-wide decimal conversion limit."""
    chunks = []
    while n >= 10**200:
        n, tail = divmod(n, 10**200)
        chunks.append(f"{tail:0200d}")
    return str(n) + "".join(reversed(chunks))


if __name__ == "__main__":
    print(decimal(size(S)))
