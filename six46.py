"""Lambweh note 215. Two calls on a recursively generated class of boxes."""

from functools import cache
from blc import encode, parse
from refine import beta, lift, bounded

SOURCE = "0100010110101000011000000110000111110011110110"


def K(t):
    return (lift(t, 1),)


def R(t):
    return ((0, K(lift(t, 1))),)


def T(t):
    return (((0, K((lift(t, 2), (1, 0)))),),)


def V(a, b):
    return ((0, K((lift(a, 1), (lift(b, 1), 0)))),)


F = ((0, T(0)),)
H = V(T(F), F)
A = T(H)
W = V(H, T(A))


def P(t):
    return V(F, t)


def Q(t):
    return V(H, t)


def D(t):
    return V(A, t)


U = P(W)


def E(t):
    return V(U, t)


def check(p):
    if not p:
        raise ValueError("case 6 check failed")


def contract(t, path=""):
    """Contract exactly one redex at this path, 0 for body or left."""
    if path:
        k = int(path[0])
        return t[:k] + (contract(t[k], path[1:]),) + t[k+1:]
    f, a = t
    check(type(f) is tuple and len(f) == 1)
    return beta(f[0], a)


def trace(t, goal, *paths):
    for path in paths:
        t = contract(t, path)
    check(t == goal)


def box(t):
    """Generic box with a free metavariable for its payload function."""
    return ((0, K((lift(t, 1), 0))),)


def equations():
    x, y, z = 0, 1, 2
    b = box(x)
    trace((T(x), y), V(x, y), "")
    trace((b, K(y)), y, "", "")
    trace((b, T(y)), R((y, (x, T(y)))), "", "", "0101")
    trace((F, b), R((b, (x, T(b)))), "", "", "", "0101")
    trace((H, b), P((F, b)), "", "", "", "")
    trace((R(x), b), x, "", "", "")
    trace((V(x, y), b), (x, (y, b)), "", "", "")
    trace((V(x, y), T(z)), R((z, (x, (y, T(z))))), "", "", "0101")

    # The U rule. Use a generic box b as input.
    trace((U, b), (F, (H, D(b))), "", "", "", "1", "1", "1", "11")
    trace((H, D(b)), P((F, D(b))), "", "", "", "")
    g = P(R(x))
    trace((F, g), R((g, (F, (R(x), T(g))))), "", "", "", "0101")
    trace((R(x), T(g)), R((g, x)), "", "", "0101")
    trace((F, R(y)), R((R(y), y)), "", "", "", "0101")
    trace((g, R(y)), (F, x), "", "", "", "1", "1", "1")
    trace((F, D(x)), R(Q((x, Q((x, T(D(x))))))), "", "", "", "0101",
          "0101", "010", "010", "010", "010")

    # Original program and the exceptional seed.
    src = ((((0, 0), 0),), F)
    check(encode(src) == SOURCE)
    trace(src, (F, H), "", "0", "0", "0", "", "", "", "1")
    trace((F, H), R((H, (T(F), (F, T(H))))), "", "", "", "0101")
    trace((F, T(H)), W, "", "")
    trace((H, U), P((F, U)), "", "", "", "")
    trace((F, U), R((U, (F, (W, T(U))))), "", "", "", "0101")
    trace((W, T(U)), R((U, (H, D(T(U))))), "", "", "0101", "01011")


# Increasing labels are stronger. T(N) and T(U) are distinct input
# shapes, never treated as N by themselves.
NONE, TN, TU, N, S, B = range(6)
SEED = R((U, (F, R((U, (H, D(T(U))))))))
PREFIX = ((((0, 0), 0),), F)


def unbox(t):
    """Contract constant applications with a variable as operand."""
    if type(t) is int:
        return t
    u = tuple(map(unbox, t))
    if (len(u) == 2 and type(u[1]) is int and type(u[0]) is tuple
            and len(u[0]) == 1 and beta(u[0][0], 0) == beta(u[0][0], 1)):
        return beta(u[0][0], u[1])
    return u


def step(t):
    if type(t) is int or len(t) == 1:
        return None
    a, b = t
    u = step(a)
    if u is not None:
        return u, b
    u = step(b)
    if u is not None:
        return a, u
    if type(a) is tuple and len(a) == 1:
        return unbox(beta(a[0], b))
    return None


def infer(term, fuel=60):
    """Recognize the grammar, allowing bounded compatible reductions."""
    @cache
    def grade(t):
        nonlocal fuel
        g = direct(t)
        if g != NONE or fuel <= 0 or not bounded(t):
            return g
        u = step(t)
        if u is None or not bounded(u):
            return g
        fuel -= 1
        return grade(u)

    def direct(t):
        if type(t) is int:
            return NONE
        if len(t) == 2:
            a, b = t
            q = grade(b)
            if q >= N:
                if a == U:
                    return B
                if a == F:
                    return B if q >= S else N
                if a == H:
                    return B if q >= S else S
            p = grade(a)
            if p >= N:
                if q == TN:
                    return N
                if q >= N:
                    return B if p >= S else S
            if p == TN and (q >= N or q == TN):
                return N
            if p == TU and (q >= N or q == TN):
                return S
            return NONE

        # Capture-free recovery of closed constructor arguments. Rebuild
        # each template exactly before using the argument's grade.
        try:
            a = t[0][0][1][0][0]
        except (TypeError, IndexError):
            pass
        else:
            if T(a) == t:
                if a == U:
                    return TU
                if grade(a) >= N:
                    return TN
        try:
            payload = t[0][1][0]
        except (TypeError, IndexError):
            return NONE
        if R(payload) == t and grade(payload) >= S:
            return B if grade(payload) == B else N
        try:
            a, b = payload[0], payload[1][0]
        except (TypeError, IndexError):
            return NONE
        if V(a, b) != t:
            return NONE
        q = grade(b)
        if a in (F, H) and q >= N:
            return B if q == B else S
        if a == A and (q >= N or q == TU):
            return N
        if q >= N or q == TN:
            if a == U:
                return S
            if grade(a) >= N:
                return N
        return NONE

    return grade(term)


def decide(bits):
    return "diverge" if infer(parse(bits)) == B else "unknown"


def controls():
    e = D(T(U))
    check(infer(e) == N)
    check(infer(T(e)) == TN)
    check(infer(E(T(e))) == S)
    check(infer((e, e)) == S)
    check(infer(((e, e), e)) == B)
    check(infer((e, T(e))) == N)
    check(infer((T(e), T(e))) == N)
    check(infer((T(U), e)) == S)
    check(infer((U, e)) == B)
    check(infer(SEED) == B)
    check(infer(PREFIX, fuel=0) == NONE)
    check(decide(SOURCE) == "diverge")
    check(infer((F, H)) == B)
    check(infer((F, U)) == B)
    for t in (F, H, W, U, (0,), ((F,), PREFIX), R(F), D(T(F))):
        check(decide(encode(t)) == "unknown")


if __name__ == "__main__":
    equations()
    controls()
    print("Source, box equations and recursive grade checks passed.")
