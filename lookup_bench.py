"""Check the index against the ledger, and time random and repeated reads."""

import csv
import json
import random
import sys
from collections import Counter
from pathlib import Path
from time import process_time_ns

import blc
import chain
from lookup import ROOT, Index


def unrank(n, r, k=0):
    if n <= k + 1:
        if not r:
            return "1" * (n - 1) + "0"
        r -= 1
    m = blc.count("bits", n - 2, k + 1)
    if r < m:
        return "00" + unrank(n - 2, r, k + 1)
    r -= m
    for i in range(2, n - 3):
        j = n - 2 - i
        a, b = blc.count("bits", i, k), blc.count("bits", j, k)
        if r < a * b:
            x, y = divmod(r, b)
            return "01" + unrank(i, x, k) + unrank(j, y, k)
        r -= a * b
    raise ValueError((n, r, k))


def report(church):
    rng = random.Random(741)
    cohort = [rng.randrange(blc.count("bits", 44)) for _ in range(20000)]
    terms = [unrank(44, i) for i in cohort]
    results = {}
    with Index() as db:
        if not db.church:
            raise ValueError("build the companion first")
        for task, group in [("random", terms), ("repeat", terms[:32] * 625)]:
            for fn in ["closed", "both"]:
                start = process_time_ns()
                if fn == "closed":
                    answers = [db._closed(b) for b in group]
                else:
                    answers = [db.lookup(b) for b in group]
                results[task + "_" + fn + "_us"] = round(
                    (process_time_ns() - start) / len(group) / 1000, 2
                )
                if (
                    fn == "both"
                    and task == "random"
                    and cohort != [a["rank"] for a in answers]
                ):
                    raise ValueError("rank mismatch")
        rules = Counter()
        for n in range(41, 45):
            folder = church / "results" / str(n)
            with (folder / "labels.csv").open() as f:
                for r in csv.DictReader(f):
                    if r["proof"] != "by-rank":
                        rules[r["proof"]] += int(r["programs"])
            if (folder / "by_rank.csv").exists():
                with (folder / "by_rank.csv").open() as f:
                    for r in csv.DictReader(f):
                        rules[r["proof"]] += 1
                        b = unrank(n, int(r["rank"]))
                        row = db.lookup(b)
                        if (row["always"], row["rule"]) != (r["always"], r["proof"]):
                            raise ValueError(b)
        if rules.total() != 3109043653:
            raise ValueError(rules.total())
        results["church_41_44"] = dict(rules.most_common())
        with (church / "results/round18.csv").open() as f:
            for r in csv.DictReader(f):
                if db.lookup(r["source"])["always"] != "no":
                    raise ValueError(r)
        # Compare new uniform-tail deductions against the domain corpus.
        tail = Counter()
        with (church / "results/32/domains.csv").open() as f:
            for r in csv.DictReader(f):
                t = blc.parse(r["program"])
                flags = chain.church_tail(t)
                if flags[-1]:
                    tail[r["domain"]] += 1
                    if r["domain"] in ("total", "cofinite"):
                        raise ValueError(r)
                    if r["domain"] == "finite" and int(r["cutoff_or_holes"]) > 2:
                        raise ValueError(r)
        results["tail_through32"] = dict(tail)
        print(results["tail_through32"])
        print(rules.most_common(10))
    return results


if __name__ == "__main__":
    data = report(Path(sys.argv[1]))
    (ROOT / "results/lookup-bench.json").write_text(json.dumps(data, indent=2) + "\n")
    print(list(data.items())[:4])
