"""Audit an unpacked extension, independent of the Lean proof of coverage."""

import csv
import hashlib
import sys
from collections import Counter
from pathlib import Path

from inventory import terms
from pack45 import key
from shard import core

POS = {"BN", "BT", "BE", "BDem", "BExp", "BEndo", "BSF", "BDN", "BKAlg", "Twos"}


def count(path, n):
    keys = set()
    counts = Counter()
    with path.open() as stream:
        for line in stream:
            tag = line.split(maxsplit=1)[0]
            if tag in {"Reset", "T"}:
                continue
            bits = key(line)
            if core(bits) != n or bits in keys:
                raise ValueError(f"{path}: wrong core size or duplicate {bits}")
            keys.add(bits)
            counts[tag in POS] += 1
    return counts, keys


def read(path):
    with open(path) as f:
        return [tuple(map(int, row)) for row in list(csv.reader(f))[1:]]


def inventory(prior, delta):
    old = read(prior)
    new = read(delta)
    if [r[0] for r in new] != list(range(1, 46, 2)):
        raise ValueError("coverage rows out of order")
    rows = []
    for n, visited, residual in new:
        _, previous, prior_res = old[n] if n < 45 else (45, 0, 0)
        fresh, hard = visited - previous, residual - prior_res
        packets, keys = count(Path(f"cert/{n}.certs"), n)
        deferred = Path(f"cert/{n}.open").read_text().split()
        if len(set(deferred)) != len(deferred) or keys.intersection(deferred):
            raise ValueError(f"duplicate deferred case at {n}")
        if n != 45 and deferred:
            raise ValueError(f"unexpected deferred case at {n}")
        more = Counter()
        direct = left = 0
        if n == 45:
            more, other = count(Path("cert/final.certs"), 45)
            remaining = Path("cert/final.bits").read_text().split()
            if remaining != sorted(set(remaining)) or other.intersection(remaining):
                raise ValueError("overlapping or duplicate supplementary cases")
            final = set(remaining)
            if not (other | final) <= set(deferred):
                raise ValueError("unknown supplementary case")
            left = len(final)
            direct = len(deferred) - len(other) - left
        longer = hard - len(keys) - len(deferred)
        rows.append((n, fresh, fresh-hard, longer, packets[True]+more[True],
                     packets[False]+more[False], direct, left))
        if min(rows[-1]) < 0 or sum(rows[-1][2:]) != fresh:
            raise ValueError(rows[-1])
    totals = [sum(col) for col in zip(*rows)]
    print("New cores, quick, longer, normal, negative, direct, open", totals[1:], file=sys.stderr)
    print("Exact, through, exact coverage", terms(45), sum(map(terms, range(46))),
          terms(45)-totals[-1], file=sys.stderr)
    with open("inventory45.csv", "w") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(["core_bits", "new_cores", "quick", "longer", "normal_packet",
                         "divergence_packet", "direct_divergence", "exception"])
        writer.writerows(rows)
    for path in sorted(Path("cert").iterdir()):
        with path.open("rb") as f:
            print(f"{hashlib.file_digest(f, 'sha256').hexdigest()}  {path}")


if __name__ == "__main__":
    inventory(*sys.argv[1:])
