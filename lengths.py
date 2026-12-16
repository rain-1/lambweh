"""Batch closed applications by child lengths, count zero-step lambdas exactly."""

import argparse
import json
from collections import Counter
from multiprocessing import Pool

from blc import count, encode, run, small


def applications(n, left):
    for x in small("bits", left, 0):
        for y in small("bits", n - 2 - left, 0):
            yield x, y


def batch(job):
    n, left = job
    counts = Counter()
    best = {}
    unknown = []
    for t in applications(n, left):
        r = run(t)
        counts[r.status] += 1
        if r.status not in ("loop", "pump", "halt"):
            unknown.append(encode(t))
        elif r.status not in best or best[r.status][0] < r.steps:
            best[r.status] = r.steps, encode(t)
    assert counts.total() == count("bits", left) * count("bits", n - 2 - left)
    return counts, best, unknown


def census(n, workers):
    total = count("bits", n - 2, 1)
    stats = Counter()
    best = {}
    if total:
        stats["halt"] = total
        # Nest floor((n-2)/2) lambdas and refer to binder zero or one.
        best["halt"] = 0, "00" * ((n - 2) // 2) + "1" * (1 + n % 2) + "0"
    unresolved = []
    with Pool(workers) as pool:
        for counts, records, keys in pool.imap(
            batch, [(n, i) for i in range(4, n - 5)]
        ):
            stats.update(counts)
            unresolved.extend(keys)
            for key, record in records.items():
                if key not in best or best[key][0] < record[0]:
                    best[key] = record
    assert stats.total() == count("bits", n)
    return {
        "mode": "bits",
        "n": n,
        "total": stats.total(),
        "limit": 128,
        "counts": dict(stats),
        "longest": best,
        "unknown": unresolved,
        "zero_steps": total,
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("n", type=int)
    p.add_argument("--workers", type=int, default=5)
    args = p.parse_args()
    print(json.dumps(census(args.n, args.workers)))
