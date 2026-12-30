"""Count mixed X/H trees surviving the forbidden patterns of note 273."""
from collections import Counter
import csv
from fractions import Fraction
from math import comb
from pathlib import Path
from io import StringIO
import argparse

from mixed271 import (ATOMS, P, Q, HEAD, BODY, NORMAL, trees, classify, recognize)
from blc import encode, parse

BAD3 = {(P, (P, Q)), ((P, Q), P), ((Q, P), Q)}
LEDGER = Path(__file__).parent / "results" / "period" / "mixed.csv"


def name(t):
    if t in ATOMS:
        return "X" if t == P else "H"
    return f"({name(t[0])} {name(t[1])})"


def contains(t, patterns):
    return t in patterns or (t not in ATOMS and any(contains(c, patterns) for c in t))


def avoids(n, roots4):
    """Count by leaf number. Subtract only minimal forbidden roots."""
    a = [0, 2]
    for k in range(2, n+1):
        a.append(sum(a[i]*a[k-i] for i in range(1, k))
                 - {3: len(BAD3), 4: roots4}.get(k, 0))
    return a


def total(n):
    return (1 << n) * comb(2*n-2, n-1) // n


def ledger():
    negative = {HEAD, BODY}
    assert BAD3 == {t for t in trees(3, ATOMS) if classify(t) in negative}
    more = {t for t in trees(4, ATOMS)
            if classify(t) in negative and not contains(t, BAD3)}
    assert len(more) == 16
    buf = StringIO()
    out = csv.writer(buf, lineterminator="\n")
    out.writerow(("leaves", "tree", "bits", "blc", "weak_head", "full_normal_form",
                  "minimal_forbidden", "automatic_negative"))
    for n in range(1, 5):
        histogram = Counter()
        for t in trees(n, ATOMS):
            bits = encode(t)
            assert parse(bits) == t
            result = classify(t)
            assert result in (NORMAL, HEAD, BODY)
            assert (result in negative) == contains(t, BAD3 | more)
            auto = recognize(t)
            if auto:
                assert result in negative and (auto != HEAD or result == HEAD)
            histogram[result] += 1
            out.writerow((n, name(t), len(bits), bits, int(result != HEAD),
                          int(result == NORMAL), int(t in BAD3 | more), auto or ""))
        print(n, histogram)
    for n in range(1, 8):
        ts = list(trees(n, ATOMS))
        assert len(ts) == total(n)
        assert avoids(n, 16)[n] == sum(not contains(t, BAD3 | more) for t in ts)
        assert avoids(n, 0)[n] == sum(not contains(t, BAD3) for t in ts)
    return buf.getvalue()


def check():
    print("leaves, upper bound on fraction normalizing")
    for extra, r in [(0, Fraction(16, 125)), (16, Fraction(13, 100))]:
        assert 8*r > 1 and 2*r - 3*r**3 - extra*r**4 < Fraction(1, 4)
        counts = avoids(1000, extra)
        assert sum(counts[i]*r**i for i in range(1, 4)) < Fraction(1, 2)
        print("extra forbidden roots", extra)
        for n in (10, 25, 50, 100, 200, 500, 1000):
            print(n, f"{counts[n]/total(n):.8g}")
            assert counts[n] * r**n <= Fraction(1, 2)


if __name__ == "__main__":
    if not __debug__:
        raise ValueError("assertions required")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate mixed.csv")
    args = parser.parse_args()
    data = ledger().encode("ascii")
    check()
    if args.write:
        LEDGER.parent.mkdir(parents=True, exist_ok=True)
        LEDGER.write_bytes(data)
    assert LEDGER.read_bytes() == data
