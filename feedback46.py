"""Directional beta checks for note 213c."""
from functools import cache
import blc
import strict46


class Node:
    def __init__(self, symbol, args=()):
        self.symbol, self.args = symbol, args

    def __call__(self, *items):
        return make(self.symbol, self.args + items)


make = cache(Node)
F, K, L, D, A, U, v, y = map(make, "FKLDAUvy")
B = L(L(F))
T = D(B)


def E(x):
    return F(D(x))


def Z(x):
    return L(D(x))


def Q(x):
    return L(B(x), L(L(B(x))))


def J(x):
    return F(T(x))


def M(x):
    return L(U, x)


def G(x, z):
    return F(Q(x)(z))


def H(x):
    return Z(Q(x))(Z(Z(Q(x))))


def g(x, z):
    if x == A:
        return J(M(J(z)))
    return J(F(x.args[1](K(J(z)))))


def step(t):
    """Unfold the templates at the head."""
    a = t.args
    op = t.symbol
    if op == "F" and a:
        return a[0](L(a[0]), *a[1:])
    if op == "L" and len(a) >= 3:
        x, b, z = a[:3]
        return x(b(x(K(z))), *a[3:])
    if op == "K" and len(a) >= 2:
        return a[0](*a[2:])
    if op == "D" and len(a) >= 2:
        return F(a[0](a[1]), *a[2:])
    if op == "U" and a:
        return K(J(F(a[0])), *a[1:])
    if op == "A" and a:
        return K(J(M(J(a[0]))), *a[1:])
    # Two beta reductions under binders used in the preliminary identities.
    if op == "L" and len(a) == 2 and a[1].symbol == "K" and len(a[1].args) == 1:
        return K(a[0](a[1].args[0]))
    if op == "L" and len(a) == 2 and a[0] == F:
        return D(a[1])
    if op == "D" and len(a) == 1 and a[0].symbol == "K" and len(a[0].args) == 1:
        return K(F(a[0].args[0]))
    if (op == 'D' and len(a) == 1) or (op == 'L' and len(a) == 2):
        u = step(a[-1])
        if u is not None:
            return make(op, a[:-1]+(u,))
    return None


@cache
def exact(s, t, fuel):
    return find(s, t, fuel, False) is not None


def find(s, t, fuel, prefix):
    for i in range(fuel+1):
        gap = len(s.args) - len(t.args)
        if s == t or (s.symbol == t.symbol and (gap == 0 or prefix and gap > 0) and
                      all(a == b or (fuel > i and exact(a, b, fuel-i-1))
                          for a, b in zip(s.args, t.args))):
            return s.args[len(t.args):]
        s = step(s)
        if s is None:
            break
    return None


def check(s, t, prefix=False, extra=0):
    tail = find(s, t, 80, prefix)
    if tail is None or len(tail) < extra:
        raise ValueError((s.symbol, len(s.args), t.symbol, len(t.args), "failed"))


def stages(x):
    b = B(x)
    a = F(g(x, K(v)))
    q1 = L(b, a)
    q2 = F(a(b(K(Z(q1)))))
    check(x(v), K(g(x, v)))
    check(E(x(K(v))), F(g(x, K(v))))
    check(G(x, v), E(x(K(q1))))
    check(E(q1), E(x(K(q2))))
    check(E(q2), a, True)
    h = H(x)
    z = Z(Q(x))
    d = Z(z)(D(Q(x))(K(v)))
    a0 = D(Q(x))(K(v), D(z)(K(Z(d))))
    j = a0(D(Q(x))(K(L(z(a0)))))
    check(h(v), G(x, d))
    check(E(d), G(x, j), True)
    check(E(j), G(x, K(v)), True)


def controls():
    source = (((0, (0, 0)),), strict46.F)
    if blc.encode(source) != '0100011001101000011000000111100111001111000110':
        raise ValueError("input mismatch")
    # Open a lambda on both sides for the definitions of T, U and A.
    check(F(F, v), step(T(v)))
    check(B(L(T), v), step(U(v)))
    check(F(L(U), v), step(A(v)))
    check(F(U), K(J(F(L(U)))))
    check(B(y, v), D(y(K(F(v)))))
    check(J(y), E(y(K(Q(y)))))
    check(J(K(y)), E(y))
    p = K(E(Q(M(y))))
    check(J(M(y)), y(p, L(y(p))), True, 1)
    t = L(H(A))
    x = M(F(t))
    stages(A)
    stages(x)
    check(F(g(A, K(v))), E(v), True)
    check(F(g(x, K(v))), t(L(t), K(E(v))), True)
    print("Source, three-stage calculations and connecting prefixes checked.")


if __name__ == "__main__":
    controls()
