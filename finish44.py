"""Replay complementary Limb certificates and check the exact 44-bit frontier."""

import argparse
import csv
import io
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

import blc
import survey
from compare43 import C44, PREFIXED, ROOT, TAGS
from verify_joint43 import LIMB_REV


def inventory(mode):
    data = survey.load(ROOT / f"{mode}44.json.gz")
    with (ROOT / f"{mode}44-open.csv").open() as f:
        rows = list(csv.DictReader(f))
    if sorted(r["goal"] for r in rows) != sorted(
        b for b, p in data.items() if p is None
    ):
        raise ValueError("unmatched open goal")
    todo = {}
    for row in rows:
        b = row["input"]
        goals = survey.goals(b, mode)
        if (
            len(b) != 44
            or row["goal"] not in goals
            or survey.combine(goals, data) != "unknown"
        ):
            raise ValueError("wrong open input")
        todo.setdefault(b, set()).add(row["goal"])
    return todo


def identify(cert, b, goals):
    rows = [s.split() for s in cert.splitlines() if not s.startswith("T ")]
    if len(rows) != 1 or not rows[0]:
        raise ValueError("expected one certificate")
    (fields,) = rows
    tag = fields[0]
    if tag in TAGS - {"BN"}:
        target = fields[1]
    elif tag in PREFIXED:
        target = fields[2]
    else:
        raise ValueError("expected a divergence proof")
    if target != b and target not in goals:
        raise ValueError("wrong certificate target")
    blc.parse(target)  # In particular, a reduced goal must be closed in its own right.
    return tag, target


def shared(rows, write):
    path = ROOT / "lambweh44-frontier.json.gz"
    if write:
        data = survey.load(ROOT / "full44.json.gz")
        packet = []
        for row in rows:
            if row["action"] == "share_lambweh":
                b = row["blc"]
                (goal,) = survey.goals(b, "full")
                packet.append({"blc": b, "goal": goal, "proof": data[goal]})
        survey.save(path, packet)
    proofs = survey.load(path)
    expected = {r["blc"]: r for r in rows if r["action"] == "share_lambweh"}
    results = Counter()
    for entry in proofs:
        b, goal, p = entry["blc"], entry["goal"], entry["proof"]
        if b not in expected or len(b) != 44 or survey.goals(b, "full") != [goal]:
            raise ValueError("wrong packet input")
        row = expected.pop(b)
        verdict = survey.check("full", goal, p)
        if {"halt": "normal", "diverge": "divergent"}.get(verdict) != row[
            "lambweh_full"
        ] or p["rule"] != row["lambweh_rule"]:
            raise ValueError("wrong packet decision")
        results[verdict] += 1
    if expected or results != Counter(halt=4, diverge=12):
        raise ValueError("incomplete packet")
    print("shared Lambweh proofs", dict(results))


def check(limb, todo, certs, rows):
    rev = subprocess.check_output(
        ["git", "-C", limb, "rev-parse", "HEAD"], text=True
    ).strip()
    if rev != LIMB_REV:
        raise ValueError(f"expected Limb {LIMB_REV}")
    packet = ROOT / "limb44-frontier.certs"
    original = {r["blc"] for r in rows if r["action"] == "check_limb"}
    common = {r["blc"] for r in rows if r["action"] == "open_both"}
    if (
        len(original) != 45
        or len(common) != 15
        or original | common != set(todo)
        or len(rows) != len({r["blc"] for r in rows})
    ):
        raise ValueError("wrong comparison inventory")
    seen = set()
    for line in packet.read_text().splitlines():
        if line.startswith("T "):
            continue
        fields = line.split()
        b = fields[2] if fields[0] in PREFIXED else fields[1]
        if b not in original or b in seen:
            raise ValueError("unexpected or duplicate Limb proof")
        identify(line, b, set())
        seen.add(b)
    if seen != original:
        raise ValueError("incomplete Limb packet")
    subprocess.run(
        [limb / "target/lean/limb_verify", "blc", packet, str(len(seen))], check=True
    )
    if len(certs) != 2 or not certs.keys() <= common:
        raise ValueError("certificate outside the residual")
    counts = Counter()
    with tempfile.TemporaryDirectory() as tmp:
        for b, cert in sorted(certs.items()):
            tag, target = identify(cert, b, todo[b])
            if target == b:
                raise ValueError("expected reduced goal")
            path = Path(tmp) / (b + ".cert")
            path.write_text(cert)
            subprocess.run(
                [limb / "target/lean/limb_verify", "blc", path, "1"],
                check=True,
                stdout=subprocess.DEVNULL,
            )
            counts[tag, "input" if b == target else "goal"] += 1
    print("additional Limb proofs", dict(counts))
    return seen | certs.keys()


def frontier(head, full, covered):
    if not head.keys() <= full.keys():
        raise ValueError("unaccounted head input")
    left = full.keys() - covered
    text = io.StringIO()
    rows = csv.writer(text, lineterminator="\n")
    rows.writerow(["input", "head", "full", "full_goal"])
    for b in sorted(left | head.keys()):
        if b not in head and blc.run(blc.parse(b), 100).status != "halt":
            raise ValueError("missing direct head witness")
        rows.writerow(
            [
                b,
                "unknown" if b in head else "halt",
                "unknown" if b in left else "diverge",
                ",".join(sorted(full[b])),
            ]
        )
    return text.getvalue()


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "limb", type=Path, nargs="?", help="built Limb checkout, see note 40"
    )
    cli.add_argument(
        "--write", action="store_true", help="regenerate the frontier after replay"
    )
    args = cli.parse_args()
    with (ROOT / "coordination44.csv").open() as stream:
        rows = list(csv.DictReader(stream))
    shared(rows, args.write)
    if args.limb is None:
        return
    head, full = inventory("head"), inventory("full")
    certs = survey.load(ROOT / "limb44-reduced.json.gz")
    covered = check(args.limb.resolve(), full, certs, rows)
    text = frontier(head, full, covered)
    path = ROOT / "frontier44.csv"
    if args.write:
        path.write_text(text)
    elif path.read_text() != text:
        raise ValueError("frontier mismatch")
    if len(full) != C44.unresolved:
        raise ValueError("wrong standalone open count")
    print(
        "combined full",
        {
            "halt": C44.total - C44.divergent - len(full),
            "diverge": C44.divergent + len(covered),
            "unknown": len(full) - len(covered),
        },
    )
    print(
        "open head",
        len(head),
        "full",
        len(full) - len(covered),
        "union",
        len(text.splitlines()) - 1,
    )


if __name__ == "__main__":
    main()
