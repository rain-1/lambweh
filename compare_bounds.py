"""Independently compare head rules and full return bounds (note 123)."""

import csv
import json
from collections import Counter

import argument_bounds
import blc
import flow
from algebra import free
from return_bounds import ROOT, lift, prove
from test_argument_bounds import examples


def head():
    rows = Counter()
    for family, t in examples():
        r = blc.run(t, limit=32, nodes=500)
        win = bool(list(argument_bounds.find_bounds(lift(t)[1])))
        base = r.status in ("pump", "loop")
        control = flow.analyze(t, 1, 10000, 1) is not None
        if r.status == "halt" and (win or control):
            raise ValueError(t)
        rows[family, win, base, control, r.status == "halt"] += 1
    return [[*k, v] for k, v in sorted(rows.items())]


def historical():
    hits = {}
    with (ROOT / "reach/head.csv").open() as f:
        for r in csv.DictReader(f):
            t = blc.parse(r["bits"])
            if list(argument_bounds.find_bounds(lift(t)[1])):
                p = argument_bounds.prove(t)
                if p and p["mode"] == "head":
                    if r["truth"] != "diverge":
                        raise ValueError(r)
                    hits[r["bits"]] = p["rule"]
    return hits


def full():
    rows = []
    with (ROOT / "reach/deep_full.csv").open() as f:
        for r in csv.DictReader(f):
            bits = r["bits"]
            t = blc.parse("00" + bits)[0]
            if free(t):
                t = (t,)
            p = prove(t, cap=3000, depth=3)
            if p:
                if p["verdict"] != r["truth"]:
                    raise ValueError(r, p)
                rows.append(
                    [bits, p["rule"], any(x == "1" for x in list(r.values())[4:])]
                )
    return rows


if __name__ == "__main__":
    result = {
        "columns": [
            "family",
            "bounds",
            "direct_cycle",
            "forwarding_flow",
            "direct_halt",
            "rows",
        ],
        "grammar": head(),
        "historical": historical(),
        "full": full(),
    }
    print(json.dumps(result, indent=2))
