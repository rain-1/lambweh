"""Discover and replay recursive grammars on the post-learning frontier."""

import argparse
import csv
import io
import json
from collections import Counter
from multiprocessing import Pool

import app_grammar
import survey
import trace_grammar
import word_grammar
from learn_bench import ROOT, term

OUT = ROOT / "grammars"


def inputs():
    for n in (44, 45, 46):
        path = (
            ROOT / "open44.csv"
            if n == 44
            else ROOT / "learn_flow" / f"remaining{n}.csv"
        )
        with path.open() as f:
            yield from csv.DictReader(f)


def cases():
    return list(
        dict.fromkeys(
            (m, r[m + "_goal"])
            for r in inputs()
            for m in ("head", "full")
            if r[m] == "unknown"
        )
    )


def job(key):
    mode, b = key
    t = term(mode, b)
    full = mode == "full"
    p = app_grammar.search(t)
    if full and not p:
        p = word_grammar.search(t)
    if not p:
        p = trace_grammar.search(t, full)
    return {"mode": mode, "goal": b, "proof": p, "verdict": survey.check(mode, b, p)}


def run(j):
    OUT.mkdir(exist_ok=True)
    tmp = OUT / "search.tmp"
    with Pool(j, maxtasksperchild=5) as pool, tmp.open("w") as f:
        for r in pool.imap(job, cases()):
            if p := r["proof"]:
                print(
                    r["mode"],
                    r["goal"],
                    p["rule"],
                    p.get("cut"),
                    len(p.get("jumps", [])),
                    flush=True,
                )
            print(json.dumps(r, separators=(",", ":")), file=f, flush=True)
    tmp.replace(OUT / "search.jsonl")


def artifact(name, data, write):
    path = OUT / name
    if write:
        path.write_text(data)
    elif data != path.read_text():
        raise ValueError(name)


def publish(write=False):
    with (OUT / "search.jsonl").open() as f:
        rows = list(map(json.loads, f))
    if [(r["mode"], r["goal"]) for r in rows] != cases():
        raise ValueError("unmatched or incomplete panel")
    wins = {}
    for r in rows:
        mode, b = r["mode"], r["goal"]
        if survey.check(mode, b, r["proof"]) != r["verdict"]:
            raise ValueError(b)
        if r["proof"]:
            wins[mode, b] = r
    print(len(rows), "goals", Counter(r["proof"]["rule"] for r in wins.values()))
    ledger = []
    frontier = {45: [], 46: []}
    for r in inputs():
        s = r["input"]
        n = len(s)
        for m in ("head", "full"):
            if r[m] != "unknown":
                continue
            b = r[m + "_goal"]
            if result := wins.get((m, b)):
                if (
                    survey.goals(s, m) != [b]
                    or survey.check(m, b, result["proof"]) != result["verdict"]
                ):
                    raise ValueError(s)
                ledger.append({"input": s, **result})
                r[m] = result["verdict"]
                r[m + "_goal"] = ""
        if r["head"] == "diverge" and r["full"] != "diverge":
            raise ValueError("missing full proof")
        if r["full"] == "halt" and r["head"] != "halt":
            raise ValueError("missing head proof")
        if n in frontier and "unknown" in (r["head"], r["full"]):
            frontier[n].append(r)
    print(
        "New source verdicts",
        Counter((len(r["input"]), r["mode"], r["verdict"]) for r in ledger),
    )
    artifact("proofs.json", json.dumps(ledger, indent=2) + "\n", write)
    for n, remaining in frontier.items():
        print(
            n, len(remaining), "remaining rows", Counter(r["head"] for r in remaining)
        )
        buf = io.StringIO()
        out = csv.DictWriter(
            buf,
            fieldnames=("input", "head", "full", "head_goal", "full_goal"),
            lineterminator="\n",
        )
        out.writeheader()
        out.writerows(remaining)
        artifact(f"remaining{n}.csv", buf.getvalue(), write)
    return ledger


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", action="store_true")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("-j", type=int, default=3)
    args = parser.parse_args()
    if args.run:
        run(args.j)
    publish(args.write)
