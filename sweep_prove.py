"""A bounded, replayable portfolio on reduced survey goals."""

import argparse
import hashlib
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import algebra
import blc
import call_table
import chain
import closures
import lookup
import tactics


def quick(mode, b, index):
    head = mode == "head"
    t = blc.parse(b) if head else blc.parse("00" + b)[0]
    closed = head or not algebra.free(t)
    key = b if closed else "00" + b
    if len(key) <= 44:
        ans = index._closed(key)[0 if head else 1]
        if ans != "unknown":
            return ans, "index"
    if closed and chain.pair(t) == 0:
        return "diverge", "pair"
    if head and closures.count_steps(t, 600):
        return "halt", "closures"
    if p := call_table.search(t, head, 450):
        return ("halt" if p["rule"] == "finite_calls" else "diverge"), p["rule"]
    for k, m, cap in ((0, 0, 500), (0, 1, 500), (1, 1, 700), (1, 0, 700)):
        if tactics.analyze(mode, t, k, cap, m):
            return "diverge", f"flow{k}{m}"
    if p := call_table.search(t, head, 3000):
        return ("halt" if p["rule"] == "finite_calls" else "diverge"), p[
            "rule"
        ] + "3000"
    if head and closures.count_steps(t, 12000):
        return "halt", "closures12000"
    return "unknown", "-"


def setup():
    global db
    db = lookup.Index(church=None)


def block(task):
    path, mode, batch, version = task
    signature = hashlib.sha256((version + "\n".join(batch)).encode()).hexdigest()
    if not path.exists():
        temp = path.with_suffix(".tmp")
        with temp.open("w") as out:
            print(signature, file=out)
            for b in batch:
                print(b, *quick(mode, b, db), file=out)
        temp.replace(path)
    with path.open() as f:
        if f.readline().strip() != signature:
            raise ValueError(f"stale checkpoint {path}")
        answers = Counter()
        for b, line in zip(batch, f, strict=True):
            goal, answer, rule = line.split()
            if b != goal:
                raise ValueError(path)
            answers[answer, rule] += 1
    return answers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("modes", nargs="+", choices=["head", "full"])
    parser.add_argument("-j", type=int, default=1)
    args = parser.parse_args()
    version = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    for mode in args.modes:
        folder = args.folder / ("quick-" + mode)
        folder.mkdir(exist_ok=True)
        goals = (args.folder / (mode + ".unique")).read_text().split()
        tasks = [
            (folder / f"{i:07d}.txt", mode, goals[i : i + 2000], version)
            for i in range(0, len(goals), 2000)
        ]
        total = Counter()
        with ProcessPoolExecutor(args.j, initializer=setup) as pool:
            for i, counts in enumerate(pool.map(block, tasks)):
                total.update(counts)
                if i % 10 == 0 or i + 1 == len(tasks):
                    print(mode, i + 1, len(tasks), total, flush=True)
        with (args.folder / (mode + ".quick")).open("w") as out:
            for path, *_ in tasks:
                with path.open() as f:
                    next(f)
                    out.writelines(f)


if __name__ == "__main__":
    main()
