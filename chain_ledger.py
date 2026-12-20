"""Combine earlier stages and solve the last five in size order. Notes 85–86."""

import argparse
import csv
import json
from collections import Counter

import blc
import chain_fragment
import chain_landmarks
import chain_saturate
from three_probes import DATA, ROOT, STAGES

SUMMARY = ROOT / "complete.json"


def stages():
    """Report the minimum probe count or the stage excluding all finite chains."""
    with (ROOT / "ledger.csv").open() as f:
        rows = list(csv.DictReader(f))
    out = {r["bits"]: 1 if r["one"] else 2 if r["at_most_two"] else None for r in rows}
    if len(out) != len(rows):
        raise ValueError("duplicate term")

    def pending():
        return sorted(
            (b for b, v in out.items() if v is None), key=lambda b: (len(b), b)
        )

    three = list(map(json.loads, DATA.read_text().splitlines()))
    if [r["bits"] for r in three] != pending():
        raise ValueError("inconsistent three-probe data")
    codes = {**dict.fromkeys(STAGES, "order"), "three": 3, "four": 4, "open": None}
    for r in three:
        out[r["bits"]] = codes[r["status"]]
    with (ROOT / "saturation.csv").open() as f:
        sat = list(csv.DictReader(f))
    if [r["bits"] for r in sat] != pending():
        raise ValueError("inconsistent saturation data")
    for r in sat:
        if r["stage"] != "open":
            if r["stage"] not in chain_saturate.PLANS:
                raise ValueError(r)
            out[r["bits"]] = "saturation"
    return out


def complete():
    out = stages()
    last = []
    for b in sorted(
        (b for b, v in out.items() if v is None), key=lambda b: (len(b), b)
    ):
        proof = chain_landmarks.refutation(blc.parse(b))
        if not proof:
            raise AssertionError(b)
        method, context = proof
        out[b] = method
        last.append({"bits": b, "method": method, "context": blc.encode(context)})
    counts = Counter(out.values())
    positive = sum(n for k, n in counts.items() if type(k) == int)
    return {
        "terms": len(out),
        "members": positive,
        "excluded": len(out) - positive,
        "minimum_probes": {str(k): counts[k] for k in range(1, 5)},
        "exclusions": {k: n for k, n in counts.items() if type(k) == str},
        "final": last,
    }


def operators():
    out = stages()
    old = new = 0
    counts = Counter()
    for b, status in out.items():
        t = blc.parse(b)
        if chain_fragment.bound(t) is not None:
            old += 1
        elif chain_fragment.probe_bound(t) is not None:
            new += 1
            if status in (1, 2):
                continue
            if status is None:
                raise AssertionError(b)
            proof = chain_fragment.decide(t)
            if bool(proof) != (type(status) == int):
                raise AssertionError(b)
            counts["members" if proof else "excluded"] += 1
    return {
        "original": old,
        "additional": new,
        "total": old + new,
        "additional_two_probe_misses": dict(counts),
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--save", action="store_true", help="replace the archived summary"
    )
    parser.add_argument(
        "--operators",
        action="store_true",
        help="also solve every newly covered two-probe miss",
    )
    args = parser.parse_args()
    result = complete()
    if args.save:
        SUMMARY.write_text(json.dumps(result, indent=2) + "\n")
    elif result != json.loads(SUMMARY.read_text()):
        raise AssertionError("ledger changed")
    print(json.dumps(result, indent=2), flush=True)
    if args.operators:
        print(operators())
