"""Audit the new wins and try the same policy on archived hard goals."""

import argparse
import csv
import json
from collections import Counter
from multiprocessing import Pool

import blc
import chain_barrier
import flow
import model_flow
import survey
from model_bench import CODES, OUT, ROOT, RUNS, sample


def compare():
    old = {r["bits"]: r for r in sample()}
    with (OUT / "matrix.csv").open() as f:
        data = {r["bits"]: r for r in csv.DictReader(f)}
    assert data.keys() == old.keys()
    covered = {b for b, r in old.items() if "1" in list(r.values())[4:]}
    outside = {
        b
        for b, r in old.items()
        if r["panel"] == "ledger"
        and r["truth"] == "diverge"
        and not r["tag"].isdigit()
        and data[b]["plain"] == "R"
    }
    print("Previously covered", len(covered), "Excluded and false return", len(outside))
    extra = {}
    for name, (ids, k, mode) in RUNS.items():
        wins = {b for b, r in data.items() if r[name] == "1"}
        base = {
            b
            for b, r in data.items()
            if old[b]["alias" if mode else "flow0"] == "1"
            or any(r[f"table{i}"] == "1" for i in ids)
        }
        print(
            name,
            Counter(r[name] for r in data.values()),
            "beyond parents",
            len(wins - base),
            "lost",
            len(base - wins),
            "new",
            len(wins - covered),
            "excluded depth-zero misses",
            len(wins & outside),
        )
        for b in sorted(wins - covered, key=lambda b: (len(b), b)):
            extra.setdefault(b, name)
    print("Beyond all 25", len(extra), Counter(extra.values()))
    return sorted(extra.items(), key=lambda x: (len(x[0]), x[0]))


def audit(item):
    b, name = item
    t = blc.parse(b)
    ids, k, mode = RUNS[name]
    p = model_flow.analyze(t, ids, k, 2000, mode)
    if not p or survey.check("head", b, p) != "diverge":
        raise AssertionError(b)
    old = []
    for depth, forward in [(0, 0), (1, 0), (2, 0), (1, 1)]:
        info = {}
        flow.analyze(t, depth, 60000, forward, diagnostic=info)
        old.append(CODES[info["status"]])
    exclusion = "open"
    for label, boundary, deepen in [
        ("ground", False, False),
        ("boundary", True, False),
        ("extra", True, True),
    ]:
        try:
            if chain_barrier.excludes(t, boundary, 2000, deepen):
                exclusion = label
                break
        except TimeoutError:
            exclusion = "timeout"
            break
    return [b, name, p["work"], p["states"], *old, exclusion]


def hard_goals():
    for path in ["open44.csv", "remaining45.csv", "remaining46.csv"]:
        with (ROOT / path).open() as f:
            for r in csv.DictReader(f):
                b = r["input"]
                for mode in ("head", "full"):
                    if r[mode] == "unknown":
                        yield b, mode, r[mode + "_goal"]
    with (ROOT / "reach" / "deep_full.csv").open() as f:
        for r in csv.DictReader(f):
            yield r["truth"], "full", r["bits"]


def try_goal(job):
    source, mode, b = job
    full = mode == "full"
    t = blc.parse("00" + b)[0] if full else blc.parse(b)
    p = model_flow.search(t, full)
    if p and (source == "halt" or survey.check(mode, b, p) != "diverge"):
        raise ValueError(job)
    return {"source": source, "mode": mode, "goal": b, "proof": p}


def run(j):
    extra = compare()
    with Pool(j) as pool:
        with (OUT / "audit.csv").open("w") as f:
            w = csv.writer(f, lineterminator="\n")
            w.writerow(
                [
                    "bits",
                    "first",
                    "work",
                    "states",
                    "flow0",
                    "flow1",
                    "flow2",
                    "alias",
                    "chain",
                ]
            )
            w.writerows(pool.imap(audit, extra))
        with (OUT / "frontier.jsonl").open("w") as f:
            stats = Counter()
            for r in pool.imap(try_goal, hard_goals()):
                stats[
                    r["mode"],
                    r["source"] if len(r["source"]) < 8 else len(r["source"]),
                    bool(r["proof"]),
                ] += 1
                f.write(json.dumps(r, separators=(",", ":")) + "\n")
            print(stats)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("-j", type=int, default=3)
    run(p.parse_args().j)
