"""Reproduce the adaptive flow searches and unpruned control from note 92."""

import argparse
import csv
import json
from itertools import chain
from multiprocessing import Pool
from pathlib import Path

import blc
import learn_exact
import learn_flow

ROOT = Path(__file__).parent / "results"
OUT = ROOT / "learn_flow"


def inputs():
    for n in (44, 45, 46):
        path = (
            ROOT / "open44.csv"
            if n == 44
            else ROOT / "model_flow" / f"remaining{n}.csv"
        )
        with path.open() as f:
            for r in csv.DictReader(f):
                for mode in ("head", "full"):
                    if r[mode] == "unknown":
                        yield r["input"], mode, r[mode + "_goal"]


def keys():
    return list(dict.fromkeys((m, g) for s, m, g in inputs()))


def term(m, g):
    return blc.parse("00" + g)[0] if m == "full" else blc.parse(g)


def rows(name):
    with (OUT / (name + ".jsonl")).open() as f:
        yield from map(json.loads, f)


def winners(names):
    wins = {}
    for r in chain.from_iterable(map(rows, names)):
        if r["proof"]:
            wins.setdefault((r["mode"], r["goal"]), []).append(r["proof"])
    return wins


def run(key, solver, field):
    m, b = key
    t = term(*key)
    log = []
    p = solver(t, m == "full", **{field: log})
    if p and not learn_flow.validate(t, p):
        raise ValueError(b)
    return dict(mode=m, goal=b, **{field: log}, proof=p)


def first(key):
    return run(key, learn_flow.search, "stats")


def refine(key):
    return run(key, learn_flow.split_search, "attempts")


def deep(key):
    return run(key, learn_flow.extended, "stats")


def control(r):
    t = term(r["mode"], r["goal"])
    full = r["mode"] == "full"
    statuses = {s: 0 for s in ("possible", "budget", "proved")}
    for table, m in learn_flow.schedule(874, 90):
        p, status, _ = learn_flow.run(t, full, table, 0, m, 7000)
        statuses[status] += 1
        if p:
            break
    if p != r["proof"] or sum(statuses.values()) != sum(
        x + y for x, y, _ in r["stats"]
    ):
        raise ValueError(r["goal"])
    return dict(mode=r["mode"], goal=r["goal"], **statuses)


def sweep(key):
    return run(key, learn_exact.search, "attempts")


def exact(pair):
    key, ps = pair
    t = term(*key)
    full = key[0] == "full"
    attempts = []
    prior = {(p["k"], p["mode"]) for p in ps}
    known = min(ps, key=lambda p: len(p["lam"]))
    for n in (1, 2, 3):
        if len(known["lam"]) == n:
            return {
                "mode": key[0],
                "goal": key[1],
                "attempts": attempts,
                "proof": known,
            }
        for k, m in sorted(
            {(0, 0), (0, 1), (1, 0), (1, 1)},
            key=lambda pair: (pair not in prior, pair),
        ):
            rounds, capped, left, p = learn_exact.classify(
                t, full, k, m, n, 120 if n == 3 else None
            )
            attempts.append([n, k, m, rounds, capped, left])
            if p:
                return {
                    "mode": key[0],
                    "goal": key[1],
                    "attempts": attempts,
                    "proof": p,
                }
    return {"mode": key[0], "goal": key[1], "attempts": attempts, "proof": None}


PASSES = {
    "first": first,
    "control": control,
    "refine": refine,
    "deep": deep,
    "sweep": sweep,
    "exact": exact,
}


def jobs(name):
    if name == "control":
        return list(rows("first"))
    if name == "deep":
        solved = winners(("first", "refine"))
        return [key for key in keys() if key not in solved]
    if name == "exact":
        return list(winners(("first", "refine", "deep", "sweep")).items())
    return keys()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("panel", choices=[*PASSES, "all"])
    parser.add_argument("-j", type=int, default=3)
    args = parser.parse_args()
    OUT.mkdir(exist_ok=True)
    for name in PASSES if args.panel == "all" else [args.panel]:
        tmp = OUT / (name + ".tmp")
        with Pool(args.j, maxtasksperchild=8) as pool, tmp.open("w") as f:
            for r in pool.imap(PASSES[name], jobs(name)):
                if r.get("proof"):
                    print(
                        name, r["mode"], r["goal"], len(r["proof"]["lam"]), flush=True
                    )
                print(json.dumps(r, separators=(",", ":")), file=f)
        tmp.replace(OUT / (name + ".jsonl"))
