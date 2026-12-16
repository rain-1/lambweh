"""Compare proof witnesses on the last 41 pilot rows, preserving the snapshot."""

import csv
import json
import sys

import bb42
import frontier42
import nf_flow
from blc import parse, run


def compare(out):
    w = csv.writer(out, lineterminator="\n")
    w.writerow(
        [
            "id",
            "blc",
            "whnf_first_128",
            "full_beta",
            "rule",
            "lemma",
            "labels",
            "body_checks",
            "flow_cut",
            "depth",
            "mode",
            "sites",
            "facts",
        ]
    )
    data = frontier42.proofs()
    for row in json.loads(bb42.DATA.read_text())["cases"]:
        if row["proof"]:
            continue
        b = row["bits"]
        p = data[b]
        if frontier42.check(b, p):
            raise ValueError(b)
        h = run(parse(b))
        n = len(p.get("app", []))
        # Try an alternative flow derivation for each table, same sweep for all.
        f = p if p["rule"] == "nf_flow" else None
        if n:
            for k in range(4):
                for mode in (0, 1, 2, 3):
                    f = nf_flow.analyze(parse("00" + b), k, 15000, mode)
                    if f:
                        break
                if f:
                    break
        w.writerow(
            [
                row["id"],
                "blc:" + b,
                h.steps if h.status == "halt" else h.status,
                "diverges",
                p["rule"],
                p.get("lemma", ""),
                n or "",
                (n * sum(map(len, p["labels"]))) if n else "",
                f.get("cut", 0) if f else "",
                *[(f or {}).get(s, "") for s in ["k", "mode", "sites", "facts"]],
            ]
        )


if __name__ == "__main__":
    compare(sys.stdout)
