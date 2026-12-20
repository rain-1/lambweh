"""Recheck all successful tables, audit the minima and publish the frontier."""

import argparse
import csv
import io
import json
from collections import Counter
from itertools import product

import learn_flow
import survey
from learn_bench import OUT, PASSES, ROOT, inputs, jobs, keys, rows, term, winners


def lower_bound(key, n):
    """Independently run every smaller table, with no pruning or mask code."""
    if n not in (2, 3):
        raise ValueError("outside the exhaustive audit")
    t = term(*key)
    for k, m in product(range(2), repeat=2):
        tables = [([[0]], [0])]
        if n == 3:
            tables.extend(learn_flow.binary())
        for table in tables:
            _, status, _ = learn_flow.run(t, key[0] == "full", table, k, m, 60000)
            if status != "possible":
                raise ValueError((key, table, k, m, status))


def artifact(name, data, write):
    path = OUT / name
    if write:
        path.write_text(data)
    elif data != path.read_text():
        raise ValueError(name)


def publish(write=False, exhaustive=False):
    for name in PASSES:
        records = list(rows(name))
        expected = keys()
        if name == "deep":
            expected = jobs(name)
        elif name == "exact":
            expected = [key for key, ps in jobs(name)]
        if [(r["mode"], r["goal"]) for r in records] != expected:
            raise ValueError(name)
        for key, r in zip(expected, records, strict=True):
            if (p := r.get("proof")) and survey.check(*key, p) != "diverge":
                raise ValueError(key)
        print(name, len(records), sum(bool(r.get("proof")) for r in records))
    for f, c in zip(rows("first"), rows("control"), strict=True):
        if (
            bool(f["proof"]) != c["proved"]
            or sum(sum(s[:2]) for s in f["stats"])
            != c["possible"] + c["budget"] + c["proved"]
        ):
            raise ValueError(c)
    wins = winners(("first", "refine", "deep", "sweep", "exact"))
    best = {
        key: min(ps, key=lambda p: (len(p["lam"]), p.get("sites", p.get("states"))))
        for key, ps in wins.items()
    }
    if exhaustive:
        for key, p in best.items():
            lower_bound(key, len(p["lam"]))
    print("Colours", Counter((k[0], len(p["lam"])) for k, p in best.items()))
    proof_rows = []
    for s, m, g in inputs():
        if p := best.get((m, g)):
            if survey.goals(s, m) != [g] or survey.check(m, g, p) != "diverge":
                raise ValueError((s, m))
            proof_rows.append({"input": s, "mode": m, "goal": g, "proof": p})
    print("Sources", Counter((len(r["input"]), r["mode"]) for r in proof_rows))
    artifact("proofs.json", json.dumps(proof_rows, indent=2) + "\n", write)
    solved = {(r["input"], r["mode"]) for r in proof_rows}
    for n in (45, 46):
        with (ROOT / "model_flow" / f"remaining{n}.csv").open() as f:
            old = list(csv.DictReader(f))
        buf = io.StringIO()
        out = csv.DictWriter(buf, fieldnames=old[0], lineterminator="\n")
        out.writeheader()
        for row in old:
            s = row["input"]
            if (s, "full") in solved:
                if row["head"] == "unknown" and (s, "head") not in solved:
                    raise ValueError("retain a separate open head question")
                continue
            if (s, "head") in solved:
                raise ValueError("missing full verdict")
            out.writerow(row)
        artifact(f"remaining{n}.csv", buf.getvalue(), write)
    return proof_rows


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    publish(args.write, True)
