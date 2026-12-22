"""Recompute exact portfolios and family overlap from the timed successes."""

import argparse
import json
from itertools import combinations
from pathlib import Path
from statistics import median

from halting_bench import CAP, METHODS, OUT, TYPES
from intersection_check import require
from rank_bench import read, write

BASE = tuple(m for m in METHODS if m not in TYPES)
PANELS = ("discovery", "swarm", "types", "sample")


def union(masks, methods):
    covered = 0
    for m in methods:
        covered |= masks[m]
    return covered


def best(masks, k):
    return max(
        ((union(masks, c).bit_count(), c) for c in combinations(masks, k)),
        key=lambda p: p[0],
    )


def minimum(masks):
    """Branch on an uncovered question with the fewest potential suppliers."""
    all_wins = union(masks, masks)
    suppliers = {}
    while all_wins:
        bit = all_wins & -all_wins
        key = tuple(m for m, v in masks.items() if v & bit)
        suppliers[key] = bit
        all_wins ^= bit
    clauses = sorted(suppliers, key=len)
    opt = tuple(masks)

    def extend(selected, positions):
        nonlocal opt
        if not positions:
            if len(selected) < len(opt):
                opt = selected
        elif len(selected) < len(opt) - 1:
            for m in positions[0]:
                extend((*selected, m), [p for p in positions if m not in p])
        elif len(selected) == len(opt) - 1:
            # At best an equal-size solution remains.
            return

    extend((), clauses)
    require(union(masks, opt) == union(masks, masks))
    return opt


def summarize(rows, methods=METHODS, cap=CAP):
    mask = {
        m: sum(1 << j for j, r in enumerate(rows) if 0 < int(r[m]) <= cap)
        for m in methods
    }
    old = union(mask, [m for m in methods if m in BASE])
    new = union(mask, [m for m in methods if m in TYPES])
    by_method = {}
    for m, v in mask.items():
        others = union(mask, [k for k in methods if m != k])
        by_method[m] = [v.bit_count(), (v & ~others).bit_count()]
    return {
        "terms": len(rows),
        "methods": by_method,
        "types": new.bit_count(),
        "other": old.bit_count(),
        "union": (old | new).bit_count(),
        "only_types": (new & ~old).bit_count(),
        "only_other": (old & ~new).bit_count(),
        "best": [best(mask, k) for k in range(1, 4)],
        "cover": minimum(mask),
    }


def analyze(folder, save=False):
    data = read(folder / "panels.csv")
    trials = read(folder / "attempts.csv")
    by = {r["input"]: r for r in trials}
    require(len(by) == len(trials) and set(by) == {r["input"] for r in data})
    require(
        all(
            set(r) == set(METHODS) | {"input"}
            and all(0 != int(r[m]) <= CAP for m in METHODS)
            for r in trials
        )
    )
    groups = {
        p: {r["input"] for r in data if r["panel"] == p} for p in (*PANELS, "control")
    }
    require(sum(map(len, groups.values())) == len(data))
    controls = groups.pop("control")
    pooled = set.union(*groups.values())
    require(not pooled & controls)
    require(
        all((r["input"] in controls) == (r["reference"] == "diverge") for r in data)
    )
    require(all(int(by[b][m]) < 0 for b in controls for m in METHODS))
    groups["pooled"] = pooled
    groups["outside_types"] = pooled - groups["types"]
    metrics = {}
    for p, bs in groups.items():
        rows = [by[b] for b in sorted(bs)]
        metrics[p] = summarize(rows)
        metrics[p]["short"] = summarize(rows, cap=5000)
    for label, methods in [("intersection_methods", TYPES), ("other_methods", BASE)]:
        metrics[label] = summarize([by[b] for b in sorted(pooled)], methods)
    wins = {m: {b for b in pooled if int(by[b][m]) > 0} for m in METHODS}
    table = []
    for m in METHODS:
        costs = [int(by[b][m]) for b in wins[m]]
        table.append(
            {
                "method": m,
                "hits": len(costs),
                "exclusive": metrics["pooled"]["methods"][m][1],
                "median_win_us": median(costs) if costs else "",
                "cpu_s": round(sum(abs(int(by[b][m])) for b in pooled) / 1e6, 3),
                "contained_in": " ".join(
                    k for k in METHODS if k != m and wins[m] and wins[m] <= wins[k]
                ),
            }
        )
    pairs = [
        {"method": m, **{k: len(wins[m] - wins[k]) for k in METHODS}} for m in METHODS
    ]
    combined = set.union(*(wins[m] for m in TYPES))
    baseline = set.union(*(wins[m] for m in BASE))
    exclusive = [
        {"input": b, "methods": " ".join(m for m in TYPES if b in wins[m])}
        for b in sorted(combined - baseline, key=lambda b: (len(b), b))
    ]
    files = {"scores.csv": table, "differences.csv": pairs, "only_types.csv": exclusive}
    stats = json.dumps(metrics, indent=2) + "\n"
    if save:
        (folder / "summary.json").write_text(stats)
        for f, rows in files.items():
            write(folder / f, rows)
    else:
        require((folder / "summary.json").read_text() == stats)
        for f, rows in files.items():
            require(
                read(folder / f) == [{k: str(v) for k, v in r.items()} for r in rows]
            )
    return metrics


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=Path, default=OUT)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    for name, p in analyze(args.out, args.write).items():
        print(name, {k: v for k, v in p.items() if k not in ("methods", "short")})
