"""Replay full-NF certificates after the two C++ passes. See notes 11–14."""

import argparse
import csv
import gzip
import hashlib
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

import bb42
import induction
import neutral
import nf_families
import nf_flow
import nf_powers
import nf_reduce
import nf_stacks
import nf_table
import normal_size
import resolve
import weight
from blc import encode, parse
from digits import Window

DIR = Path(__file__).parent / "results"
SHA = "775d68c0a063d8570b4233334009adb959dec9ec3bbf67c6c7710f04b0ae9470"


def proofs():
    with gzip.open(DIR / "frontier42.json.gz") as f:
        return json.load(f)


def check(v, p):
    """Check a canonical open goal. Return True exactly for normalizing cases."""
    if not p:
        raise ValueError(v)
    wrapped = parse("00" + v)
    t = wrapped[0]
    r = p["rule"]
    yes = False
    if r == "bound":
        m = neutral.calculate(wrapped, p.get("budget", 4000), Window)[0]
        valid = m.exp + len(str(m.hi)) == p["digits"] and p["digits"] < 10**100
        yes = True
    elif r == "tree":
        valid = normal_size.trees(wrapped).bits == p["bits"] < 10**100
        yes = True
    elif r == "powers":
        valid = nf_powers.powers(parse(v)) == p and p["height"] <= 16
        yes = True
    elif r == "rank":
        valid = (
            p["name"] in ("champion", "runner", "third")
            and nf_powers.rank(v) == p["name"]
        )
        yes = True
    elif r == "nf_flow":
        u = nf_reduce.focus(t, p.get("cut", 0), p.get("simplify", 0))
        out = nf_flow.analyze((u,), p["k"], 60000, p["mode"])
        valid = out == {k: x for k, x in p.items() if k not in ("cut", "simplify")}
    elif r == "nf_table":
        u = nf_table.advance(t, p["cut"])
        valid = nf_table.validate((u,) if p["wrap"] else u, p)
    elif r == "family":
        valid = nf_families.proof(t) == p
        yes = p["lemma"] == "expanded_two"
    elif r == "stack":
        valid = nf_stacks.prove(v) == p
    elif r == "under_weight":
        u = nf_table.advance(parse(v), 1)
        valid = len(u) == 1 and weight.prove(encode(u[0])) is not None
    elif r in ("inner", "internal"):
        valid = induction.search(v) == p
    elif r in ("weight", "algebra", "self_layers", "words"):
        valid = resolve.valid(v, p)
    else:
        raise ValueError(r)
    if not valid:
        raise ValueError((v, r))
    return yes


def inventory(path):
    codes = sorted(path.read_bytes().splitlines(keepends=True))
    if len(set(codes)) != 32116 or hashlib.sha256(b"".join(codes)).hexdigest() != SHA:
        raise ValueError("second pass residual")
    inputs = defaultdict(list)
    for line in codes:
        b = f"{int(line, 16):042b}"
        inputs[nf_reduce.goal(b)].append(b)
    return inputs


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--filter", type=Path, help="hexadecimal survivors of filter.cc")
    cli.add_argument(
        "--pilot", action="store_true", help="only replay the remaining 41 from note 10"
    )
    cli.add_argument("--csv", type=Path, help="export the replayed goal ledger")
    a = cli.parse_args()
    sys.setrecursionlimit(8000)
    data = proofs()
    cases = json.loads(bb42.DATA.read_text())["cases"]
    pilot = {row["bits"]: row["id"] for row in cases if row["proof"] is None}
    if a.pilot:
        data = {b: data[b] for b in pilot}
    inputs = inventory(a.filter) if a.filter else None
    if inputs is not None and set(inputs) != set(data):
        raise ValueError("coverage")
    rows = []
    dist = Counter()
    for b, p in data.items():
        yes = check(b, p)
        r = p["rule"]
        if b in pilot and yes:
            raise ValueError("unexpected normal form")
        mult = 0 if inputs is None else len(inputs[b])
        if r == "rank" and inputs is not None and inputs[b] != ["00" + b]:
            raise ValueError("wrapper")
        dist[yes] += mult
        rows.append(
            [
                b,
                pilot.get(b, ""),
                mult or "",
                "normal" if yes else "diverges",
                r,
                p.get("lemma", p.get("name", "")),
                len(p.get("app", [])) or "",
                sum(map(len, p.get("labels", []))) * len(p.get("app", [])) or "",
                p.get("sites", ""),
                p.get("facts", ""),
                p.get("digits", ""),
            ]
        )
    if a.csv:
        with a.csv.open("w", newline="") as out:
            w = csv.writer(out, lineterminator="\n")
            w.writerow(
                [
                    "goal",
                    "pilot_holdout",
                    "inputs",
                    "result",
                    "rule",
                    "lemma",
                    "labels",
                    "body_checks",
                    "sites",
                    "facts",
                    "digit_bound",
                ]
            )
            w.writerows(rows)
    print(len(data), "goals", Counter(x[3] for x in rows))
    print("pilot remainder", Counter(x[4] for x in rows if x[1]))
    if inputs is not None:
        print("second pass survivors", dist)
        print(
            "census normal",
            452574468 - 1721116 + 2766 + dist[True],
            "diverge",
            1721116 - 2766 - dist[True],
        )


if __name__ == "__main__":
    main()
