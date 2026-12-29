"""Finite checks for the two pusher actions in note 205c."""
import csv
from pathlib import Path

from blc import encode, parse
from formal.square.independent import decode, normal
from odd48 import numeral, pair, reach, require

BITS = "010001101000011000010110011100000011100111010110"
D = numeral(2)
F = ((0, (((0, (1, D)), 1),)),)


def main():
    with (Path(__file__).parent / "results/rankings/remaining48.csv").open() as fp:
        row = list(csv.DictReader(fp))[913]
    require(row["input"] == BITS and row["full"] == "unknown", "snapshot row 914")
    source = parse(BITS)
    require(source == (((0, 0),), F), "literal")
    T = (((0, (F, D)), F),)
    four = (D, D)
    prefix = pair(F, four, D, 6)
    first = reach(source, ((prefix, T), F))
    spine = pair(pair(D, (four, D), four, 4), four, D, 5)
    second = reach(prefix, spine)
    print("launch", first, "head steps,", second, "more to the numerical spine")
    for n in range(1, 10):
        N = numeral(n)
        A = (N, D)
        P = (pair(0, A, N, n),)
        PA = (pair(0, numeral(2**n), N, n),)
        require(normal(decode(encode((F, N)))) == decode(encode(PA)), ("append", n))
        reach((F, P), pair((((A, (P, D)), P), N), A, N, n-1))
        reach((P, F), pair(pair(N, (A, D), A, 2**n), A, N, n-1), limit=50000)
        reach(((N, (F, D)), F), pair(F, four, D, 2*n))
    print("all three residual identities verified for n=1..9")


if __name__ == "__main__":
    main()
