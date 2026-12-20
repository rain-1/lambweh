"""Audit apparent failures of flow subsumption, distinguishing cost from precision."""

import csv
from collections import Counter

import blc
import flow
from reach import OUT


def run():
    with (OUT / "head.csv").open() as f:
        rows = {r["bits"]: r for r in csv.DictReader(f)}
    with (OUT / "flow.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["bits", "A", "B", "status", "work"])
        for src, target, k, mode in [
            ("flow0", "flow1", 1, 0),
            ("flow1", "flow2", 2, 0),
            ("flow1", "alias", 1, 1),
            ("single", "flow1", 1, 0),
            ("single", "alias", 1, 1),
            ("table2", "flow0", 0, 0),
            ("table2", "flow2", 2, 0),
            ("table2", "alias", 1, 1),
        ]:
            counts = Counter()
            for b in sorted(rows, key=lambda x: (len(x), x)):
                r = rows[b]
                if r[src] != "1" or r[target] != "0":
                    continue
                info = {}
                p = flow.analyze(blc.parse(b), k, 60000, mode, diagnostic=info)
                if p and p["work"] < 2000:
                    raise ValueError((b, p))
                counts[info["status"]] += 1
                w.writerow([b, src, target, info["status"], info["work"]])
            print(src, target, counts, flush=True)


if __name__ == "__main__":
    run()
