"""Reproduce the 383-case study in notes 83 and 84."""

import argparse
import csv
import json
from collections import Counter

import blc
import chain_fragment
import chain_saturate
import probe_order
from three_probes import DATA, ROOT

OUT = ROOT / "saturation.csv"


def inputs():
    rows = [json.loads(line) for line in DATA.read_text().splitlines()]
    return [r["bits"] for r in rows if r["status"] == "open"]


def discover():
    rows = []
    for b in inputs():
        t = blc.parse(b)
        method = chain_saturate.classify(t)
        if method == "open" and probe_order.synthesize(t, 7) is not None:
            raise AssertionError("unexpected positive certificate")
        rows.append((b, method))
    with OUT.open("w") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["bits", "stage"])
        writer.writerows(rows)


def replay(audit=False):
    with OUT.open() as stream:
        rows = list(csv.DictReader(stream))
    if [r["bits"] for r in rows] != inputs():
        raise AssertionError("wrong frontier or order")
    stages = Counter()
    for r in rows:
        t = blc.parse(r["bits"])
        p = r["stage"]
        stages[p] += 1
        if p == "open":
            if chain_saturate.classify(t) != "open":
                raise AssertionError(r)
            if audit and probe_order.synthesize(t, 7) is not None:
                raise AssertionError(r)
        elif not chain_saturate.excludes(t, chain_saturate.PLANS[p], audit=audit):
            raise AssertionError(r)
    print("First successes", stages)


def fragment():
    with (ROOT / "ledger.csv").open() as stream:
        print(
            "Ledger within cutoff",
            sum(
                chain_fragment.bound(blc.parse(row["bits"])) is not None
                for row in csv.DictReader(stream)
            ),
        )
    counts = Counter()
    for line in DATA.read_text().splitlines():
        r = json.loads(line)
        t = blc.parse(r["bits"])
        if chain_fragment.bound(t) is None:
            continue
        proof = chain_fragment.decide(t)
        if bool(proof) != (r["status"] in {"three", "four"}):
            raise AssertionError(r)
        counts[r["status"]] += 1
    print("Decisions on two-probe misses", counts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--discover",
        action="store_true",
        help="redo the ordered search and replace the CSV",
    )
    parser.add_argument(
        "--audit",
        action="store_true",
        help="also solve the sampled inequalities and check the seven-probe misses",
    )
    parser.add_argument(
        "--fragment",
        action="store_true",
        help="exercise the two cutoff theorems instead",
    )
    args = parser.parse_args()
    if args.fragment:
        fragment()
    else:
        if args.discover:
            discover()
        replay(args.audit)
