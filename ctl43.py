"""Replay CTL and the two stack inductions on the original 24 Lambweh holdouts."""

import argparse
import csv
import hashlib
from pathlib import Path

import ctl
import packing
import pair_stack
import survey
from blc import parse, run

ROOT = Path(__file__).resolve().parent / "results"
SHA = "1bfa5de1fd0752df9eae1efb3c07f37f03ff2c94924880ba0313f8a6732bdc1e"


def inventory():
    source = ROOT / "full43-open.csv"
    if hashlib.sha256(source.read_bytes()).hexdigest() != SHA:
        raise ValueError("wrong baseline")
    with source.open() as f:
        inputs = [r["input"] for r in csv.DictReader(f)]
    with (ROOT / "coordination43.csv").open() as f:
        limb = {
            r["blc"]: r["limb_full"]
            for r in csv.DictReader(f)
            if r["lambweh_full"] == "open"
        }
    joint = (ROOT / "joint43-open.txt").read_text().split()
    if (
        set(inputs) != set(limb)
        or set(limb.values()) != {"divergent", "open"}
        or [b for b in inputs if limb[b] == "open"] != joint
    ):
        raise ValueError("inconsistent comparison")
    return inputs, limb


def evaluate(inputs, limb, data):
    if set(inputs) != set(data):
        raise ValueError("wrong certificate inventory")
    rows = [
        "row,input,head_steps,limb_full,new_full,rule,stack,depth,forward,states,envs"
    ]
    remaining = []
    count = 0
    for i, b in enumerate(inputs, 1):
        head = run(parse(b))
        if head.status != "halt":
            raise ValueError("unexpected weak-head result")
        p = data[b]
        verdict = survey.check("full", b, p)
        rule = p["rule"] if p else ""
        if rule not in ("", "ctl", "packing", "pair_stack") or (
            p is not None and verdict != "diverge"
        ):
            raise ValueError("unexpected proof")
        fields = [""] * 5
        if p is None:
            remaining.append(b)
        elif rule == "ctl":
            count += 1
            fields = [
                p["stack"],
                p["depth"],
                int(p["forward"]),
                len(p["states"]),
                len(p["envs"]),
            ]
        rows.append(
            ",".join(map(str, [i, b, head.steps, limb[b], verdict, rule, *fields]))
        )
    joint = [b for b in remaining if limb[b] == "open"]
    print(
        f"{count} CTL proofs and {len(inputs) - len(remaining) - count} inductions checked, "
        f"{len(remaining)} Lambweh open, {len(joint)} jointly open"
    )
    return {
        "ctl43.csv": "\n".join(rows) + "\n",
        "ctl43-open.txt": "".join(b + "\n" for b in remaining),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--discover", type=Path, metavar="NEW_DIR")
    args = parser.parse_args()
    inputs, limb = inventory()
    out = args.discover
    name = "ctl43.json.gz"
    if out:
        out.mkdir()
        data = {}
        for b in inputs:
            t = parse(b)
            data[b] = ctl.discover(t, True) or packing.search(t) or pair_stack.search(t)
        survey.save(out / name, data)
    else:
        out = ROOT
    files = evaluate(inputs, limb, survey.load(out / name))
    for name, contents in files.items():
        path = out / name
        if args.discover:
            path.write_text(contents)
        elif path.read_text() != contents:
            raise ValueError(f"mismatch in {path}")


if __name__ == "__main__":
    main()
