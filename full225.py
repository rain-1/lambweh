"""Replay the symbolic prefix identities of note 225 and check small blocks.

Negative integers are rigid free atoms. The only substitutions are at the
head with no surrounding binders. No argument needs lifting.
"""
from blc import parse, subst


SOURCE = parse("0100011010000001011100011100001011011001111010")
F = SOURCE[1]
a, b, x, u = -1, -2, -3, -4


def K(t):
    return (t,)


def G(t, s):
    return (((0, s), (t, 0)),)


def E(t, s):
    return G(K(t), s)


base = G(F, a)


def trace(term):
    """Yield every application spine through the first exposed free atom."""
    stack = []
    for _ in range(1000):
        while type(term) is tuple and len(term) == 2:
            stack.append(term[1])
            term = term[0]
        yield term, stack[::-1]
        if type(term) is int or not stack:
            return
        term = subst(term[0], stack.pop())
    raise RuntimeError("trace cap")


def head(t):
    h, args = list(trace(t))[-1]
    assert h == a
    return args


def prefixes():
    # Universal substitutions for the extra variables x and u.
    assert SOURCE == (((0, 0),), F)
    assert head(((SOURCE, a), b))[3] == (F, (F, K(base)))
    assert (x, [E(x, u)]) in trace(((F, K(x)), u))
    assert head(((F, K(base)), u))[2] == (F, E(base, u))
    assert (x, [K(x), G(x, b)]) in trace(((F, x), b))
    h, args = list(trace(((F, E(x, u)), b)))[-1]
    assert h == x and args[0] == u
    h, args = list(trace(((F, E(base, u)), b)))[-1]
    assert h == u and args[:2] == [a, (F, u)]
    assert head(((F, E(base, E(x, u))), b))[2] == (F, E(x, u))
    h, args = list(trace(((F, E(base, K(x))), b)))[-1]
    assert h == x and args[0] == (F, K(x))


def blocks(limit=8):
    # Independent finite test using only raw head reduction. Each chosen
    # subterm starts with F and thus exposes its next binder immediately.
    xn = (F, K(base))
    for n in range(1, limit + 1):
        block = 2 ** (n + 1) - 1
        t = (F, xn)
        for _ in range(block - 1):
            t = head((t, b))[2]
        t = head((t, b))[3]
        xn = (F, K(xn))
        assert t == (F, xn)
        print(n, block)


if __name__ == "__main__":
    prefixes()
    blocks()
