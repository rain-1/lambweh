"""Extend the 43-bit full census with a small, separately checked set of Limb proofs."""

import argparse
import csv
import json
import subprocess
from collections import Counter
from pathlib import Path

import beta_types
import survey
from blc import parse
from compare43 import ROOT, bits, cert_id, encode

LIMB_REV = "d684526ef4251484065b0332c2cf70b672a81344"


def open_inputs():
    data = survey.load(ROOT / "full43.json.gz")
    with (ROOT / "full43-open.csv").open() as f:
        rows = list(csv.DictReader(f))
    if sorted(r["goal"] for r in rows) != sorted(b for b, p in data.items() if not p):
        raise ValueError("open goals do not match the archived census")
    todo = set()
    for row in rows:
        b = row["input"]
        if survey.goals(b, "full") != [row["goal"]] or bits(b) in todo:
            raise ValueError(f"unexpected input or duplicate {b}")
        todo.add(bits(b))
    if len(todo) != 24:
        raise ValueError("expected the 24 open inputs of the note 31 snapshot")
    return todo


def inventory(path, todo):
    kinds = {}
    for line in path.read_text().splitlines():
        fields = line.split()
        if fields and fields[0] == "T":
            continue
        if not fields or fields[0] == "BN":
            raise ValueError("expected only divergence proofs")
        i = cert_id(fields)
        if i not in todo or i in kinds:
            raise ValueError(f"unexpected or duplicate certificate for {encode(i)}")
        kinds[i] = fields[0]
    return kinds


def discover(limb, todo, out):
    """Search from raw BLC, keeping each instance's tables in its own file."""
    out.mkdir()
    for i in sorted(todo):
        b = encode(i)
        p = subprocess.run(
            [limb, "prove", "--blc", b, "--deep", "--json"],
            check=True,
            capture_output=True,
            text=True,
        )
        row = json.loads(p.stdout)
        if row["blc"] != b:
            raise ValueError("wrong original input")
        print(b, row["status"], row.get("cert_kind", ""), flush=True)
        if row["status"] == "divergent":
            (out / (b + ".cert")).write_text(row["cert"].rstrip() + "\n")


def verify(checker, paths, todo):
    kinds = {}
    for path in paths:
        new = inventory(path, todo - kinds.keys())
        if not new:
            raise ValueError("empty certificate collection")
        subprocess.run([checker, "blc", path, str(len(new))], check=True)
        kinds.update(new)
    return kinds


def local_packet(rows):
    proofs = survey.load(ROOT / "full43.json.gz")
    package = []
    for row in rows:
        if row["action"] != "share_lambweh":
            continue
        b = row["blc"]
        (goal,) = survey.goals(b, "full")
        package.append(
            {
                "blc": b,
                "goal": goal,
                "result": row["lambweh_full"],
                "proof": proofs[goal],
            }
        )
    return package


def replay_packet(packet, rows):
    wanted = {
        r["blc"]: (r["lambweh_full"], r["lambweh_rule"])
        for r in rows
        if r["action"] == "share_lambweh"
    }
    counts = Counter()
    for item in packet:
        b = item["blc"]
        if b not in wanted or survey.goals(b, "full") != [item["goal"]]:
            raise ValueError("wrong input or goal")
        outcome, rule = wanted.pop(b)
        checked = survey.check("full", item["goal"], item["proof"])
        if (
            {"halt": "normal", "diverge": "divergent"}.get(checked) != outcome
            or item["result"] != outcome
            or item["proof"]["rule"] != rule
        ):
            raise ValueError("wrong result or rule")
        if rule == "iteration":
            p = beta_types.search(parse(b))
            if not p or survey.check("full", b, p) != "halt":
                raise ValueError("missing beta-only proof")
        counts[outcome] += 1
    if wanted or counts != Counter(normal=4, divergent=7):
        raise ValueError("incomplete set of Lambweh answers")
    return counts


def ledger(todo):
    with (ROOT / "coordination43.csv").open() as f:
        rows = list(csv.DictReader(f))
    ids = {bits(r["blc"]) for r in rows}
    if len(ids) != len(rows) or len(rows) != 35:
        raise ValueError("duplicate or missing cases")
    from_local = {bits(r["blc"]) for r in rows if r["lambweh_full"] == "open"}
    if from_local != todo:
        raise ValueError("wrong set of Lambweh holdouts")
    for r in rows:
        a, b = r["lambweh_full"], r["limb_full"]
        if (a, b) not in {
            ("open", "open"),
            ("open", "divergent"),
            ("normal", "open"),
            ("divergent", "open"),
        }:
            raise ValueError("unexpected verdict pair")
        expected = (
            "open_both" if a == b else "share_lambweh" if b == "open" else "check_limb"
        )
        if r["action"] != expected:
            raise ValueError("wrong action")
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "limb",
        nargs="?",
        type=Path,
        help="Limb source checkout with built target/lean/limb_verify",
    )
    parser.add_argument(
        "--discover", type=Path, help="fresh search into a new directory"
    )
    a = parser.parse_args()
    todo = open_inputs()
    rows = ledger(todo)
    packet = json.loads((ROOT / "lambweh43-frontier.json").read_text())
    if local_packet(rows) != packet:
        raise ValueError("unexpected proof package")
    print("Lambweh proofs checked", dict(replay_packet(packet, rows)), flush=True)
    if not a.limb:
        if a.discover:
            parser.error("supply a Limb checkout for --discover")
        print(
            "Lambweh side only. Supply a built Limb checkout to check the other direction."
        )
        return
    root = a.limb.resolve()
    revision = subprocess.check_output(
        ["git", "-C", root, "rev-parse", "HEAD"], text=True
    ).strip()
    if revision != LIMB_REV:
        raise ValueError("expected Limb revision " + LIMB_REV)
    if a.discover:
        discover(root / "target/release/limb", todo, a.discover)
        paths = sorted(a.discover.glob("*.cert"))
    else:
        paths = [ROOT / "limb43-frontier.certs"]
    kinds = verify(root / "target/lean/limb_verify", paths, todo)
    if not a.discover and kinds != {
        bits(r["blc"]): r["limb_cert"] for r in rows if r["action"] == "check_limb"
    }:
        raise ValueError("Limb proofs do not match comparison ledger")
    remaining = sorted(encode(i) for i in todo - kinds.keys())
    print("Checked by tag", dict(Counter(kinds.values())))
    print("Full census after adding checked negatives to note 31")
    print(
        "normal", 837753659, "divergent", 3161036 + len(kinds), "open", len(remaining)
    )
    print(*remaining, sep="\n")
    if (
        not a.discover
        and remaining != (ROOT / "joint43-open.txt").read_text().splitlines()
    ):
        raise ValueError("unexpected remaining inputs")


if __name__ == "__main__":
    main()
