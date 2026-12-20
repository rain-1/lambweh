"""Escalate flow histories on the previously open 44–46-bit goals and replay wins."""

import argparse
import csv
import io
import json
from collections import Counter
from multiprocessing import Pool

import blc
import model_flow
import survey
import tactics
from model_audit import hard_goals
from model_bench import OUT, ROOT


def attempt(job):
    mode, b, variant, budget = job
    full = mode == "full"
    t = blc.parse("00" + b)[0] if full else blc.parse(b)
    for ids, k, m in model_flow.policies():
        if variant == "base":
            if ids != model_flow.ALL:
                continue
            p = tactics.analyze(mode, t, k, budget, m)
        else:
            p = model_flow.analyze(t, ids, k, budget, m, full=full)
        if p:
            if survey.check(mode, b, p) != "diverge":
                raise ValueError(job)
            return job, p
    return job, None


def inputs():
    return [(s, m, g) for s, m, g in hard_goals() if s not in ("halt", "diverge")]


def prior():
    wins = {}
    with (OUT / "frontier.jsonl").open() as f:
        for r in map(json.loads, f):
            if r["proof"] and r["source"] not in ("halt", "diverge"):
                wins[r["mode"], r["goal"]] = r["proof"]
    return wins


def run(j):
    jobs = sorted({(m, g) for _, m, g in inputs()})
    with Pool(j, maxtasksperchild=6) as pool, (OUT / "extended.jsonl").open("w") as f:
        for variant in ["base", "models"]:
            pending = set(jobs)
            for budget in (16000, 60000):
                attempts = [(m, b, variant, budget) for m, b in sorted(pending)]
                for (m, b, _, _), p in pool.imap(attempt, attempts):
                    if p:
                        pending.remove((m, b))
                        print(variant, budget, m, b, flush=True)
                    r = {
                        "mode": m,
                        "goal": b,
                        "variant": variant,
                        "budget": budget,
                        "proof": p,
                    }
                    f.write(json.dumps(r, separators=(",", ":")) + "\n")
                    f.flush()


def publish(write):
    wins = prior()
    simple = {}
    all_keys = {(m, b) for _, m, b in inputs()}
    with (OUT / "extended.jsonl").open() as f:
        for variant in ("base", "models"):
            done = set()
            for budget in (16000, 60000):
                for key in sorted(all_keys - done):
                    r = json.loads(next(f))
                    if (
                        (r["mode"], r["goal"]) != key
                        or r["variant"] != variant
                        or r["budget"] != budget
                    ):
                        raise ValueError("unexpected record")
                    if p := r["proof"]:
                        if survey.check(*key, p) != "diverge":
                            raise ValueError(key)
                        done.add(key)
                        if variant == "base":
                            simple[key] = p
                        else:
                            wins.setdefault(key, p)
                print(variant, budget, "total by goal", Counter(m for m, _ in done))
            if variant == "base":
                base = set(done)

        if next(f, None):
            raise ValueError("unexpected trailing data")
    print(
        "Both",
        len(done & base),
        "only combined",
        len(done - base),
        "only base",
        len(base - done),
    )
    for k, p in simple.items():
        wins.setdefault(k, p)
    records = []
    for source, mode, b in inputs():
        if p := wins.get((mode, b)):
            if (
                survey.goals(source, mode) != [b]
                or survey.check(mode, b, p) != "diverge"
            ):
                raise ValueError(source)
            records.append({"input": source, "mode": mode, "goal": b, "proof": p})
    print("New proofs", Counter((len(r["input"]), r["mode"]) for r in records))
    path = OUT / "proofs.json"
    if write:
        path.write_text(json.dumps(records, indent=2) + "\n")
    elif records != json.loads(path.read_text()):
        raise ValueError("ledger changed")
    for n in (45, 46):
        with (ROOT / f"remaining{n}.csv").open() as f:
            old = list(csv.DictReader(f))
        buf = io.StringIO()
        writer = csv.DictWriter(buf, fieldnames=old[0], lineterminator="\n")
        writer.writeheader()
        resolved = {(r["input"], r["mode"]) for r in records}
        for row in old:
            b = row["input"]
            if (b, "full") in resolved or (b, "head") in resolved:
                continue
            writer.writerow(row)
        path = OUT / f"remaining{n}.csv"
        if write:
            path.write_text(buf.getvalue())
        elif path.read_text() != buf.getvalue():
            raise ValueError("frontier changed")
    return records


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("-j", type=int, default=3)
    p.add_argument("--run", action="store_true")
    p.add_argument("--write", action="store_true")
    args = p.parse_args()
    if args.run:
        run(args.j)
    publish(args.write)
