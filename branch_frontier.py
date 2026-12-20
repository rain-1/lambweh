"""Run and replay the post-grammar 45/46 frontier. See notes 98 to 101."""

import argparse
import csv
import io
import json
from collections import Counter
from pathlib import Path

import branch_words
import call_table
import survey
from learn_bench import term

ROOT = Path(__file__).parent / "results"
OUT = ROOT / "branches"


def decide(mode, b):
    t = term(mode, b)
    if mode == "head":
        return call_table.search(t, True)
    return branch_words.search(t) or call_table.search(t)


def run(write=False):
    if write:
        OUT.mkdir(exist_ok=True)

    def artifact(name, data):
        path = OUT / name
        if write:
            path.write_text(data)
        elif path.read_text() != data:
            raise ValueError(name)

    ledger = []
    for n in (45, 46):
        with (ROOT / "grammars" / f"remaining{n}.csv").open() as f:
            src = csv.DictReader(f)
            rows = list(src)
        buf = io.StringIO()
        out = csv.DictWriter(buf, fieldnames=src.fieldnames, lineterminator="\n")
        out.writeheader()
        for i, r in enumerate(rows, 1):
            s = r["input"]
            for mode in ("head", "full"):
                if r[mode] != "unknown":
                    continue
                b = r[mode + "_goal"]
                if survey.goals(s, mode) != [b]:
                    raise ValueError(s)
                if mode == "full" and r["head"] == "diverge":
                    # The same closed goal is demanded under both conventions.
                    if ledger[-1]["goal"] != b or ledger[-1]["input"] != s:
                        raise ValueError(s)
                    proof = ledger[-1]["proof"]
                else:
                    proof = decide(mode, b)
                if not proof:
                    continue
                verdict = survey.check(mode, b, proof)
                ledger.append(
                    dict(
                        input=s, row=i, mode=mode, goal=b, proof=proof, verdict=verdict
                    )
                )
                print(n, i, mode, verdict, proof["rule"])
                r[mode] = verdict
                r[mode + "_goal"] = ""
            if r["head"] == "diverge" and r["full"] != "diverge":
                raise ValueError(s)
            if r["full"] == "halt" and r["head"] != "halt":
                raise ValueError(s)
            if "unknown" in (r["head"], r["full"]):
                out.writerow(r)
        print(
            n,
            *(sum(r[m] == "unknown" for r in rows) for m in ("head", "full")),
            "open (head, full) in panel",
        )
        artifact(f"remaining{n}.csv", buf.getvalue())
    artifact("proofs.json", json.dumps(ledger, indent=2) + "\n")
    return ledger


def cross_check():
    import blc
    import lookup

    counts = Counter()
    with lookup.Index(church=None) as db:
        for n in range(4, 28):
            for t in blc.generate("bits", n):
                bits = blc.encode(t)
                expected = db._closed(bits)
                for head, want in zip((True, False), expected):
                    proof = call_table.search(t, head, 500)
                    if proof:
                        if survey.verdict(proof) != want:
                            raise ValueError(bits, proof, want)
                        counts[proof["rule"]] += 1
                    else:
                        counts["inconclusive"] += 1
    print(counts)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--write", action="store_true")
    cli.add_argument("--cross-check", action="store_true")
    args = cli.parse_args()
    run(args.write)
    if args.cross_check:
        cross_check()
