"""Rediscover proofs for the open goals from note 20 and record method overlap."""

import argparse
import csv
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import survey
import tactics
from blc import parse


def solve(job):
    mode, b = job
    t = parse("00" + b)[0] if mode == "full" else parse(b)
    answers = [p for p in tactics.frontier(mode, t) if p]
    if mode == "full" and not answers and (p := tactics.deep_stack(t)):
        answers.append(p)
    outcomes = {survey.check(mode, b, p) for p in answers}
    if len(outcomes) > 1:
        raise ValueError((mode, b, outcomes))
    return answers


def advance(mode, root, out, workers):
    name = mode + "43"
    data = survey.load(root / (name + "-initial.json.gz"))
    with (root / (name + "-initial-open.csv")).open() as f:
        rows = list(csv.DictReader(f))
    goals = sorted(b for b, p in data.items() if p is None)
    if goals != sorted(r["goal"] for r in rows):
        raise ValueError("expected one row per open goal")
    with ProcessPoolExecutor(
        max_workers=workers, initializer=tactics.limit_worker
    ) as pool:
        found = dict(
            zip(goals, pool.map(solve, [(mode, b) for b in goals]), strict=True)
        )
    fields = ["input", "goal", "outcome", "rule", "lemma", "also"]
    with (out / (name + "-progress.csv")).open("w", newline="") as stream:
        w = csv.DictWriter(stream, fields, lineterminator="\n")
        w.writeheader()
        for row in rows:
            b = row["goal"]
            if survey.goals(row["input"], mode) != [b]:
                raise ValueError("expected a single goal")
            choices = found[b]
            p = data[b] = choices[0] if choices else None
            w.writerow(
                dict(
                    row,
                    outcome=survey.verdict(p),
                    rule=(p or {}).get("rule"),
                    lemma=(p or {}).get("lemma"),
                    also=" ".join(q["rule"] for q in choices[1:]),
                )
            )
    survey.save(out / (name + ".json.gz"), data)
    survey.write_open(
        out / (name + "-open.csv"), {r["input"]: [r["goal"]] for r in rows}, data
    )
    print(
        mode,
        Counter(survey.verdict(data[b]) for b in goals),
        Counter(data[b]["rule"] for b in goals if data[b]),
        flush=True,
    )


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("output", type=Path)
    cli.add_argument("-j", type=int, default=5)
    args = cli.parse_args()
    args.output.mkdir(exist_ok=True)
    for mode in ("head", "full"):
        advance(mode, Path(__file__).parent / "results", args.output, args.j)


if __name__ == "__main__":
    main()
