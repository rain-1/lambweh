"""Continue each interrupted rank ladder with shared inference (note 154)."""

import argparse
import gzip
import json
import sys
from multiprocessing import Pool
from pathlib import Path

from blc import parse
from compressed_check import check
from compressed_rank import Budget, Impossible, Machine, free
from intersection_check import require
from rank_bench import OUT as RANKS
from rank_bench import read, write

OUT = Path("results/compressed")
STATES = 18000
VOLUME = 600000
MAX = 18
EXTENDED = 24


def init():
    sys.setrecursionlimit(50000)


def sample():
    return [
        r
        for r in read(RANKS / "matrix.csv")
        if r["panel"] in {"44", "45", "46", "47", "48", "49", "50"}
        and r["result"] == "unknown"
    ]


def trial(r, *, weak=False, extend=False):
    bits = r["input"]
    start = MAX + 1 if extend else 2 if weak else int(r["test_rank"])
    policy = {
        "limit": 10000 if weak else STATES,
        "volume": 300000 if weak else VOLUME,
        "weak": weak,
    }
    job = parse(bits)
    counts = []
    for k in range(start, (EXTENDED if extend else MAX) + 1):
        a = Machine(k, **policy)
        try:
            a.visit(a.closure(job, ()), k)
            status = "yes"
        except Impossible:
            status = "no"
        except (Budget, RecursionError):
            status = "unknown"
        counts.append(a.calls)
        if status != "no":
            break
    row = {
        "input": bits,
        "first": start,
        "last": k,
        "result": status,
        "states": a.calls,
        "reuse": a.hits,
        "volume": a.volume,
        "visits": str(a.visits) if status == "yes" else "",
        "work": "/".join(map(str, counts)),
    }
    if status != "yes":
        return row, None
    witness = Machine(k, **policy, tape=[])
    witness.visit(witness.closure(job, ()), k)
    require(check(bits, k, witness.tape, weak=weak) == (a.calls, a.visits))
    return row, witness.tape


def weak_trial(r):
    return trial(r, weak=True)


def extra_trial(r):
    return trial(r, extend=True)


def weak_extra_trial(r):
    return trial(r, extend=True, weak=True)


def weak_extra_sample(out):
    return [r for r in read(out / "weak-matrix.csv") if r["result"] == "no"]


def extra_sample(out):
    complete = [r for r in read(out / "matrix.csv") if r["result"] == "no"]
    prior = [
        r
        for r in read(RANKS / "matrix.csv")
        if r["panel"] in {"45", "46", "47", "48", "49", "50"} and r["result"] == "no"
    ]
    return complete + prior


def erases(t):
    if type(t) is int:
        return False
    return (len(t) == 1 and 0 not in free(t[0])) or any(map(erases, t))


def weak_sample(out):
    return [
        r
        for r in read(out / "matrix.csv")
        if r["result"] != "yes" and erases(parse(r["input"]))
    ]


def bench(out, jobs, weak=False, extend=False):
    init()
    out.mkdir(parents=True, exist_ok=True)
    records = []
    archive = {}
    batch = weak_sample(out) if weak else sample()
    search = weak_trial if weak else trial
    prefix = "weak-" if weak else ""
    if weak and extend:
        batch, search, prefix = weak_extra_sample(out), weak_extra_trial, "weak-extra-"
    elif extend:
        batch, search, prefix = extra_sample(out), extra_trial, "extra-"
    with Pool(jobs, initializer=init) as p:
        for i, (r, witness) in enumerate(p.imap(search, batch, chunksize=3), 1):
            records.append(r)
            if witness is not None:
                archive[r["input"]] = witness
                print(
                    "yes",
                    r["input"],
                    r["last"],
                    r["states"],
                    len(r["visits"]),
                    flush=True,
                )
            if i % 500 == 0 or i == len(batch):
                print("progress", i, len(archive), flush=True)
                write(out / (prefix + "matrix.csv"), records)
    (out / (prefix + "proofs.json.gz")).write_bytes(
        gzip.compress(json.dumps(archive, separators=(",", ":")).encode(), mtime=0)
    )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument("--out", type=Path, default=OUT)
    cli.add_argument(
        "--weak", action="store_true", help="follow up on erasing programs"
    )
    cli.add_argument(
        "--extend",
        action="store_true",
        help="continue completed negative tests from 19 to 24",
    )
    options = cli.parse_args()
    bench(options.out, options.j, options.weak, options.extend)
