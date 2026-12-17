"""Replay the positive-iterate rule on the two archived full frontiers."""

import argparse
from collections import Counter
import csv
import hashlib
import io
from pathlib import Path

import blc
import iterate_classes
import survey

ROOT = Path(__file__).resolve().parent / "results"
DIGESTS = {
    45: "8e7276824457d60e2c5c9877e62a78857f66b7275166ce5dd5206c449aab0738",
    46: "9150aff1eae20b1cf76c02a808250fd7e6bc25f5d66c4cd9ce805d8f21c351ce",
}


def inventory(n):
    source = ROOT / f"open{n}.csv"
    if hashlib.sha256(source.read_bytes()).hexdigest() != DIGESTS[n]:
        raise ValueError(f"initial {n}-bit inventory changed")
    with source.open() as stream:
        rows = list(csv.DictReader(stream))
    seen = set()
    for r in rows:
        b = r["input"]
        if len(b) != n or b in seen or r["full"] != "unknown":
            raise ValueError(b)
        seen.add(b)
        if survey.goals(b, "full") != [r["full_goal"]]:
            raise ValueError("wrong target " + b)
    return rows


def csv_output(path, rows, write):
    buf = io.StringIO()
    writer = csv.DictWriter(buf, fieldnames=list(rows[0]), lineterminator="\n")
    writer.writeheader()
    writer.writerows(rows)
    value = buf.getvalue().encode()
    if write:
        path.write_bytes(value)
    elif path.read_bytes() != value:
        raise ValueError("fresh result differs from " + str(path))


def advance(n):
    successes, left = [], []
    for row in inventory(n):
        b = row["input"]
        p = iterate_classes.search(blc.parse(b))
        if not p:
            left.append(row)
            continue
        # Apply the same proof to the original term in both modes.
        for mode in ("full", "head"):
            if survey.check(mode, b, p) != "halt":
                raise ValueError(b)
        successes.append(dict(input=b, previous_head=row["head"], **p))
    return successes, left


def cross_check():
    tally = Counter()
    for goal, p in survey.load(ROOT / "full43.json.gz").items():
        q = iterate_classes.search(blc.parse("00" + goal)[0])
        old = survey.verdict(p)
        if q and (old != "halt" or survey.check("full", goal, q) != "halt"):
            raise ValueError("43-bit disagreement on " + goal)
        tally[old, bool(q)] += 1
    print("43-bit regression", dict(tally))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="save the derived CSV files")
    parser.add_argument("--cross-check", action="store_true", help="try all 43-bit final goals")
    args = parser.parse_args()
    proofs, goals = [], set()
    for n in DIGESTS:
        new, left = advance(n)
        proofs.extend(new)
        csv_output(ROOT / f"remaining{n}.csv", left, args.write)
        keys = {r["full_goal"] for r in left}
        goals.update(keys)
        print(n, "new normal forms", len(new), "including previously open WHNF",
              sum(p["previous_head"] == "unknown" for p in new),
              "remaining full", len(left), "distinct goals", len(keys))
        print("Policies", dict(Counter(p["policy"] for p in new)))
    csv_output(ROOT / "iterate-proofs.csv", proofs, args.write)
    print("Distinct remaining full goals at 45 and 46", len(goals))
    if args.cross_check:
        cross_check()


if __name__ == "__main__":
    main()
