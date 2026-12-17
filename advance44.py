"""Extend the checked joint frontier of note 40 without replacing earlier evidence."""

import argparse
import csv
import io
import json

import algebra
import blc
import box_cycle
import turn_period
import deep_pump
import exponent_stack
import erase_cycle
import forcing_chain
import passing
import restart
import rigid_branch
import survey
import three_layers
import unary_pump
from compare43 import ROOT

MODES = ("head", "full")
PACKET = ROOT / "advance44.json"
OPEN = ROOT / "open44.csv"
# Counts before the additional proofs, independently reproduced by replay44.sh.
BASE = {"head": (1571466838, 1864906), "full": (1567074166, 6257573)}


def totals(proofs, counts):
    for mode, (yes, no) in BASE.items():
        for entries in proofs.values():
            if mode in entries:
                answer = survey.verdict(entries[mode]["proof"])
                yes += answer == "halt"
                no += answer == "diverge"
        if yes + no + counts[mode] != blc.count("bits", 44):
            raise ValueError("census count")
        print(mode, dict(halt=yes, diverge=no, unknown=counts[mode]))


def inventory():
    with (ROOT / "frontier44.csv").open() as stream:
        rows = list(csv.DictReader(stream))
    if (
        len(rows) != 14
        or len({r["input"] for r in rows}) != 14
        or [sum(r[m] == "unknown" for r in rows) for m in MODES] != [8, 13]
    ):
        raise ValueError("expected the note 40 inventory")
    return rows


def discover(rows):
    proofs = {}
    for row in rows:
        b = row["input"]
        for mode in MODES:
            if row[mode] != "unknown":
                continue
            for goal in survey.goals(b, mode):
                t = blc.parse("00" + goal)[0] if mode == "full" else blc.parse(goal)
                proof = three_layers.search(t) or passing.search(t) or forcing_chain.search(t)
                if not proof:
                    proof = exponent_stack.search(t) or unary_pump.search(t) or erase_cycle.search(t)
                if not proof and mode == "full":
                    proof = restart.search(t) or rigid_branch.search(t) or box_cycle.search(t)
                    proof = proof or turn_period.search(t)
                if not proof and not algebra.free(t):
                    proof = deep_pump.extended(goal)
                if proof:
                    proofs.setdefault(b, {})[mode] = dict(goal=goal, proof=proof)
                    break
    return proofs


def replay(rows, proofs):
    """A negative goal suffices. Require a unique goal for a positive answer."""
    text = io.StringIO()
    writer = csv.DictWriter(text, fieldnames=list(rows[0]), lineterminator="\n")
    writer.writeheader()
    remaining = set(proofs)
    counts = dict.fromkeys(MODES, 0)
    for original in rows:
        row = original.copy()
        b = row["input"]
        if b in proofs:
            remaining.remove(b)
            if not proofs[b]:
                raise ValueError("empty proof")
            for mode, entry in proofs[b].items():
                goal = entry["goal"]
                if (
                    mode not in MODES
                    or row[mode] != "unknown"
                    or goal not in survey.goals(b, mode)
                ):
                    raise ValueError("invalid additional proof")
                verdict = survey.check(mode, goal, entry["proof"])
                if entry["proof"]["rule"] == "deep_pump":
                    deep_pump.isolated(goal, entry["proof"])
                if verdict == "halt" and survey.goals(b, mode) != [goal]:
                    raise ValueError("unproved sibling goals")
                if verdict not in ("halt", "diverge"):
                    raise ValueError("missing verdict")
                row[mode] = verdict
        if row["head"] == "diverge" and row["full"] != "diverge":
            raise ValueError("missing full divergence")
        for mode in MODES:
            counts[mode] += row[mode] == "unknown"
        if any(row[m] == "unknown" for m in MODES):
            writer.writerow(row)
    if remaining:
        raise ValueError("input outside frontier")
    return text.getvalue(), counts


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--discover", action="store_true", help="also repeat the search")
    cli.add_argument("--write", action="store_true", help="regenerate both files")
    args = cli.parse_args()
    rows = inventory()
    if args.write:
        proofs = discover(rows)
    else:
        proofs = json.loads(PACKET.read_text())
        if args.discover and proofs != discover(rows):
            raise ValueError("search disagrees with packet")
    text, counts = replay(rows, proofs)
    if args.write:
        PACKET.write_text(json.dumps(proofs, indent=2, sort_keys=True) + "\n")
        OPEN.write_text(text)
    elif OPEN.read_text() != text:
        raise ValueError("remaining frontier mismatch")
    print("additional inputs", len(proofs), "open", counts, "union", text.count("\n") - 1)
    totals(proofs, counts)


if __name__ == "__main__":
    main()
