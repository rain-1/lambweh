"""Measure label minima with *no* probe constraint for the two-probe successes."""

import csv
import json
from collections import Counter

import blc
import probe_order as order
from probe_bench import ROOT


def alternative(t, current):
    # Three labels have at most two finite runs. A smaller three-label proof
    # would already have been found by the two-probe search.
    best = None
    for n in range(current - 1, 3, -1):
        p = order.synthesize(t, n, n)
        if p is None:
            break
        best = p
    return tighten(t, best)


def tighten(t, best):
    """Among label-optimal improvements, try successively fewer probes."""
    while best and len(best["probes"]) > 3:
        p = order.synthesize(t, len(best["probes"]) - 1, len(best["columns"][0]))
        if p is None:
            break
        best = p
    return best


def main():
    stats = {}
    for name in ("ledger", "42", "mixed"):
        with (ROOT / f"{name}.csv").open() as f:
            rows = list(csv.DictReader(f))
        checked = Counter()
        changes = {}
        for r in rows:
            if not r["at_most_two"]:
                continue
            n = int(r["at_most_two"])
            if n > 4:
                p = alternative(blc.parse(r["bits"]), n)
                if p:
                    changes[r["bits"]] = p
                    n = len(p["columns"][0])
            checked[n] += 1
        stats[name] = {"sizes": dict(sorted(checked.items())), "improvements": changes}
        print(name, checked, len(changes), flush=True)
    (ROOT / "unrestricted.json").write_text(json.dumps(stats, indent=2) + "\n")


if __name__ == "__main__":
    main()
