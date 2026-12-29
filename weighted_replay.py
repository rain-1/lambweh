"""Replay the 177 note 164 normalizers with exact unshared costs."""
from collections import Counter
import csv
from pathlib import Path
import sys

from blc import parse
from normal_size import Limit, Size, stack, trees
from weighted_size import weighted, require


def solve(t):
    for limit, weights in ((35000, 200000), (260000, 700000)):
        try:
            return weighted(t, limit=limit, weights=weights), f"weighted-{limit}"
        except Limit:
            pass
    return stack(t, limit=400000), "stack-400000"


def replay():
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow(["input", "normal_bits", "normal_order", "method", "previous", "tree_check"])
    inputs = Path(__file__).parent / "results" / "halting" / "normal.csv"
    with inputs.open() as f:
        rows = list(csv.DictReader(f))
    require(len({r["input"] for r in rows}) == len(rows) == 177, "panel changed")
    counts = Counter()
    for r in rows:
        t = parse(r["input"])
        ans, method = solve(t)
        prior = bool(r["normal_bits"])
        require(prior == bool(r["normal_order"]), "partial pair")
        if prior:
            require(ans == Size(int(r["normal_bits"]), int(r["normal_order"])), r["input"])
        try:
            other = trees(t, limit=35000)
        except (Limit, RecursionError):
            check = "cutoff"
        else:
            require(ans == other, r["input"])
            check = "match"
        counts[prior, method, check] += 1
        out.writerow([r["input"], ans.bits, ans.steps, method, int(prior), check])
    for key, n in sorted(counts.items()):
        print(*key, n, file=sys.stderr)


if __name__ == "__main__":
    sys.setrecursionlimit(10000)
    replay()
