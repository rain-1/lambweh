"""Replay independent proof searches on a stratified sample of historical goals."""

import argparse
import csv
import gzip
import json
import signal
from collections import Counter, defaultdict
from multiprocessing import Pool
from time import process_time_ns

import survey
import tactics as a
from reach import OUT, ROOT


def sample(mode):
    for n in ("43", "44"):
        groups = defaultdict(list)
        with gzip.open(ROOT / f"{mode}{n}.json.gz") as f:
            for b, p in json.load(f).items():
                if p:
                    groups[p["rule"], survey.verdict(p)].append(b)
        for (rule, truth), bs in sorted(groups.items()):
            for b in sorted(bs, key=lambda x: (len(x), x))[:2]:
                yield n, b, truth, rule


def methods(mode, b):
    full = mode == "full"
    t = a.parse("00" + b)[0] if full else a.parse(b)
    closed = not a.algebra.free(t)
    fs = {
        "flows": (a.flows, mode, t, False),
        "flows_deep": (a.flows, mode, t, True),
        "specialize": (a.specialize, mode, t),
        "ctl": (a.ctl.discover, t, full),
        "shared": (a.shared.search, t, full),
        "church_sets": (a.church_sets.search, t, full),
        "iterate_classes": (a.iterate_classes.search, t),
        "grade": (a.stack_grade.search, t, full),
        "development": (a.stack_grade.cycle, t),
        "delay_rates": (a.delay_rates.search, t),
        "tower_halt": (a.tower_halt.search, t, full),
        "indexed": (a.indexed.search, t, full),
        "gain": (a.gain.search, t, full),
        "exponent_stack": (a.exponent_stack.search, t),
        "unary_pump": (a.unary_pump.search, t),
        **{k: (a.induction_proof, k, t, full) for k in a.INDUCTIONS},
    }
    restricted = {
        "single": (a.single_probe.prove, t),
        "tables": (a.probe_order.quick, t),
        "chain": (a.chain.prove, t),
        "reduced": (a.chain.reduced, t),
        "weight": (a.weight.prove, b),
        "powers": (a.guarded_powers, t),
        "types": (a.beta_types.search, t),
        "arrows": (a.arrows.search, t),
        "balance": (a.resolve.balance.prove, b),
        "layers": (a.resolve.layers.prove, b),
        "strict": (a.resolve.strict.prove, b),
        "words": (a.resolve.spine_rules.prove, b),
        "reserve": (a.resolve.reserve.prove, b),
        "triangular": (a.resolve.reserve.triangular, b),
        "induction": (a.induction.search, b),
        "deep_pump": (a.deep_pump.prove, b),
    }
    fs.update(restricted if closed else dict.fromkeys(restricted))
    if full:
        fs.update(
            {
                "neutral": (a.templates, t, 4000),
                "trees": (a.normalize, t, a.normal_size.trees, 160000),
                "closures": (a.normalize, t, a.normal_size.closures, 160000),
                "stack": (a.normalize, t, a.normal_size.stack, 400000),
                "eager": (a.eager_nf.search, t),
                "packing": (a.packing.search, t),
                "pair_stack": (a.pair_stack.search, t),
                "demand": (a.demand.discover, t),
                "rigid": (a.rigid_branch.search, t),
                "restart": (a.restart.search, t),
                "nonerasing": (a.find_nonerasing.search, t),
                "iteration": (a.guarded_powers, t, a.iteration.search),
            }
        )
    else:
        fs["cost"] = (a.cost, t, 100000)
    return fs


class Expired(BaseException):
    pass


active = False


def expire(*_):
    if active:
        raise Expired


def init():
    a.limit_worker()
    signal.signal(signal.SIGPROF, expire)


def row(job):
    global active
    mode, source, seconds = job
    panel, b, truth, _ = source
    out = []
    cost = Counter()
    for name, args in methods(mode, b).items():
        if args is None:
            out.append("-")
            continue
        fn, *xs = args
        start = process_time_ns()
        try:
            active = True
            signal.setitimer(signal.ITIMER_PROF, seconds)
            proof = fn(*xs)
        except Expired:
            out.append("?")
            continue
        except (
            a.normal_size.Limit,
            MemoryError,
            RecursionError,
            OverflowError,
            TimeoutError,
        ):
            out.append("!")
            continue
        finally:
            active = False
            signal.setitimer(signal.ITIMER_PROF, 0)
            cost[panel, name] += process_time_ns() - start
        if proof and survey.check(mode, b, proof) != truth:
            raise ValueError((mode, b, name, truth, proof))
        out.append(int(bool(proof)))
    return [*source, *out], cost


def run(mode, workers, seconds):
    data = list(sample(mode))
    print(mode, Counter((s, t) for s, b, t, _ in data), flush=True)
    OUT.mkdir(exist_ok=True)
    cost = Counter()
    with (
        Pool(workers, init, maxtasksperchild=4) as pool,
        (OUT / f"deep_{mode}.csv").open("w") as f,
    ):
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["panel", "bits", "truth", "tag", *methods(mode, data[0][1])])
        for r, c in pool.imap(row, ((mode, x, seconds) for x in data)):
            w.writerow(r)
            f.flush()
            cost.update(c)
    with (OUT / f"deep_{mode}_cpu.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(["panel", "method", "cpu_ns"])
        w.writerows((s, k, v) for (s, k), v in sorted(cost.items()))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("-j", type=int, default=2)
    p.add_argument("--seconds", type=float, default=0.1)
    p.add_argument("modes", nargs="+", choices=["head", "full"])
    args = p.parse_args()
    for mode in args.modes:
        run(mode, args.j, args.seconds)
