"""Replay the depth-5 follow-up and finalize the residual census."""

import json
import sys
from collections import Counter

import alias_flow
import flow
import patterns
from blc import parse
from closures import count_steps
from memo import evaluate
from retry import krivine


def finalize(row):
    for name, module in [("patterns", patterns), ("flow", flow), ("alias", alias_flow)]:
        for s, p in row[name].items():
            if json.loads(json.dumps(module.check(s))) != p:
                raise ValueError(s)
    for s in row["unknown"][:]:
        t = parse(s)
        answer = evaluate(t)
        if answer:
            n, size = answer
            if krivine(t, n, 100000000) != n or count_steps(t)[0] != n:
                raise ValueError(s)
            row.setdefault("cached", {})[s] = {"steps": n, "applications": size}
            row["unknown"].remove(s)
    return row


def report(rows):
    totals = Counter()
    for r in rows:
        h = (
            r["counts"].get("halt", 0)
            + len(r.get("late_halts", {}))
            + len(r.get("cached", {}))
            + sum(
                p["rule"] in ("dag", "church")
                for p in r.get("certificates", {}).values()
            )
        )
        u = len(r["unknown"])
        d = r["total"] - h - u
        print(r["n"], r["total"], h, d, u)
        if r["mode"] == "bits":
            totals.update(total=r["total"], halt=h, diverge=d, unknown=u)
    print(totals)


if __name__ == "__main__":
    with open(sys.argv[1]) as source:
        row = finalize(json.load(source))
    print(json.dumps(row))
