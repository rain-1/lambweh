"""Replay every timed success without the clock. Separate stronger type conclusions."""

import argparse
from multiprocessing import Pool

from blc import parse
from compressed_check import check
from compressed_rank import Machine
from halting_bench import METHODS, OUT, TYPES, init, solve
from intersection_check import require
from intersections import STRATEGIES
from rank_bench import read, write


def verify(row):
    b = row["input"]
    t = parse(b)
    strong = []
    hits = 0
    for m in METHODS:
        if int(row[m]) <= 0:
            continue
        hits += 1
        result = solve(m, b, t)
        require(result)
        if m not in TYPES:
            continue
        if m in ("erasing", "compressed"):
            weak = m == "erasing"
            a = Machine(24, limit=18000, volume=600000, weak=weak, tape=[])
            a.visit(a.closure(t, ()), 24)
            require(check(b, 24, a.tape, weak=weak) == (a.calls, a.visits))
        if (
            m in ("rank", "compressed", "symbolic")
            or (m in STRATEGIES and result[0] == "strong")
            or (m == "transfer" and not result["skips"])
        ):
            strong.append(m)
    return {"input": b, "replayed": str(hits), "strong": " ".join(strong)}


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=4)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    with Pool(args.j, initializer=init, maxtasksperchild=100) as pool:
        out = list(pool.imap(verify, read(OUT / "attempts.csv"), chunksize=4))
    print(
        sum(int(r["replayed"]) for r in out),
        "wins,",
        sum(bool(r["strong"]) for r in out),
        "with strong proofs",
    )
    path = OUT / "verified.csv"
    if args.write:
        write(path, out)
    else:
        require(read(path) == out)
