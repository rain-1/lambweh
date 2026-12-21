"""Run and replay the extra portfolio on the post-graph sweep. Note 137."""

import argparse
import csv
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import optional_returns
import return_bounds
import stack_induction
import survey
import sweep_graph
import tactics as t

MODES = ("head", "full")
UNKNOWN = "unknown"


def moves(mode, b, stage):
    full = mode == "full"
    v = t.parse("00" + b)[0] if full else t.parse(b)
    closed = not t.algebra.free(v)
    u = v if closed else (v,)
    if stage == "develop":
        yield "share208", t.shared.run, (v, full, 208, 1100)
        yield "share105", t.shared.run, (v, full, 105, 850)
        yield (
            "opt3",
            optional_returns.analyze,
            (stack_induction.lift(u), 3, not full, 1600),
        )
        return
    if closed:
        yield "probe", t.probe_order.quick, (v,)
    yield "iter", t.iterate_classes.search, (v, 180)
    yield "tower", t.tower_halt.search, (v, full)
    yield "church", t.church_sets.search, (v, full)
    yield "ctl4", t.ctl.search, (v, full, 1, 4, 1250, True)
    yield "gain", t.gain.search, (v, full)
    for name, lift in (("lift", stack_induction.lift), ("hoist", return_bounds.hoist)):
        yield name, optional_returns.analyze, (lift(u), 2, not full, 850)
    yield "calls", t.call_table.search, (v, not full, 12000)


def decide(job):
    stage, mode, b, wanted = job
    for name, fn, args in moves(mode, b, stage):
        if wanted and wanted != name:
            continue
        p = fn(*args) if wanted else t.attempt(0.12, fn, *args)
        if p:
            if name.startswith("share"):
                return survey.verdict(p), name
            if name in ("lift", "hoist", "opt3"):
                # analyze already checks all closure obligations.
                return "diverge", name
            return survey.check(mode, b, p), name
    if wanted:
        raise ValueError(("failed replay", mode, b, wanted))
    return UNKNOWN, "-"


def inputs(folder, n):
    rows = sweep_graph.follow(n, folder, 1, False)
    for r in rows:
        for mode in MODES:
            g = r[mode + "_goal"]
            if r[mode] == UNKNOWN:
                if [g] != survey.goals(r["input"], mode):
                    raise ValueError(("expected single reduced goal", r))
            elif g:
                raise ValueError(r)
    return rows


def update(rows, proofs):
    pending = []
    for r in rows:
        for m in MODES:
            g = r[m + "_goal"]
            if g and (m, g) in proofs:
                r[m] = proofs[m, g][0]
                r[m + "_goal"] = ""
        if r["head"] == "diverge" and r["full"] == "halt":
            raise ValueError(("conflict", r))
        if r["head"] == "diverge":
            r["full"] = "diverge"
            r["full_goal"] = ""
        if r["full"] == "halt":
            r["head"] = "halt"
            r["head_goal"] = ""
        if UNKNOWN in (r["head"], r["full"]):
            pending.append(r)
    return pending


def goals(rows, mode):
    return sorted({r[mode + "_goal"] for r in rows if r[mode] == UNKNOWN})


def store_rows(path, rows):
    with path.open("w") as out:
        w = csv.DictWriter(
            out,
            fieldnames=["input", "head", "full", "head_goal", "full_goal"],
            lineterminator="\n",
        )
        w.writeheader()
        w.writerows(rows)


def stages(folder, n, stage):
    for step in ("thin", "develop"):
        if step == stage:
            return
        yield folder / f"{step}{n}.txt"


def run(args):
    folder = args.out
    folder.mkdir(exist_ok=True, parents=True)
    proofs = {}
    seen = set()
    with ProcessPoolExecutor(args.jobs, initializer=t.limit_worker) as pool:
        for n in range(45, args.through + 1):
            for earlier in stages(folder, n, args.stage):
                for line in earlier.read_text().splitlines():
                    m, b, v, name = line.split()
                    proofs[m, b] = v, name
            rows = update(inputs(args.source, n), proofs)
            path = folder / f"{args.stage}{n}.txt"
            if args.search:
                with path.with_suffix(".tmp").open("w") as out:
                    for m in MODES:
                        todo = [
                            (args.stage, m, b, None)
                            for b in goals(rows, m)
                            if (m, b) not in seen
                        ]
                        totals = Counter()
                        for (_, mode, b, _), (v, name) in zip(
                            todo, pool.map(decide, todo, chunksize=32), strict=True
                        ):
                            seen.add((mode, b))
                            totals[name] += 1
                            if name != "-":
                                proofs[mode, b] = v, name
                                print(mode, b, v, name, file=out)
                        rows = update(rows, proofs)
                        print(n, m, totals, flush=True)
                path.with_suffix(".tmp").replace(path)
            else:
                records = [line.split() for line in path.read_text().splitlines()]
                jobs = [(args.stage, m, b, name) for m, b, v, name in records]
                for record, ans in zip(
                    records, pool.map(decide, jobs, chunksize=32), strict=True
                ):
                    m, b, v, name = record
                    if (
                        m not in MODES
                        or ans != (v, name)
                        or v == UNKNOWN
                        or (m, b) in proofs
                    ):
                        raise ValueError(record)
                    proofs[m, b] = ans
                rows = update(rows, proofs)
            print(
                n, len(rows), Counter((r["head"], r["full"]) for r in rows), flush=True
            )
            if args.export:
                args.export.mkdir(parents=True, exist_ok=True)
                store_rows(args.export / f"remaining{n}.csv", rows)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--source", type=Path, default=Path("results/sweep"))
    cli.add_argument("--out", type=Path, default=Path("results/thin"))
    cli.add_argument("--export", type=Path)
    cli.add_argument("--search", action="store_true")
    cli.add_argument("--stage", default="thin", choices=["thin", "develop"])
    cli.add_argument("--through", type=int, default=50)
    cli.add_argument("-j", "--jobs", type=int, default=5)
    run(cli.parse_args())
