"""Try the new closure and simplification variants on open full questions."""

import argparse
from multiprocessing import Pool
from pathlib import Path

import halting_bench as bench
from rank_bench import read, write

SOURCE = Path("results/width")
METHODS = ("lazy", "eta_lazy", "eta_simple")
MORE = ("shared", "beta_erasing", "eta_split")


def inputs():
    return [
        r["input"]
        for n in range(45, 51)
        for r in read(SOURCE / f"remaining{n}.csv")
        if r["full"] == "unknown"
    ]


def init():
    bench.init()
    bench.CAP = 12000


def attempt(b):
    return bench.trial(b, METHODS)


def followup(b):
    return bench.trial(b, MORE)


def run(jobs, more=False):
    methods = MORE if more else METHODS
    hits = []
    attempts = []
    (bench.OUT).mkdir(parents=True, exist_ok=True)
    with Pool(jobs, initializer=init, maxtasksperchild=100) as pool:
        for i, r in enumerate(
            pool.imap(followup if more else attempt, inputs(), chunksize=8), 1
        ):
            attempts.append(r)
            won = [m for m in methods if r[m] > 0]
            if won:
                hits.append(r)
                print(i, r, flush=True)
            if not i % 500:
                print(i, len(hits), flush=True)
    write(bench.OUT / ("followup.csv" if more else "challenge.csv"), attempts)
    print("New proposals", len(hits))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument("--more", action="store_true")
    args = cli.parse_args()
    run(args.j, args.more)
