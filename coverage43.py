"""Measure how often another non-SMT method can replace the new inductions."""

import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import survey
import tactics

NEW = {"gain", "indexed", "demand"}


def replace(job):
    mode, b, p = job
    survey.check(mode, b, p)
    q = next(
        (
            q
            for q in tactics.portfolio(mode, b, False)
            if q
            and q["rule"]
            not in NEW
            | set(tactics.INDUCTIONS)
            | {"iteration", "shared", "stack", "beta_types"}
        ),
        None,
    )
    if q and survey.check(mode, b, q) != "diverge":
        raise ValueError("conflicting outcome for " + b)
    return p["rule"], q["rule"] if q else "unknown"


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=4)
    a = cli.parse_args()
    for mode in ("head", "full"):
        data = survey.load(
            Path(__file__).parent / "results" / (mode + "43-initial.json.gz")
        )
        jobs = [(mode, b, p) for b, p in data.items() if p and p["rule"] in NEW]
        with ProcessPoolExecutor(
            max_workers=a.j, initializer=tactics.limit_worker
        ) as pool:
            print(
                mode,
                len(jobs),
                "distinct goals",
                Counter(pool.map(replace, jobs)),
                flush=True,
            )


if __name__ == "__main__":
    main()
