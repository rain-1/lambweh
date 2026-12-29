"""Rebuild the 46-bit full-normalization frontier. See note 196.

Requires a real Limb verifier. The Lean batch is independent of the four
mathematical rules. Keep full and weak-head questions separate.
"""
import argparse
from collections import Counter
import csv
import gzip
import io
from pathlib import Path
import subprocess
import tempfile

import blc
import box_clocks
import box_feedback
import box_stack
import prefix46
import selectors46
import survey

HERE = Path("results/reconcile46")
BROAD = Path("results/rankings/remaining46.csv")
LAYER = "0100011010000110011000000101011110100011000110"
PROOF = dict(rule="layers", steps=1, outer=1, discard=1, push=1, pop=1, remove=2, width=2)


def read(path):
    out = {}
    with path.open() as f:
        for r in csv.DictReader(f):
            b = r["input"]
            if len(b) != 46 or b in out or blc.encode(blc.parse(b)) != b:
                raise ValueError(b)
            out[b] = r
    return out


def certify(raw, inputs, verifier):
    proofs = {}
    for i, line in enumerate(raw.decode("ascii").splitlines(), 1):
        tok = line.split()
        if tok[0] == "T":
            continue
        if tok[0] in {"B", "BCTL", "BEndo", "BH", "BIP", "BP", "BU"}:
            n = 1
        elif tuple(tok[:2]) in {
            ("BC", "G"), ("BC", "P"), ("BIx", "I"), ("BIx", "R"),
            ("BLI", "R"), ("BLIP", "P"),
        }:
            n = 2
        else:
            raise ValueError(("unexpected certificate", i))
        b = tok[n]
        if b not in inputs or b in proofs:
            raise ValueError(("foreign or duplicate certificate", b))
        proofs[b] = (" ".join(tok[:n]), i)
    normal = sum(tag == "BEndo" for tag, _ in proofs.values())
    if not 0 < normal < len(proofs):
        raise ValueError("expected a mixed batch")
    with tempfile.TemporaryDirectory() as d:
        path = Path(d) / "checked.certs"
        path.write_bytes(raw)
        out = subprocess.run(
            [verifier, "blc", path, str(len(proofs))],
            text=True, capture_output=True, check=True,
        ).stdout.strip()
    expected = (f"Lean 4.37.0 verified: {len(proofs)} BLC certificates "
                f"({normal} normal, {len(proofs)-normal} divergent)")
    if out != expected:
        raise ValueError(out)
    print(out)
    return proofs


def render(name, rows, write):
    f = io.StringIO()
    out = csv.DictWriter(f, fieldnames=rows[0].keys(), lineterminator="\n")
    out.writeheader()
    out.writerows(rows)
    path = HERE / name
    raw = f.getvalue().encode()
    if write:
        path.write_bytes(raw)
    elif path.read_bytes() != raw:
        raise ValueError(f"{path} differs")
    print(path, len(rows))


def rules(b):
    t = blc.parse(b)
    if selectors46.discover(b):
        yield "selectors"
    if box_feedback.discover(t):
        yield "boxes"
    if box_clocks.discover(t):
        yield "clocks"
    if prefix46.discover(b):
        yield "prefix"


def merge(*values):
    known = set(values) - {"unknown"}
    if len(known) > 1:
        raise ValueError(("conflicting verdicts", values))
    return known.pop() if known else "unknown"


def main(verifier, write):
    broad = read(BROAD)
    old = read(HERE / "specialist46.csv")
    ids = {b: i for i, b in enumerate(old, 1)}
    if (len(broad), len(ids)) != (117, 33) or not ids.keys() <= broad.keys():
        raise ValueError("input panels")
    certs = certify(gzip.decompress((HERE / "limb46.certs.gz").read_bytes()),
                    broad, verifier)
    if survey.check("head", LAYER, PROOF) != "diverge" or LAYER not in broad:
        raise ValueError("layers")
    ledger = []
    for i, (b, r) in enumerate(broad.items(), 1):
        if b in old and (old[b]["full"] != "unknown" or r["full"] != "unknown"):
            raise ValueError(("panel mismatch", b))
        tag, line = certs.get(b, ("", ""))
        notes = list(rules(b))
        stack = box_stack.discover(blc.parse(b))
        if stack is not None:
            notes.append(f"stack-{stack}")
        head = merge(r["head"], old.get(b, r)["head"],
                     "diverge" if b == LAYER or stack is not None else "unknown")
        full = merge(r["full"],
                     "diverge" if notes or head == "diverge" else "unknown",
                     ("halt" if tag == "BEndo" else "diverge") if tag else "unknown")
        if full == "halt":
            head = merge(head, "halt")
        ledger.append(dict(row=i, input=b, specialist=ids.get(b, ""),
                           old_head=r["head"], old_full=r["full"],
                           head=head, full=full, lean_tag=tag, line=line,
                           python=" ".join(notes + (["layers"] if b == LAYER else []))))
    print("new full verdicts", Counter(r["full"] for r in ledger if r["old_full"] == "unknown"))
    print("specialist", Counter(r["full"] for r in ledger if r["specialist"]))
    print("outside batch", Counter(r["python"] for r in ledger if not r["lean_tag"]))
    render("ledger.csv", ledger, write)
    for mode in ("full", "head"):
        opened = [r for r in ledger if r[mode] == "unknown"]
        if mode == "full" and any(not r["specialist"] for r in opened):
            raise ValueError("unaccounted holdout")
        render(mode + "46.csv", opened, write)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("verifier")
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    main(args.verifier, args.write)
