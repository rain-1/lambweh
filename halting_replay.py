"""Replay each new full halt from its original BLC, without the discovery timer."""

import argparse
import sys
from collections import Counter

import compressed_rank
import normal_size
import shared
from blc import encode, parse
from compressed_check import check
from halting_bench import OUT, solve
from halting_challenge import SOURCE, inputs
from intersection_check import require
from rank_bench import read, write
from tactics import iteration, simplify


def proof(bits, methods):
    t = parse(bits)
    for m in methods:
        require(solve(m, bits, t))
        if m == "beta_erasing":
            u = simplify(iteration.eta(t))
            a = compressed_rank.Machine(
                24, limit=18000, volume=600000, weak=True, tape=[]
            )
            a.visit(a.closure(u, ()), 24)
            require(check(encode(u), 24, a.tape, weak=True) == (a.calls, a.visits))
    # A separate syntax DAG execution beyond the comparison cutoff.
    dag = shared.run(t, True, 208, 24000)
    require(not dag or not dag["cycle"])
    try:
        size = normal_size.stack(t, 35000 if dag else 400000)
    except (normal_size.Limit, RecursionError):
        size = None
    require(dag or size)
    return {
        "input": bits,
        "methods": " ".join(methods),
        "dag_nodes": str(dag["nodes"]) if dag else "",
        "normal_order": str(size.steps) if size else "",
        "normal_bits": str(size.bits) if size else "",
    }


def replay(save):
    sys.setrecursionlimit(12000)
    wins = {}
    for filename in ("challenge.csv", "followup.csv"):
        rr = read(OUT / filename)
        require([r["input"] for r in rr] == inputs())
        for row in rr:
            b = row.pop("input")
            for m, us in row.items():
                if int(us) > 0:
                    require(int(us) <= 12000)
                    wins.setdefault(b, []).append(m)

    def store(name, rows):
        if save:
            write(OUT / name, rows)
        else:
            require(read(OUT / name) == rows)

    decisions, records = [], []
    for n in range(45, 51):
        left = []
        rows = read(SOURCE / f"remaining{n}.csv")
        for r in rows:
            b = r["input"]
            if b not in wins:
                left.append(r)
                continue
            require(r["head"] != "diverge" and r["full"] == "unknown")
            p = proof(b, wins[b])
            records.append(p)
            decisions.append(
                {"input": b, "mode": "full", "verdict": "halt", "method": wins[b][0]}
            )
        print(n, len(rows) - len(left), len(left), flush=True)
        store(f"remaining{n}.csv", left)
    store("normal.csv", records)
    store("decisions.csv", decisions)
    print(Counter(m for ms in wins.values() for m in ms))
    print(
        len(wins),
        "dag",
        sum(bool(p["dag_nodes"]) for p in records),
        "normal",
        sum(bool(p["normal_order"]) for p in records),
    )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--write", action="store_true")
    replay(cli.parse_args().write)
