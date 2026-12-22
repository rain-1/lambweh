"""Independent positive full-normalization trials and CPU costs, note 163."""

import argparse
import gc
import random
import signal
import sys
from multiprocessing import Pool
from pathlib import Path
from time import thread_time_ns

import compressed_rank
import intersections
import lazy_halt
import lookup
import rank_induction
import rank_transfer
import rank_types
import return_bounds
import tactics
import tower_induction
from blc import parse
from head_normal import expose
from intersection_check import require
from rank_bench import read, write

ROOT = Path("results")
OUT = ROOT / "halting"
OTHER = (
    "plain",
    "stack",
    "trees",
    "shared",
    "neutral",
    "bounds",
    "iter",
    "power",
    "tower",
    "simple",
)
TYPES = (
    "parallel",
    "strong",
    "islands",
    "spine",
    "split",
    "rank",
    "compressed",
    "erasing",
    "transfer",
    "symbolic",
)
EXTRA = ("simple5k", "eager", "lazy", "cut", "eta_simple", "eta_lazy")
METHODS = OTHER + TYPES + EXTRA
CAP = 40000


def panels():
    rows = []

    def add(panel, b, reference="halt"):
        rows.append({"panel": panel, "input": b, "reference": reference})

    for r in read(ROOT / "discovery/reference.csv"):
        if r["mode"] == "full" and r["reference"] == "halt":
            add("discovery", r["input"])
    for source in ("swarm", "intersections", "ranks", "compressed", "parameterized"):
        for r in read(ROOT / source / "decisions.csv"):
            if r["mode"] == "full" and r["verdict"] == "halt":
                add("swarm" if source == "swarm" else "types", r["input"])
    rng = random.Random(163)
    with lookup.Index(through50=True, church=None, halting=False) as db:
        for n in range(45, 51):
            cases = [
                r["input"]
                for r in read(ROOT / f"sweep/open{n}.csv")
                if r["full"] == "unknown"
            ]
            rng.shuffle(cases)
            quotas = {"halt": 120, "diverge": 15}
            for b in cases:
                v = db.lookup(b)["full"]
                if quotas.get(v):
                    add("sample" if v == "halt" else "control", b, v)
                    quotas[v] -= 1
                if not any(quotas.values()):
                    break
            require(not any(quotas.values()))
    return rows


def plain(t):
    todo = [((t, ()), 0)]
    left = 200000
    while todo:
        c, d = todo.pop()
        v = expose(c, left, d)
        if not v:
            return False
        sig, args = v
        left -= sig.head_steps
        todo.extend((x, d + sig.binders) for x in args)
    return True


def simple(t, large=False):
    """Fifteen simple-type tests without proof reconstruction."""
    a = intersections.Arena()
    from functools import cache

    @cache
    def reduce(u):
        if type(u) is int:
            return u
        if len(u) == 1:
            return (reduce(u[0]),)
        f, x = map(reduce, u)
        return a.contract(f[0], x) if intersections.lam(f) else (f, x)

    for _ in range(15):
        if a.simple(t) is not None:
            return True
        t = reduce(t) if large else tactics.simplify(t)
        todo = [t]
        for _ in range(a.size):
            if not todo:
                break
            u = todo.pop()
            if type(u) is tuple:
                todo.extend(u)
        else:
            return False
    return False


def solve(m, b, t):
    if m in ("beta_erasing", "eta_split"):
        from blc import encode

        u = tactics.iteration.eta(t)
        if m == "eta_split":
            return intersections.search(encode(u), "split")
        return solve("erasing", encode(tactics.simplify(u)), u)
    if m == "plain":
        return plain(t)
    if m == "stack":
        return tactics.normal_size.stack(t, 200000)
    if m == "trees":
        return tactics.normal_size.trees(t, 150000)
    if m == "shared":
        p = tactics.shared.run(t, True, 208, 24000)
        return p and not p["cycle"]
    if m == "neutral":
        return tactics.templates(t, 4000)
    if m == "bounds":
        p = return_bounds.prove(t, 3500, 3)
        return p and p["verdict"] == "halt" and p["mode"] == "full"
    if m == "iter":
        return tactics.iterate_classes.search(t)
    if m == "power":
        return tactics.guarded_powers(t, tactics.iteration.search)
    if m == "tower":
        p = tower_induction.prove(t)
        return p and p["verdict"] == "halt" and p["mode"] == "full"
    if m == "eta_simple":
        return simple(tactics.iteration.eta(t), True)
    if m == "eta_lazy":
        return lazy_halt.search(tactics.iteration.eta(t), cut=False)
    if m == "simple5k":
        return simple(t, True)
    if m == "eager":
        return tactics.eager_nf.search(t)
    if m in ("lazy", "cut"):
        return lazy_halt.search(t, cut=m == "cut")
    if m == "simple":
        return simple(t)
    if m in intersections.STRATEGIES:
        return intersections.search(b, m)
    if m == "rank":
        return rank_types.attempt(b, 24)[0] == "yes"
    if m in ("compressed", "erasing"):
        return (
            compressed_rank.decide(b, 24, volume=600000, weak=m == "erasing")[0]
            == "yes"
        )
    if m == "transfer":
        return rank_transfer.transfer(b, strong=False)
    if m == "symbolic":
        return rank_induction.learn(b)
    raise ValueError(m)


deadline = None


def timeout(*unused):
    if deadline is None or thread_time_ns() < deadline:
        return
    raise TimeoutError


def init():
    tactics.limit_worker()
    sys.setrecursionlimit(12000)
    signal.signal(signal.SIGPROF, timeout)


def trial(b, methods=METHODS):
    global deadline
    t = parse(b)
    row = {"input": b}
    for m in methods:
        rank_transfer.simple.cache_clear()
        compressed_rank.free.cache_clear()
        rank_induction.numeral.cache_clear()
        gc.collect(0)
        start = thread_time_ns()
        deadline = start + CAP * 1000
        try:
            signal.setitimer(signal.ITIMER_PROF, CAP / 1e6 + 0.002)
            won = bool(solve(m, b, t))
        except (
            MemoryError,
            TimeoutError,
            RecursionError,
            OverflowError,
            tactics.normal_size.Limit,
            intersections.Budget,
        ):
            won = False
        finally:
            deadline = None
            signal.setitimer(signal.ITIMER_PROF, 0)
        us = max(1, (thread_time_ns() - start + 999) // 1000)
        # Signed microseconds, positive exactly when successful inside the cap.
        row[m] = us if won and us <= CAP else -us
    return row


def run(out, jobs):
    out.mkdir(exist_ok=True, parents=True)
    data = panels()
    write(out / "panels.csv", data)
    inputs = sorted({r["input"] for r in data})
    controls = {r["input"] for r in data if r["reference"] == "diverge"}
    results = []
    with Pool(jobs, initializer=init, maxtasksperchild=100) as pool:
        for i, row in enumerate(pool.imap(trial, inputs, chunksize=3), 1):
            if row["input"] in controls:
                require(all(int(row[m]) < 0 for m in METHODS))
            results.append(row)
            if not i % 100 or i == len(inputs):
                print(i, len(inputs), flush=True)
                write(out / "attempts.csv", results)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument("--out", type=Path, default=OUT)
    options = cli.parse_args()
    run(options.out, options.j)
