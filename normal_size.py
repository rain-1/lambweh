"""Size of the full beta-normal form, counted in BLC bits. See note 10.

Two implementations. A resource failure is always inconclusive.
"""

from functools import cache
from typing import NamedTuple


class Size(NamedTuple):
    bits: int
    steps: int


class Limit(Exception):
    """Out of resources. No conclusion."""


def trees(term, limit=150000):
    """Shared syntax. Head-reduce open terms before normalizing their children."""
    nodes = []
    needed = []

    @cache
    def node(t):
        if len(nodes) >= limit:
            raise Limit
        needed.append(
            t + 1
            if isinstance(t, int)
            else max(0, max(needed[i] for i in t) - (len(t) == 1))
        )
        nodes.append(t)
        return len(nodes) - 1

    def intern(t):
        return node(t if isinstance(t, int) else tuple(map(intern, t)))

    @cache
    def shift(i, n, k=0):
        if n == 0 or needed[i] <= k:
            return i
        u = nodes[i]
        if isinstance(u, int):
            return node(u + n) if u >= k else i
        return node(tuple(shift(v, n, k + (len(u) == 1)) for v in u))

    @cache
    def sub(i, x, k=0):
        if needed[i] <= k:
            return i
        u = nodes[i]
        if isinstance(u, int):
            return shift(x, k) if u == k else node(u - (u > k))
        return node(tuple(sub(v, x, k + (len(u) == 1)) for v in u))

    @cache
    def head(i):
        u = nodes[i]
        if isinstance(u, int) or len(u) == 1:
            return i, 0
        j, k = head(u[0])
        f = nodes[j]
        if isinstance(f, tuple) and len(f) == 1:
            v, later = head(sub(f[0], u[1]))
            return v, later + k + 1
        return node((j, u[1])), k

    @cache
    def size(i):
        j, k = head(i)
        u = nodes[j]
        if isinstance(u, int):
            return Size(u + 2, k)
        kids = [size(c) for c in u]
        return Size(2 + sum(a for a, b in kids), k + sum(b for a, b in kids))

    try:
        return size(intern(term))
    finally:
        for fn in [node, shift, sub, head, size]:
            fn.cache_clear()


def closures(term, limit=400000):
    """No beta substitution. Bound variables become levels when entering a lambda."""
    nodes = []

    @cache
    def alloc(t, env):
        if len(nodes) >= limit:
            raise Limit
        nodes.append((t, env))
        return len(nodes) - 1

    @cache
    def width(t):
        if isinstance(t, int):
            return t + 1
        if len(t) == 1:
            return max(0, width(t[0]) - 1)
        return max(map(width, t))

    def close(t, env):
        if isinstance(t, int):
            return env[t]
        return alloc(t, env[: width(t)])

    @cache
    def force(i):
        # Return the head (lambda closure or rigid variable), its arguments,
        # and the unshared head cost.
        t, env = nodes[i]
        if isinstance(t, int) or len(t) == 1:
            return i, (), 0
        j, args, k = force(close(t[0], env))
        f, captured = nodes[j]
        x = close(t[1], env)
        if isinstance(f, int):
            return j, args + (x,), k
        v, rest, cost = force(close(f[0], (x,) + captured))
        return v, rest, k + 1 + cost

    @cache
    def size(i, d):
        j, args, k = force(i)
        t, env = nodes[j]
        if isinstance(t, int):
            bits = d - t + 1
            for a in args:
                b, n = size(a, d)
                bits += 2 + b
                k += n
            return Size(bits, k)
        x = alloc(d, ())
        b, n = size(close(t[0], (x,) + env), d + 1)
        return Size(b + 2, k + n)

    try:
        return size(close(term, ()), 0)
    finally:
        for fn in [alloc, force, width, size]:
            fn.cache_clear()
