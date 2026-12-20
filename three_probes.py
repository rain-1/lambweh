"""Reproduce the ordered frontier after two binder probes. Notes 81–82."""

import argparse
import csv
import json
from collections import Counter
from pathlib import Path

import blc
import chain_barrier
import probe_order as order

ROOT = Path(__file__).parent / "results/probes"
DATA = ROOT / "three.jsonl"
STAGES = {"ground": (False, False), "boundary": (True, False), "extra": (True, True)}


def frontier():
    with (ROOT / "ledger.csv").open() as f:
        xs = [r["bits"] for r in csv.DictReader(f) if not r["at_most_two"]]
    return sorted(xs, key=lambda s: (len(s), s))


def classify(t):
    p = order.minimum(t, 3)
    if p:
        return "three", p
    for stage, (induction, deepen) in STAGES.items():
        if chain_barrier.excludes(t, induction, deepen=deepen):
            return stage, None
    p = order.minimum(t, 4)
    return ("four", p) if p else ("open", None)


def summary(rows):
    counts = Counter()
    sizes = {name: Counter() for name in ("three", "four")}
    examples = {}
    for r in rows:
        stage = r["status"]
        counts[stage] += 1
        examples.setdefault(stage, r["bits"])
        if stage in sizes:
            sizes[stage][len(r["proof"]["columns"][0])] += 1
    return {
        "terms": len(rows),
        "counts": dict(counts),
        "minimum_labels": {k: dict(sorted(c.items())) for k, c in sizes.items()},
        "smallest_example": examples,
    }


def verify(rows, audit=False):
    """Always replay positive witnesses. With audit, recompute exclusions too."""
    assert [r["bits"] for r in rows] == frontier()
    for r in rows:
        t = blc.parse(r["bits"])
        status = r["status"]
        if status in ("three", "four"):
            p = r["proof"]
            k = 3 if status == "three" else 4
            assert len(p["probes"]) == k and order.validate(t, p)
            if audit:
                assert order.synthesize(t, k - 1) is None
                assert order.synthesize(t, k, len(p["columns"][0]) - 1) is None
        elif status in STAGES:
            if audit:
                induction, deepen = STAGES[status]
                assert chain_barrier.excludes(t, induction, deepen=deepen)
        else:
            assert status == "open"
            if audit:
                assert order.synthesize(t, 4) is None
                assert not chain_barrier.excludes(t, deepen=True)


def save(rows):
    verify(rows)
    DATA.write_text("".join(json.dumps(r, separators=(",", ":")) + "\n" for r in rows))
    DATA.with_suffix(".json").write_text(json.dumps(summary(rows), indent=2) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--discover", action="store_true", help="run the full size-ordered search"
    )
    parser.add_argument(
        "--audit",
        action="store_true",
        help="also recompute lower bounds and exclusions",
    )
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    if args.discover:
        rows = []
        for i, b in enumerate(frontier()):
            if i % 100 == 0:
                print(i, len(b), flush=True)
            status, p = classify(blc.parse(b))
            row = {"bits": b, "status": status}
            if p:
                row["proof"] = p
            rows.append(row)
        save(rows)
    rows = [json.loads(line) for line in DATA.read_text().splitlines()]
    verify(rows, args.audit)
    result = json.dumps(summary(rows), indent=2) + "\n"
    assert result == DATA.with_suffix(".json").read_text()
    print(result)
    if not args.audit:
        print("Positive certificates checked. Use --audit for negative results.")


if __name__ == "__main__":
    main()
