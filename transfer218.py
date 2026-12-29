"""Out-of-panel test of the three proofs from 46 bits. See note 218."""
from collections import Counter
import csv
from multiprocessing import Pool
from pathlib import Path
import sys

from round218 import RESULTS, check, emit
import blc
import six46
import eleven46
import word_pump


def test(src):
    check(blc.encode(blc.parse(src)) == src)
    proofs = []
    # A closed suffix under unused outer lambdas suffices for the full question.
    t = src
    while True:
        try:
            blc.parse(t)
        except ValueError:
            break
        suffix = "" if src == t else "/pad" + str((len(src)-len(t))//2)
        if six46.decide(t) == "diverge":
            proofs.append("215"+suffix)
        if word_pump.decide(t):
            proofs.append("217"+suffix)
        if not t.startswith("00"):
            break
        t = t[2:]
    grade = eleven46.decide(src)
    if grade:
        proofs.append("216/" + grade)
    return ";".join(proofs)


def run(workers, write=False):
    with (RESULTS / "archive47/decisions.csv").open() as fp:
        earlier = {r["input"] for r in csv.DictReader(fp)}
    data = []
    with Pool(workers) as pool:
        for n, count in [(47, 447), (48, 1023), (50, 4497)]:
            with (RESULTS / f"rankings/remaining{n}.csv").open() as fp:
                rows = [(i, r) for i, r in enumerate(csv.DictReader(fp), 1)
                        if r["full"] == "unknown" and r["input"] not in earlier]
            check(len(rows) == len(set(r["input"] for i, r in rows)) == count)
            results = pool.imap(test, (r["input"] for i, r in rows), chunksize=4)
            wins = Counter()
            for (i, r), proof in zip(rows, results):
                src = r["input"]
                check(len(src) == n and r["head"] in ("unknown", "halt"))
                if not proof:
                    continue
                head = r["head"]
                if {"217", "216/head"}.intersection(proof.split(";")):
                    check(head == "unknown")
                    head = "diverge"
                wins[proof] += 1
                data.append(dict(input=src, bits=n, rankings_row=i, head_before=r["head"],
                                 head=head, full="diverge", proof=proof))
            print(n, count, sum(wins.values()), wins, flush=True)
    emit("transfer", data, write)


if __name__ == "__main__":
    run(int(sys.argv[1]) if len(sys.argv)>1 else 1, "--write" in sys.argv)
