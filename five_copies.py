"""Replay note 136 on the old 45–48 bit census without expanding the scores."""

import csv
import gzip
from pathlib import Path

import blc
import iterate_classes
import normal_size

D = (((1, (1, 0)),),)
H = (((0, D), 0),)
SWEEP = Path(__file__).parent / "results/sweep"


def trees(n):
    if n == 1:
        yield 0
    for i in range(1, n):
        for f in trees(i):
            for x in trees(n - i):
                yield f, x


def left(n):
    x = 0
    for _ in range(n - 1):
        x = x, 0
    return ((x,), H)


def check():
    old = blc.encode((left(4),))
    with gzip.open(SWEEP / "full46.hex.gz", "rt") as rows:
        assert (
            next(v for x, v in map(str.split, rows) if int(x, 16) == int(old, 2))
            == "halt"
        )
    with (SWEEP / "open48.csv").open() as f:
        pending = {r["input"] for r in csv.DictReader(f) if r["full"] == "unknown"}
    terms = [((x,), H) for x in trees(5)]
    assert len(set(terms)) == 14
    for t in terms:
        b = blc.encode(t)
        assert len(b) == 48 and b in pending
        proof = iterate_classes.search(t)
        assert proof and iterate_classes.validate(t, proof)
        if t == left(5):
            print(b, proof)
    # Check the literal T recurrence and both small Church calculations.
    x = 0
    for j in range(10):
        assert len(blc.encode((x,))) == 22 * 2**j - 18
        x = ((x, D), x)
    assert normal_size.trees(left(2)).bits == 22 * 2**16 - 18
    # C_a (C_k H) composes the k-fold iterate a times. 2*3 differs from 2**3.
    three = (((1, (1, (1, 0))),),)
    sample = three, (D, H)
    assert normal_size.trees(sample).bits == 22 * 2**6 - 18
    assert normal_size.closures(sample).bits == 22 * 2**6 - 18
    assert 2 ** (2**2) == 16
    assert 16 ** (2 ** (2**2)) == 2**64
    print(len(terms), "full normalization proofs")


if __name__ == "__main__":
    check()
