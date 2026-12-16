"""Run a cheaper set of follow-up searches over depth holdouts."""

import json
import sys
from multiprocessing import Pool

from blc import parse
from induction import peel, symbolic, trace
from refine import forced
from retry import krivine


def check(bits):
    t = parse(bits)
    steps = krivine(t, 5000, 50000)
    if steps is not None:
        return steps
    for i, u in enumerate(trace(t, 6)):
        for v in [u, *forced(u)]:
            if len(v) == 2:
                proof = symbolic(v) or peel(v)
                if proof:
                    return dict(proof, initial=i)


if __name__ == "__main__":
    with open(sys.argv[1]) as source:
        row = json.load(source)
    row["induction"] = {}
    row["late_halts"] = {}
    remaining = []
    with Pool(7) as pool:
        for bits, r in zip(
            row["unknown"], pool.imap(check, row["unknown"], chunksize=10), strict=True
        ):
            if r is None:
                remaining.append(bits)
            elif type(r) is int:
                row["late_halts"][bits] = r
            else:
                row["induction"][bits] = r
    row["unknown"] = remaining
    print(json.dumps(row))
