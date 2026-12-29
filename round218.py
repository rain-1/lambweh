"""Reconcile the open full-normalization questions in note 214. See note 218."""
import csv
from collections import Counter
import io
from pathlib import Path
import sys

import blc
import six46
import eleven46
import word_pump

RESULTS = Path(__file__).parent / "results"
SIX = "0100010110101000011000000110000111110011110110"


def check(ok):
    if not ok:
        raise ValueError("inconsistent evidence")


def emit(name, data, write):
    path = RESULTS / "round218" / (name + ".csv")
    buf = io.StringIO()
    w = csv.DictWriter(buf, data[0].keys(), lineterminator="\n")
    w.writeheader()
    w.writerows(data)
    if write:
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(buf.getvalue().encode())
    elif path.read_bytes() != buf.getvalue().encode():
        raise ValueError(f"{name} mismatch")


def replay(write=False):
    seen = set()
    merged = []
    for bits, expected in [(46, 12), (49, 625)]:
        with (RESULTS / "round214" / f"remaining{bits}.csv").open() as fp:
            batch = list(csv.DictReader(fp))
        check(len(batch) == expected)
        for r in batch:
            src = r["input"]
            check(len(src) == bits and src not in seen and blc.encode(blc.parse(src)) == src)
            seen.add(src)
            check(r["full"] == "unknown" and not r["proof"] and r["head"] in ("unknown", "halt"))
            r["head_before"] = r["head"]
            proofs = []
            if src == SIX:
                check(r["specialist"] == "6" and r["row"] == "21")
            if six46.decide(src) == "diverge":
                proofs.append("215")
            grade = eleven46.decide(src)
            law = word_pump.decide(src)
            if grade:
                proofs.append("216/" + grade)
            if law:
                proofs.append("217/" + law["base"] + "/" + str(law["n"]))
            if law or grade == "head":
                check(r["head"] == "unknown")
                r["head"] = "diverge"
            if proofs:
                r["full"] = "diverge"
                r["proof"] = ";".join(proofs)
        left = [r for r in batch if not r["proof"]]
        print(bits, Counter((r["head"], r["full"]) for r in batch))
        print("new", [r["specialist"] or r["row"] for r in batch if r["proof"]])
        print("remaining", len(left), flush=True)
        emit("remaining" + str(bits), left, write)
        merged.extend(batch)
    check(SIX in seen)
    emit("ledger", merged, write)


if __name__ == "__main__":
    replay(sys.argv[1:] == ["--write"])
