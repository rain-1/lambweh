"""Finite checks and a sufficient full-normalization test for note 271."""
from functools import cache

from binary264 import D, X, power, row
from blc import encode, parse
from extra234 import reduces
from lift219 import check
from refine import beta, lift

H = (((((0, D), 1), 0),),)
A = (power(0, 4, D),)
Q = 65536


def spine(x, n):
    t = x
    for _ in range(1, n):
        t = t, x
    return t


def source(op, n):
    return (spine(0, n),), op


# Tags Z = numeral, P = positive rank, U = positive X-block.
# A set of tags is a disjunction, UNKNOWN means no conclusion.
Z, P, U = "Z", "P", "U"
UNKNOWN = frozenset()
RANKED = frozenset((Z, P))
BLOCK = frozenset((U,))


def numeral(t):
    for _ in range(2):
        if type(t) is not tuple or len(t) != 1:
            return False
        t = t[0]
    if type(t) is int:
        return False
    while type(t) is tuple and len(t) == 2 and t[0] == 1:
        t = t[1]
    return t == 0


def action(f, a):
    if a == U:
        if f == U:
            return UNKNOWN
        return BLOCK if f == Z else RANKED
    if f == U:
        return frozenset((P,))
    return frozenset((a,)) if f == Z else RANKED


def combine(left, right):
    if not left or not right:
        return UNKNOWN
    possibilities = [action(f, a) for f in left for a in right]
    return frozenset().union(*possibilities) if all(possibilities) else UNKNOWN


MACROS = {spine(X, n): frozenset((tag,)) for n, tag in
          [(1, U), (3, P), (4, P), (5, Z), (6, U)]}


@cache
def classify(t):
    """For a closed BLC term, nonempty return certifies a full normal form."""
    if type(t) is int:
        return UNKNOWN
    if t in MACROS:
        return MACROS[t]
    if len(t) == 1:
        return frozenset((Z,)) if numeral(t) else UNKNOWN
    f, a = t
    # In a closed application context expand only abstraction over X or H.
    if (a in (H, X) and type(f) is tuple and len(f) == 1
            and f not in (H, X) and not numeral(f)):
        return classify(beta(f[0], a))
    if type(f) is tuple and len(f) == 2 and f[0] == H:
        return combine(combine(BLOCK, classify(a)), classify(f[1]))
    return combine(classify(f), classify(a))


def check_spines():
    for op, width in [(H, 33), (X, 34)]:
        check(len(encode(op)) == width)
        for n in range(3, 7):
            t = source(op, n)
            bits = encode(t)
            check(len(bits) == 2 + width + 4*n and parse(bits) == t)
            check(reduces(t, spine(op, n)))
            if op == X:
                check(classify(t) == MACROS[spine(X, n)])
            print(len(bits), "H" if op == H else "X", n, bits)
    check(reduces(((X, 0), 1), (((0, D), 1), 0)))
    check(reduces(((H, 1), 0), (((0, D), 1), 0)))
    check(reduces((X, D), A))
    check(reduces((A, X), power(X, 4, D)))
    check(reduces((A, A), power(A, 4, D)))
    check(reduces(spine(X, 3), (power(X, 4, D), X)))
    check(encode(source(X, 3)) == "010001011010100000010101110000001110011101010110")
    check(encode(source(H, 4)) == "010001010110101010000001010110000001110011101011010")
    check(33 + 28*Q == 1835041)
    i = 0
    for _ in range(4):
        i = row(4, i)
    check(i == 0 and row(3, 2) == 2 and row(1, 2) == 0)
    check(row(2, 0) == 1 and row(2, 1) == 0 and row(Q+1, 1) == 0)
    check(20_000_000_003 + 2 < 2**64)


def check_readout():
    # Normal forms of X^[j] z and its application to D for small j.
    u, p = 0, (0, D)
    for j in range(1, 9):
        old = u
        # The free variable z moves under one more binder here.
        u = (((lift(p, 1), 0), lift(old, 1)),)
        p = ((p, D), old)
        check(reduces((X, old), u))
        check(reduces((u, D), p))
        for h in range(4):
            check(len(encode(lift(u, h))) == (2*h+j+51)*2**(j-1)-20)
            check(len(encode(lift(p, h))) == (2*h+j+49)*2**(j-1)-8)
    # Independent small-count versions of B-block readout.
    for q in (2, 3, 5):
        body, size = 0, 2
        b = (power(0, q, A),)
        for _ in range(3):
            old = body
            body = power(old, q, A)
            check(reduces((b, old), body))
            size = q*(size+2)+34
            check(len(encode(body)) == size)


def check_closure():
    one = (((1, 0),),)
    three = ((power(1, 3, 0),),)
    check(classify(one) == classify(three) == frozenset((Z,)))
    check(not classify(((0,),)) and not classify((0,)))
    check(not classify((X, (X, H))))
    check(not classify((X, X)))
    term = (X, (spine(X, 5), (X, three)))
    for _ in range(20):
        term = ((H, (X, one)), (X, term))
    check(classify(term) == RANKED)
    check(classify(((X, term), X)) == RANKED)
    check(classify((one, X)) == BLOCK)


if __name__ == "__main__":
    check_spines()
    check_readout()
    check_closure()
    print("spine encodings, launch, table indices, readout and closure controls checked")
