"""Independent arithmetic and integrity checks for the archived 44-bit run."""

import csv
import hashlib
import sys
from collections import Counter
from functools import cache
from pathlib import Path

from shard import core, source


@cache
def terms(n, d=0):
    """Terms of n bits with free indices in [0,d)."""
    if n < 2:
        return 0
    return (
        int(n - 2 < d)
        + terms(n - 2, d + 1)
        + sum(terms(k, d) * terms(n - k - 2, d) for k in range(2, n - 3))
    )


def inventory(coverage):
    positive = {"BN", "BT", "BE", "BDem", "BExp", "BEndo", "Twos"}
    rows = []
    with Path(coverage).open() as f:
        for inputs in csv.DictReader(f):
            n, count, residual = map(
                int, (inputs["size"], inputs["cores"], inputs["residual"])
            )
            if n != len(rows):
                raise ValueError(f"missing core size {len(rows)}")
            tags = Counter()
            digest = hashlib.sha256()
            with open(f"data/{n}.certs", "rb") as packet:
                for raw in packet:
                    digest.update(raw)
                    line = raw.decode("ascii").strip()
                    tag = line.partition(" ")[0]
                    if tag in {"Reset", "T"}:
                        continue
                    if core(source(line)) != n:
                        raise ValueError(f"wrong shard {n}: {line[:100]}")
                    tags[tag] += 1
            normal = sum(tags[k] for k in positive)
            div = sum(tags.values()) - normal
            left = residual - normal - div - int(n == 44)
            if min(left, count - residual) < 0:
                raise ValueError(inputs)
            rows.append(
                (n, terms(n), count, count - residual, left, normal, div, int(n == 44))
            )
            print(f"{digest.hexdigest()}  data/{n}.certs")
    totals = [sum(col) for col in zip(*rows)]
    if len(rows) != 45 or totals[1:] != [
        3392860908,
        29959598,
        28310723,
        109556,
        6985,
        1532333,
        1,
    ]:
        raise ValueError(totals)
    with open("inventory.csv", "w") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(
            [
                "size",
                "closed",
                "cores",
                "quick",
                "longer",
                "normal_packet",
                "divergence_packet",
                "exception",
            ]
        )
        writer.writerows(rows)


if __name__ == "__main__":
    inventory(sys.argv[1])
