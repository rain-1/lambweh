"""Spend a larger budget on the smallest remaining goals, logging replay recipes."""

import argparse
import csv
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import optional_returns
import return_bounds
import stack_induction
import survey
import tactics as t
import thin
import tower_induction


def methods(v, mode):
    f = mode == "full"
    closed = not t.algebra.free(v)
    u = v if closed else (v,)
    if f:
        yield "tpl", t.templates, (v, 1200)
        yield "power", t.guarded_powers, (v, t.iteration.search)
        yield "words", t.word_grammar.search, (v,)
        yield "stack", t.normalize, (v, t.normal_size.stack, 30000)
        yield "demand", t.demand.discover, (v,)
        yield "eager", t.eager_nf.search, (v,)
    else:
        yield "cost", t.cost, (v, 120000)
    if closed:
        yield "powers", t.guarded_powers, (v,)
        yield "cycle", t.stack_grade.cycle, (v,)
        yield "single", t.single_probe.prove, (v,)
    yield "iter", t.iterate_classes.search, (v,)
    yield "index", t.indexed.search, (v, f)
    yield "model", t.model_flow.search, (v, f)
    yield "ctl", t.ctl.search, (v, f, 1, 5, 32000, True)
    yield "lift4", optional_returns.analyze, (stack_induction.lift(u), 4, not f, 12000)
    yield "hoist3", optional_returns.analyze, (return_bounds.hoist(u), 3, not f, 6000)
    if closed:
        yield "arrows", t.arrows.search, (v,)
    for name in t.INDUCTIONS:
        yield name, t.induction_proof, (name, v, f)
    yield "tower", tower_induction.prove, (u,)
    yield "summary", stack_induction.prove, stack_induction.lift(u)
    yield "ctl3", t.ctl.search, (v, f, 1, 3, 20000, True)
    yield "ctl8", t.ctl.search, (v, f, 1, 8, 40000, True)
    yield "hoist4", optional_returns.analyze, (return_bounds.hoist(u), 4, not f, 13000)
    yield "special", t.specialize, (mode, v)
    for k in (0, 108, 220, 125):
        yield "shared" + str(k), t.shared.search, (v, f, k)
    yield "learn", t.learn_flow.search, (v, f)
    if f:
        yield "bounds", return_bounds.prove, (u, 3500, 3)


def solve(job):
    mode, b, wanted = job
    u = t.parse("00" + b)[0] if mode == "full" else t.parse(b)
    for name, fn, args in methods(u, mode):
        if wanted and wanted != name:
            continue
        p = fn(*args) if wanted else t.attempt(0.16, fn, *args)
        if not p:
            continue
        if name in ("tower", "summary", "bounds", "lift4", "hoist3", "hoist4"):
            if mode == "head" and p["mode"] != "head":
                continue
            return p.get("verdict", "diverge"), name
        return survey.check(mode, b, p), name
    if wanted:
        raise ValueError(job)
    return "unknown", "-"


def run(args):
    with ProcessPoolExecutor(args.jobs, initializer=t.limit_worker) as pool:
        for n in range(45, args.through + 1):
            with (args.source / f"remaining{n}.csv").open() as stream:
                rows = list(csv.DictReader(stream))
            path = args.out / f"intensive{n}.txt"
            proofs = {}
            if args.search:
                with path.with_suffix(".tmp").open("w") as out:
                    for m in thin.MODES:
                        jobs = [(m, b, None) for b in thin.goals(rows, m)]
                        counts = Counter()
                        for (_, b, _), (v, name) in zip(
                            jobs, pool.map(solve, jobs), strict=True
                        ):
                            if name != "-":
                                proofs[m, b] = v, name
                                print(m, b, v, name, file=out, flush=True)
                            counts[name] += 1
                        rows = thin.update(rows, proofs)
                        print(n, m, counts, flush=True)
                path.with_suffix(".tmp").replace(path)
            else:
                records = [line.split() for line in path.read_text().splitlines()]
                jobs = [(m, b, p) for m, b, v, p in records]
                for record, ans in zip(records, pool.map(solve, jobs), strict=True):
                    m, b, v, name = record
                    if ans != (v, name) or m not in thin.MODES or v == "unknown":
                        raise ValueError(record)
                    proofs[m, b] = ans
                rows = thin.update(rows, proofs)
            print(
                n, len(rows), Counter((r["head"], r["full"]) for r in rows), flush=True
            )
            args.export.mkdir(exist_ok=True, parents=True)
            thin.store_rows(args.export / f"remaining{n}.csv", rows)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--source", type=Path, required=True)
    cli.add_argument("--out", type=Path, default=Path("results/thin"))
    cli.add_argument("--export", type=Path, required=True)
    cli.add_argument("--search", action="store_true")
    cli.add_argument("--through", type=int, default=46)
    cli.add_argument("-j", "--jobs", type=int, default=5)
    run(cli.parse_args())
