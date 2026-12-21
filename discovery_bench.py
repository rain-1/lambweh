"""Independent bounded searches. Pass only tasks.csv to a new solver. Note 144."""

import argparse
import tempfile
from collections import Counter
from pathlib import Path
from time import process_time_ns

import blc
import check_ctl
import closures
import ctl
import discovery as d
import doubling_pairs
import flow
import indexed
import iterate_classes
import lazy_flow
import nf_flow
import normal_size
import probe_order
import shared

METHODS = ("direct", "shared", "iter", "probe", "flow", "ctl", "index", "pairs", "lazy")
RESULT = ["id", "method", "answer", "units", "steps", "nf_bits", "aux", "cpu_ns"]
H, D, U = "halt", "diverge", "unknown"


def run_one(method, b, t, full):
    if method == "direct":
        if full:
            p = normal_size.stack(t, 3000, profile=True)
            return H, p["entries"], p["total"], p["bits"], p["weak"]
        if p := closures.count_steps(t, 3000):
            return H, p[1], p[0]
    elif method == "shared":
        if p := shared.run(t, full, 208, 1100):
            return (D if p["cycle"] else H), p["nodes"], "", "", p["cycle"]
    elif method == "iter":
        if p := iterate_classes.search(t, 180):
            if not iterate_classes.validate(t, p):
                raise ValueError(p)
            return H, p["judgments"], "", "", p["invariants"]
    elif method == "probe":
        if p := probe_order.quick(t):
            if not probe_order.validate(t, p):
                raise ValueError(p)
            return D, len(p["probes"])
    elif method == "flow":
        if full:
            if p := nf_flow.analyze((t,), 2, 2000, 1):
                return D, p["sites"]
        elif p := flow.analyze(t, 2, 2000, 1):
            return D, p["states"]
    elif method == "ctl":
        if p := ctl.search(t, full, 1, 4, 1250, True):
            if not check_ctl.validate(t, full, p):
                raise ValueError(p)
            return D, len(p["states"]), "", "", len(p["envs"])
    elif method == "index":
        if p := indexed.search(t, full):
            return D, p["initial"], "", "", p["lemma"]
    elif method == "pairs":
        if p := doubling_pairs.search(b, "full" if full else "head"):
            return D, sum(p[:4]), "", "", f"{p[4]}+{p[5]}"
    else:
        raise ValueError(method)
    return (U,)


def run(tasks):
    for row in tasks:
        b, mode = row["input"], row["mode"]
        if mode not in d.MODES:
            raise ValueError(mode)
        t = blc.parse(b)
        for method in METHODS[:-1]:
            start = process_time_ns()
            try:
                result = run_one(method, b, t, mode == "full")
            except (normal_size.Limit, RecursionError):
                result = (U,)
            out = dict(zip(RESULT, [row["id"], method, *result], strict=False))
            out["cpu_ns"] = process_time_ns() - start
            yield out

    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "lazy"
        lazy_flow.build(exe)
        for m in d.MODES:
            tests = [
                r
                for r in tasks
                if r["mode"] == m and len(r["input"]) + 2 * (m == "full") <= 60
            ]
            for i in range(0, len(tests), 16):
                batch = tests[i : i + 16]
                wins = lazy_flow.batch(
                    (
                        exe,
                        m,
                        lazy_flow.POLICIES,
                        lazy_flow.BUDGET,
                        [r["input"] for r in batch],
                    )
                )
                results = {b: (count, policy) for _, b, policy, count in wins}
                for r in batch:
                    win = results.get(r["input"])
                    yield {
                        "id": r["id"],
                        "method": "lazy",
                        "answer": D if win else U,
                        "units": win[0] if win else "",
                        "aux": win[1] if win else "",
                    }
            for row in tasks:
                if row["mode"] == m and len(row["input"]) + 2 * (m == "full") > 60:
                    yield {"id": row["id"], "method": "lazy", "answer": "skip"}


def score(tasks, answers):
    truth = {r["id"]: r["reference"] for r in tasks}
    if len(truth) != len(tasks):
        raise ValueError("duplicate IDs")
    given = {}
    wins = Counter()
    for r in answers:
        i = r["id"]
        v = r["answer"]
        if i not in truth or i in given or v not in (H, D, U, "skip"):
            raise ValueError((i, v))
        given[i] = v
        if v in (H, D):
            if truth[i] == U:
                wins["proposed"] += 1
            elif truth[i] != v:
                wins["conflicts"] += 1
            else:
                wins[v] += 1
    wins["unanswered"] = len(tasks) - sum(wins.values())
    return dict(wins)


def matrix(reference, records):
    statuses = {r["id"]: {} for r in reference}
    for r in records:
        answers = statuses[r["id"]]
        if r["method"] in answers:
            raise ValueError("repeated attempt")
        answers[r["method"]] = r["answer"]
    for row in reference:
        answers = statuses[row["id"]]
        if set(answers) != set(METHODS) or not set(answers.values()) <= {
            H,
            D,
            U,
            "skip",
        }:
            raise ValueError(answers)
        results = ({row["reference"]} | set(answers.values())) & {H, D}
        if len(results) > 1:
            raise ValueError(("conflict", row, answers))
        winners = [m for m, v in answers.items() if v in (H, D)]
        yield {
            **row,
            **answers,
            "wins": len(winners),
            "only": winners[0] if len(winners) == 1 else "",
        }


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=Path, default=d.BASE)
    cli.add_argument(
        "--score",
        type=Path,
        help="CSV columns id,answer. Omitted questions count as unanswered.",
    )
    args = cli.parse_args()
    if args.score:
        print(score(d.read(d.BASE / "reference.csv"), d.read(args.score)))
    else:
        args.out.mkdir(parents=True, exist_ok=True)
        d.write(args.out / "attempts.csv", RESULT, run(d.read(d.BASE / "tasks.csv")))
        rows = list(
            matrix(d.read(d.BASE / "reference.csv"), d.read(args.out / "attempts.csv"))
        )
        d.write(args.out / "matrix.csv", list(rows[0]), rows)
        for m in METHODS:
            print(
                m,
                score(rows, [{"id": r["id"], "answer": r[m]} for r in rows]),
                sum(r["only"] == m for r in rows),
            )
