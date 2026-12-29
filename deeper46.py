"""Discover and replay a two-live-argument coinduction for specialist 5.

Run with python3 deeper46.py. See reports/221-full.md for the macro identities.
The proof is in the marker equalities, not the length of any finite run.
"""

from dataclasses import dataclass
from functools import cache

from blc import parse


@dataclass(frozen=True, eq=False)
class Tree:
    op: str
    args: tuple


# Intern trees. All comparisons below are exact syntactic equality.
@cache
def node(op, *args):
    return Tree(op, args)


F, D, A, L, r, v = map(node, "FDALrv")


def T(x): return node("T", x)
def K(x): return node("K", x)
def B(x): return node("B", x)
def Q(x): return node("Q", x)
def Y(x): return node("Y", x)
def app(x, y): return node("app", x, y)


def P(x, y):
    if x == y == T(F):
        return D
    if x == D and y == F:
        return A
    if x == y == T(A):
        return L
    if x == A and y.op == "P" and y.args[0] == A:
        return Y(y.args[1])
    return node("P", x, y)


def contract(x, y):
    """Some compatible beta reductions of x y, possibly zero."""
    if x.op == "T":
        return P(x.args[0], y)
    if x.op == "K":
        return x.args[0]
    if x.op == "P":
        a, b = x.args
        return K(contract(a, contract(b, y)))
    if x.op == "Y":
        return K(K(B(B(contract(F, contract(x.args[0], y))))))
    if x == L:
        return K(Y(y))
    if x == D:
        return K(B(y))
    if x == A:
        return K(B(contract(F, y)))
    if x.op == "B":
        return K(Q(contract(x.args[0], y)))
    if x == F:
        if y == L:
            return Y(T(L))
        if y.op == "K":
            return app(y.args[0], y)
        if y.op == "P":
            a, b = y.args
            return contract(a, contract(b, T(y)))
        if y.op == "T":
            return K(contract(y.args[0], P(y, y)))
    return app(x, y)


def marker(i):
    return node(str(i))


def expose(x, *, search=False):
    """Return head, pending stack, number of fresh operands, macro ticks."""
    stack = []
    supplied = 0
    for tick in range(1000):
        if x.op == "app":
            x, arg = x.args
            stack.append(arg)
            continue
        if x.op == "Q":
            x = contract(F, x.args[0])
            stack.append(K(x))
            continue
        if search and len(stack) >= 20 and stack[-4] == K(Q(x)):
            return x, stack[::-1], supplied, tick
        if x in (r, v) or x.op.isdigit():
            return x, stack[::-1], supplied, tick
        if not stack:
            stack.append(marker(supplied))
            supplied += 1
        arg = stack.pop()
        reduced = contract(x, arg)
        if reduced == app(x, arg):
            assert x == F
            stack.extend((arg, T(arg)))
            x = arg
        else:
            x = reduced
    raise RuntimeError("no checkpoint")


def replace(t, old, new):
    if t == old:
        return new
    return node(t.op, *(replace(a, old, new) for a in t.args))


def describe(name, result, head, first, second):
    actual, stack, count, ticks = result
    assert actual == head and stack[:2] == [first, second]
    assert ticks > 0 and count <= 10 and len(stack) >= 10
    print(name, "required", count, "returned", len(stack), "ticks", ticks)


def prove():
    source = parse("0100010110101000010110000000011111001111011010")
    tx = ((((3, (2, 1)),),),)
    assert source == ((((0, 0), 0),), (((0, tx), 0),))
    h, pending, supplied, tick = expose(app(app(F, F), F), search=True)
    seed = K(Q(h))
    assert supplied == 3 and pending[3] == seed and len(pending) >= 10
    print("checkpoint", supplied, len(pending), tick)

    # Infer M and I from the first and second outputs of X on markers.
    p, q = marker(0), marker(1)
    result = expose(seed)
    left, right = result[1][:2]
    m = replace(left, q, r)
    i = replace(replace(right, left, v), q, r)
    assert m.op == i.op == "T"
    z = Y(B(Y(T(L))))
    u = T(P(L, T(z)))
    w = Y(P(z, u))

    def H(t):
        return Y(K(K(K(Y(P(z, P(w, t)))))))

    def C(t):
        return T(P(L, contract(u, t)))

    s = C(T(w))
    j = H(app(r, v))
    assert h == H(s) and m == C(contract(s, r))
    assert i == T(app(app(F, j), K(Q(Y(K(j))))))

    def M(x):
        return replace(m, r, x)

    def I(x, y):
        return replace(replace(i, r, x), v, y)

    # Structural equalities exclude any hidden dependence on extra markers.
    assert not any(replace(w, marker(j), F) != w
                   for w in (seed, m, i) for j in range(10))
    describe("X", result, q, M(q), I(q, M(q)))
    describe("M", expose(m), r, app(p, q), I(r, app(p, q)))
    describe("I", expose(i), r, v, app(p, q))
    describe("h", expose(h), marker(3), M(marker(3)), I(marker(3), M(marker(3))))


if __name__ == "__main__":
    prove()
