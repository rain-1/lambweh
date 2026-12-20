"""Enumerate the subsets of model labels at the recorded call depth and mode."""

import argparse
import csv
import json
from itertools import combinations
from multiprocessing import Pool

import blc
import flow
import model_flow
import nf_flow
import survey
import tactics
from model_bench import CODES, OUT


def experiment(job):
    mode, b, k, m, ids = job
    info = {}
    full = mode == "full"
    t = blc.parse("00" + b)[0] if full else blc.parse(b)
    if ids:
        p = model_flow.analyze(t, ids, k, 60000, m, full=full, diagnostic=info)
    elif full:
        p = nf_flow._saturate((t,), k, 60000, m, diagnostic=info)
    else:
        p = flow.analyze(t, k, 60000, m, diagnostic=info)
        if p:
            p["mode"] = m
    if p and survey.check(mode, b, p) != "diverge":
        raise ValueError(job)
    return (
        mode,
        b,
        k,
        m,
        "".join(map(str, ids)),
        CODES[info["status"]],
        (p["sites" if full else "states"] if p else ""),
    )


def run(j):
    source = json.loads((OUT / "proofs.json").read_text())
    keys = {(r["mode"], r["goal"], r["proof"]["k"], r["proof"]["mode"]) for r in source}
    jobs = [
        (*key, ids)
        for key in sorted(keys)
        for n in range(len(model_flow.ALL) + 1)
        for ids in combinations(model_flow.ALL, n)
    ]
    with Pool(j) as pool, (OUT / "subsets.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["mode", "goal", "depth", "forward", "models", "status", "sites"])
        w.writerows(pool.imap(experiment, jobs, chunksize=4))


def minimal():
    """Find every inclusion-minimal winning set and replay each small proof."""
    groups = {}
    with (OUT / "subsets.csv").open() as f:
        for r in csv.DictReader(f):
            key = r["mode"], r["goal"], int(r["depth"]), int(r["forward"])
            statuses = groups.setdefault(key, {})
            ids = tuple(map(int, r["models"]))
            if (
                ids in statuses
                or ids != tuple(sorted(set(ids)))
                or not set(ids) <= set(model_flow.ALL)
            ):
                raise ValueError(r)
            statuses[ids] = r["status"]
    for key, statuses in groups.items():
        if len(statuses) != 2 ** len(model_flow.ALL):
            raise ValueError("incomplete subset search")
        # A recorded miss with a possible result rules out every smaller subset.
        # A work limit alone cannot establish minimality.
        for ids, result in statuses.items():
            if result != "1":
                continue
            if any(
                set(smaller) < set(ids) and v == "1" for smaller, v in statuses.items()
            ):
                continue
            if any(
                set(smaller) < set(ids) and v != "R" for smaller, v in statuses.items()
            ):
                raise ValueError("inconclusive proper subset")
            mode, b, k, m = key
            t = blc.parse("00" + b)[0] if mode == "full" else blc.parse(b)
            if ids:
                p = model_flow.analyze(t, ids, k, 60000, m, full=mode == "full")
            else:
                p = tactics.analyze(mode, t, k, 60000, m)
            if survey.check(mode, b, p) != "diverge":
                raise ValueError((key, ids))
            yield {"mode": mode, "goal": b, "proof": p}


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("-j", type=int, default=3)
    p.add_argument(
        "--check", action="store_true", help="verify the stored minimal portfolios"
    )
    args = p.parse_args()
    if not args.check:
        run(args.j)
    path = OUT / "minimal.json"
    records = list(minimal())
    if args.check:
        if records != json.loads(path.read_text()):
            raise ValueError("changed minima")
    else:
        path.write_text(json.dumps(records, indent=2) + "\n")
