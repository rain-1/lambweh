"""Re-run independent model and flow columns, including their products."""

import argparse
import csv
from collections import Counter
from multiprocessing import Pool
from pathlib import Path
from time import process_time_ns

import blc
import flow
import model_flow
import probe_order

ROOT = Path(__file__).parent / "results"
OUT = ROOT / "model_flow"
RUNS = {
    "plain": ((), 0, 0),
    "successor": ((6,), 0, 0),
    "two": ((2,), 0, 0),
    "six": (tuple(range(6)), 0, 0),
    "seven": (model_flow.ALL, 0, 0),
    "forward": ((6,), 1, 1),
    "product": (model_flow.ALL, 1, 1),
}
CODES = {"possible": "R", "budget": "?", "model_limit": "!", "proved": "1"}


def sample():
    rows = {}
    with (ROOT / "reach" / "head.csv").open() as f:
        for r in csv.DictReader(f):
            rows.setdefault(r["bits"], r)
    return list(rows.values())


def batch(rows):
    out = []
    cost = Counter()
    for r in rows:
        b = r["bits"]
        t = blc.parse(b)
        wins = {}
        for i, T in enumerate(model_flow.MODELS):
            wins[f"table{i}"] = str(int(probe_order.value(t, T) == 0))
            if i < 6 and wins[f"table{i}"] != r[f"table{i}"]:
                raise AssertionError(b)
        if wins["table6"] != "0":
            raise AssertionError(b)
        for name, (models, k, mode) in RUNS.items():
            info = {}
            start = process_time_ns()
            if models:
                p = model_flow.analyze(t, models, k, 2000, mode, diagnostic=info)
            else:
                p = flow.analyze(t, k, 2000, mode, diagnostic=info)
            cost[name] += process_time_ns() - start
            wins[name] = CODES[info["status"]]
            if bool(p) != (wins[name] == "1"):
                raise AssertionError(b)
            if wins[name] == "R" and (
                r["flow0"] == "1" or any(wins[f"table{i}"] == "1" for i in models)
            ):
                raise AssertionError((b, name))
        if (wins["plain"] == "1") != (r["flow0"] == "1") or (
            r["truth"] == "halt" and "1" in wins.values()
        ):
            raise AssertionError(b)
        out.append([b, *wins.values()])
    return out, cost


def run(j):
    rows = sample()
    OUT.mkdir(exist_ok=True)
    total = Counter()
    with Pool(j) as pool, (OUT / "matrix.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["bits", *(f"table{i}" for i in model_flow.ALL), *RUNS])
        for res, cost in pool.imap(
            batch, [rows[i : i + 50] for i in range(0, len(rows), 50)]
        ):
            w.writerows(res)
            total.update(cost)
    with (OUT / "cpu.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["method", "cpu_ns"])
        w.writerows(total.items())


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("-j", type=int, default=3)
    run(p.parse_args().j)
