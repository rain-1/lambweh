"""Sufficient rank bounds from one traversal. See notes 157–159."""

import argparse
from functools import cache
from multiprocessing import Pool
from pathlib import Path

from blc import encode, parse
from compressed_rank import decide, free
from rank_bench import read, write

PREVIOUS = Path("results/compressed")
OUT = Path("results/parameterized")
BUDGET = 200000


@cache
def simple(t):
    return not free(t) and decide(encode(t), 0)[0] == "yes"


def transfer(bits, limit=BUDGET, *, strong=True):
    """Charge two plus the debt for each lambda needing independent demands.

    Each entry of the environment contains a debt and either a suspended
    operand or None for a free neutral. No unification across subcalls.
    """
    pending = [((parse(bits), ()), 0)]
    bound = steps = work = calls = skips = 0
    while pending:
        c, debt = pending.pop()
        stack = []
        calls += 1
        while True:
            work += 1
            if work > limit:
                return None
            t, env = c
            if type(t) is int:
                h, c = env[t]
                debt = max(h, debt)
                if c is None:
                    for arg, after in reversed(stack):
                        pending.append((arg, debt + 1))
                        debt = max(debt, after)
                    break
            elif len(t) == 2:
                stack.append(((t[1], env), debt))
                c, debt = (t[0], env), 0
            else:
                if not stack and simple(t):
                    break
                bound = max(bound, debt + 2)
                if stack:
                    steps += 1
                    arg, after = stack.pop()
                    if 0 not in free(t[0]):
                        if strong:
                            pending.append((arg, debt + 1))
                        else:
                            skips += 1
                else:
                    arg, after = None, debt
                c = t[0], ((debt + 1, arg),) + env
                debt = max(debt, after)
    return {"upper": bound, "work": work, "beta": steps, "calls": calls, "skips": skips}


def try_one(b):
    ans = transfer(b, strong=False)
    if ans is None:
        return {
            "input": b,
            "result": "unknown",
            "upper": "",
            "work": BUDGET,
            "beta": "",
            "calls": "",
            "skips": "",
        }
    if ans["skips"]:
        ans = transfer(b) or ans
    return {"input": b, "result": "full" if ans["skips"] else "strong", **ans}


def inputs():
    return [
        r["input"]
        for n in range(45, 51)
        for r in read(PREVIOUS / f"remaining{n}.csv")
        if r["full"] == "unknown"
    ]


def bench(jobs):
    OUT.mkdir(exist_ok=True, parents=True)
    records = []
    with Pool(jobs) as pool:
        for i, row in enumerate(pool.imap(try_one, inputs(), chunksize=6), 1):
            if row["result"] != "unknown":
                print(row, flush=True)
            records.append(row)
            if not i % 500:
                print(i, flush=True)
                write(OUT / "matrix.csv", records)
    write(OUT / "matrix.csv", records)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument("bits", nargs="?")
    args = cli.parse_args()
    if args.bits:
        print(transfer(args.bits, limit=4000000))
    else:
        bench(args.j)
