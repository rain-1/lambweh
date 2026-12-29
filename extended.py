"""Limb's extended CTL schedule for closed Lambweh sources. See note 169."""

import argparse
import csv
import subprocess
from collections import deque
from multiprocessing import Pool
from multiprocessing.util import Finalize
from pathlib import Path

import blc
import suspensions as su

OUT = Path("results/extended")
SOURCE = Path("results/source")
# (quotation mode, forward, projection depth, fact limit)
# Same tiers as limb-prove's find_ctl_extended_nodes, coalescing repeated
# configurations to the largest budget. Head mode can answer both questions.
ROOT = {
    0: [(1, 3, 4000), (1, 4, 100000), (1, 6, 8000), (1, 7, 200000), (1, 8, 200000)],
    1: [
        (1, 3, 100000),
        (1, 4, 200000),
        (1, 6, 200000),
        (0, 3, 100000),
        (1, 7, 200000),
        (1, 8, 200000),
        (0, 4, 200000),
        (0, 6, 200000),
        (0, 8, 200000),
    ],
}
PRE = {
    0: [(1, 4, 120000)],
    1: [(1, 3, 50000), (1, 4, 150000), (1, 6, 200000), (1, 7, 200000), (1, 8, 200000)],
}
EXTRA_ROOT = {m: [(1, 5, 200000)] for m in (0, 1)}
EXTRA_PRE = {m: [(0, 3, 50000)] for m in (0, 1)}


def tiers(mode, path, extra=False):
    if extra:
        return (EXTRA_PRE if path else EXTRA_ROOT)[mode]
    return (PRE if path else ROOT)[mode]


def sources(lo=45, hi=50):
    rows = {}
    for n in range(lo, hi + 1):
        with (SOURCE / f"remaining{n}.csv").open() as f:
            for r in csv.DictReader(f):
                b = r["input"]
                if len(b) != n or b in rows or "unknown" not in (r["head"], r["full"]):
                    raise ValueError(b)
                rows[b] = r
    return rows


def reducts(bits, depth=2, cap=24, nodes=160):
    """Include source. Paths refer to the current (uncompressed) syntax tree."""
    root = blc.parse(bits)
    yield (), bits
    seen = {root}
    todo = deque([((), root)])
    while todo:
        path, t = todo.popleft()
        if len(path) >= depth or len(seen) >= cap:
            continue
        for at, _, u in su.nodes(t):
            if len(u) == 2 and isinstance(u[0], tuple) and len(u[0]) == 1:
                v = su.replace(t, at, su.beta(u[0][0], u[1]))
                if (
                    v in seen
                    or 2 * sum(len(s) == 2 for _, _, s in su.nodes(v)) + 1 > nodes
                ):
                    continue
                seen.add(v)
                p = path + ("r" + "".join(map(str, at)),)
                yield p, blc.encode(v)
                if len(p) < depth and len(seen) < cap:
                    todo.append((p, v))


def recipe(b, path, config):
    mode, forward, depth, bound = config
    return f"BCTL {b} {','.join(path) or '-'} - {mode} 1 {depth} {forward} {bound}"


class Native:
    def __init__(self, exe):
        self.p = subprocess.Popen(
            [exe], text=True, stdin=subprocess.PIPE, stdout=subprocess.PIPE
        )

    def try_table(self, b, configs):
        msg = " ".join(str(x) for c in configs for x in c)
        print(b, msg, file=self.p.stdin, flush=True)
        i = int(self.p.stdout.readline())
        if not -1 <= i < len(configs):
            raise ValueError("invalid native response")
        return None if i == -1 else configs[i]

    def close(self):
        self.p.stdin.close()
        self.p.stdout.close()
        if self.p.wait():
            raise RuntimeError("native search failed")


def search(engine, row, extra=False):
    bits = row["input"]
    candidates = list(reducts(bits))
    for mode, name in enumerate(("head", "full")):
        if row[name] != "unknown":
            continue
        for path, b in candidates:
            configs = [(mode, *c) for c in tiers(mode, path, extra)]
            result = engine.try_table(b, configs)
            if result is not None:
                return recipe(bits, path, result)
    return "? " + bits


def init(exe, extra):
    global engine, extra_tiers
    engine = Native(exe)
    extra_tiers = extra
    Finalize(None, engine.close, exitpriority=10)


def solve(row):
    return search(engine, row, extra_tiers)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--exe", default="build/extended-ctl")
    p.add_argument("-j", type=int, default=1)
    p.add_argument("--lo", type=int, default=45)
    p.add_argument("--hi", type=int, default=50)
    p.add_argument(
        "--extra", action="store_true", help="only the two new settings, in both modes"
    )
    args = p.parse_args()
    with Pool(args.j, init, (args.exe, args.extra)) as pool:
        for line in pool.imap(solve, sources(args.lo, args.hi).values()):
            print(line, flush=True)
        pool.close()
        pool.join()
