"""Rank ladders on frozen archives and open questions after note 150."""

import argparse
import csv
import gzip
import json
import sys
from multiprocessing import Pool
from pathlib import Path

from intersection_check import check, require
from rank_types import ladder, rank

BEFORE = Path("results/intersections")
OUT = Path("results/ranks")
MYSTERY = "01000110100001100110000111000000111100111010"


def read(path):
    with open(path) as f:
        return list(csv.DictReader(f))


def write(path, rows):
    with open(path, "w") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]), lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def prior():
    ps = json.loads(gzip.decompress((BEFORE / "proofs.json.gz").read_bytes()))
    for b, item in json.loads((BEFORE / "paths.json").read_text()).items():
        if "proof" in item:
            ps[b] = item["proof"]
    return {b: p for b, p in ps.items() if check(b, p) == "strong"}


def panels():
    yield "archive", list(prior())
    yield "44", [MYSTERY]
    for n in range(45, 51):
        yield (
            str(n),
            [
                r["input"]
                for r in read(BEFORE / f"remaining{n}.csv")
                if r["full"] == "unknown"
            ],
        )
    closed = {r["input"] for r in read(BEFORE / "matrix.csv") if r["verdict"]}
    yield (
        "discovery",
        sorted(
            {
                r["input"]
                for r in read(BEFORE / "matrix.csv")
                if r["reference"] != "diverge"
            }
            - closed
        ),
    )


def worker(job):
    b, kmax, limit = job
    work = []
    for k, status, calls, p in ladder(b, kmax, limit):
        work.append(calls)
    return b, k, status, work, p


def init():
    sys.setrecursionlimit(8000)


def benchmark(out, j, budget, maximum):
    init()
    out.mkdir(exist_ok=True, parents=True)
    old = prior()
    saved = {}
    results = []
    with Pool(j, initializer=init) as pool:
        for name, inputs in panels():
            jobs = ((b, maximum, budget) for b in inputs)
            count = 0
            for b, k, s, w, p in pool.imap(worker, jobs, chunksize=4):
                previous = old.get(b)
                upper = rank(previous) if previous else None
                if previous:
                    require(k <= upper and (s != "no" or k < upper))
                if p:
                    require(rank(p) == k and check(b, p) == "strong")
                    count += 1
                    saved[b] = p
                proof = p or previous
                low = k if s != "no" else max(2, k + 1)
                high = k if p else upper
                results.append(
                    {
                        "panel": name,
                        "input": b,
                        "test_rank": k,
                        "result": s,
                        "lower": low,
                        "upper": high,
                        "old_rank": upper,
                        "nodes": len(proof[1]) if proof else None,
                        "width": max(len(d) for d, _ in proof[0]) if proof else None,
                        "visits": "/".join(map(str, w)),
                    }
                )
            print(name, len(inputs), count, len(saved), flush=True)
            write(out / "matrix.csv", results)
            (out / "proofs.json.gz").write_bytes(
                gzip.compress(
                    json.dumps(saved, separators=(",", ":")).encode(), mtime=0
                )
            )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument("--out", type=Path, default=OUT)
    cli.add_argument("--limit", type=int, default=60000)
    cli.add_argument("--max-rank", type=int, default=18)
    args = cli.parse_args()
    benchmark(args.out, args.j, args.limit, args.max_rank)
