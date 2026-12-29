"""Finite checks for the parity theorem in note 205b, full beta only."""
import csv
from pathlib import Path

from blc import encode, parse
from formal.square.independent import decode, encode as one_based, normal
from refine import beta

SQUARE3 = "010001101000011000010110000001110011100111010110"
SQUARE2 = "0100011010000110000101100000011100111010110"


def numeral(n):
    x = 0
    for _ in range(n):
        x = (1, x)
    return ((x,),)


def pair(t, a, b, count):
    for _ in range(count):
        t = ((t, a), b)
    return t


def source(d):
    return (((0, 0),), ((0, (((0, numeral(d)), 1),)),))


def require(p, label):
    if not p:
        raise ValueError(label)


def reach(t, expected, limit=5000):
    """Match the exact residual, including every operand, by head steps."""
    args = []
    pending = []
    while len(expected) == 2:
        expected, x = expected
        pending.append(x)
    for count in range(limit):
        while len(t) == 2:
            t, x = t
            args.append(x)
        if t == expected and args == pending:
            return count
        if not args:
            break
        t = beta(t[0], args.pop())
    raise ValueError(("failed launch or update", count, len(args), len(pending)))


def main():
    arch = Path(__file__).parent / "results/rankings/remaining48.csv"
    with arch.open() as fp:
        rows = [r for r in csv.DictReader(fp) if r["input"] == SQUARE3]
    require(len(rows) == 1 and rows[0]["head"] == rows[0]["full"] == "unknown", "snapshot")
    for d, key in [(2, SQUARE2), (3, SQUARE3)]:
        require(parse(key) == source(d) and encode(source(d)) == key, "source")
        D, F = numeral(d), source(d)[1]
        j = d**d
        steps = reach(source(d), pair(F, D, F, j))
        launch = reach(((F, D), F), pair(D, D, D, 2*d - 1))
        print(len(key), "bits,", steps, "steps to", j, "operand pairs,",
              launch, "more to a spine of", 4*d-1)
        for n in range(1, 10):
            N = numeral(n)
            P = (pair(0, D, N, n),)
            # P_n and the numerical applications in the paired and odd rules.
            require(normal(decode(encode((F, N)))) == decode(encode(P)), ("block", d, n))
            reach((F, P), pair(N, D, N, (j+1)*n-1))
            reach((P, F), pair(pair(N, D, D, d), D, N, n-1))
            # When the last operand is F alone, no new numeral is required.
            bits = len(one_based(normal(decode(encode((N, F))))))
            require(bits == (n+10*d+36)*2**(n-1) - (5*d+14), ("tree", d, n))
    require(normal(decode(encode(source(1)))) == decode(encode(numeral(1))), "unit")
    print("Pair counts and final-tree sizes checked at n=1..9 for d=2,3")


if __name__ == "__main__":
    main()
