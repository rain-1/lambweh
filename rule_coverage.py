"""Measure overlap with prior proofs and check the hard halting controls."""

import csv
from collections import Counter

from weight import prove


def report(path):
    counts = Counter()
    with open(path) as data:
        for row in csv.DictReader(data):
            p = prove(row["bits"])
            if row["status"] in ("late_halt", "dag", "church"):
                if p:
                    raise ValueError(row)
                continue
            if row["status"] == "unknown":
                continue
            counts["total"] += 1
            if p:
                counts["after_prefix" if p["steps"] else "immediate"] += 1
    return counts


if __name__ == "__main__":
    import sys

    print(report(sys.argv[1]))
