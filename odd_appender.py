"""Finite beta identities for the odd-parameter appender family. Note 204b."""
import csv
from pathlib import Path

from blc import encode, parse
from refine import beta, simplify


BITS = "010001101000010110000001110011100111010000110110"


def check(ok):
    if not ok:
        raise ValueError("appender check failed")


def C(n):
    v = 0
    for _ in range(n):
        v = (1, v)
    return ((v,),)


def append(t, u, n):
    for _ in range(n):
        t = (t, u)
    return t


def B(u, k=1):
    return (append(0, u, k),)  # closed u


def apply(f, x):
    body, = f
    return beta(body, x)


def expand(count, f, arg):
    """Expand C_count f arg, contracting only the f wrappers."""
    t = apply(apply(C(count), f), arg)

    def visit(node, n):
        if not n:
            check(node == arg)
            return node
        op, a = node
        check(op == f)
        return apply(f, visit(a, n-1))

    return visit(t, count)


def main():
    F = (((0, C(3)), ((0, 1),)),)
    rows = csv.DictReader(Path("results/rankings/remaining48.csv").read_text().splitlines())
    check([r for r in rows if r["full"] == "unknown"][714]["input"] == BITS)
    check(parse(BITS) == (((0, 0),), F) and encode(parse(BITS)) == BITS)
    check(apply(*parse(BITS)) == (F, F))
    check(apply(F, F) == ((F, C(3)), B(F)))
    check(apply(F, C(3)) == ((C(3), C(3)), B(C(3))))
    t = (C(3), C(3))
    for _ in range(10):
        t = simplify(t)
    check(t == C(27))
    check(expand(27, B(C(3)), B(F)) == append(B(F), C(3), 27))
    check(apply(B(F), C(3)) == (C(3), F))
    check(apply(apply(C(3), F), C(3)) == (F, (F, (F, C(3)))))

    # The exponents in these tests are small independent parameters.
    # No reduction of the enormous indices in the proof is attempted.
    for n in (3, 5):
        N = C(n)
        for p in (1, 3, 5, 27):
            P = B(N, p)
            for x in (1, 2, 3, 5):
                check(expand(x, P, P) == append(P, N, x*p))
                check(apply(P, N) == append(N, N, p))
                check(expand(x, P, N) == append(N, N, x*p))
                for a in (1, 3, 5):
                    Q = B(P, a)
                    check(expand(x, P, B(Q)) == append(B(Q), N, x*p))
                    check(apply(B(Q), N) == (N, Q))
                    check(expand(n, Q, N) == append(N, P, n*a))
    print("48-bit source, 27-copy launch, pair and inner loop identities OK")


if __name__ == "__main__":
    main()
