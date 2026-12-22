"""Portfolio comparison at a common total budget and a source-disjoint test."""

import argparse
from itertools import combinations

from halting_bench import CAP, METHODS, OUT, TYPES
from halting_cover import BASE, union
from intersection_check import require
from rank_bench import read, write


def select(data, train, test, methods, k):
    """Maximize training coverage. Break ties in declaration order, never on test."""
    indices = sorted(train | test)
    held = sum(1 << j for j, b in enumerate(indices) if b in test)
    mask = {
        m: sum(1 << j for j, b in enumerate(indices) if 0 < int(data[b][m]) <= CAP // k)
        for m in methods
    }

    def score(c):
        return (union(mask, c) & ~held).bit_count()

    chosen = max(combinations(methods, k), key=score)
    hits = union(mask, chosen)
    return {
        "size": str(k),
        "methods": " ".join(chosen),
        "training": str(score(chosen)),
        "test": str((hits & held).bit_count()),
        "total": str(hits.bit_count()),
    }


def portfolios():
    rows = read(OUT / "panels.csv")
    train = {r["input"] for r in rows if r["panel"] in ("discovery", "swarm", "types")}
    test = {r["input"] for r in rows if r["panel"] == "sample"} - train
    data = {r["input"]: r for r in read(OUT / "attempts.csv")}
    print("training", len(train), "test", len(test))
    for label, methods in [("all", METHODS), ("types", TYPES), ("other", BASE)]:
        for k in range(1, 7):
            yield {"family": label, **select(data, train, test, methods, k)}


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    records = list(portfolios())
    path = OUT / "portfolio.csv"
    if args.write:
        write(path, records)
    else:
        require(read(path) == records)
