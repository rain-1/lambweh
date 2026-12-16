"""Run the full enumeration replay separately from checking follow-up proofs.

Use a fresh scan in a trusted directory. The intermediate file is not a proof.
"""

import csv
import json
import sys
from collections import Counter
from multiprocessing import Pool

from blc import count, parse
from verify import check_terms, check_totals, scan


def order(n):
    sizes = range(4, n - 5)
    first = [i for i in dict.fromkeys([4, n - 6, 6, n - 8]) if i in sizes]
    return first + [i for i in sizes if i not in first]


def start(n, stream):
    with Pool(6) as pool:
        for c, u, r in pool.imap(scan, [({"n": n}, i) for i in order(n)]):
            print(json.dumps([c, sorted(u), r]), file=stream, flush=True)


def recheck(job):
    row, u = job
    _, keys, checked = check_terms(row, map(parse, u))
    assert sorted(keys) == u
    return checked


def finish(row, stream, ledger):
    n = row["n"]
    assert row["zero_steps"] == count("bits", n - 2, 1)
    classes = Counter(halt=row["zero_steps"])
    all_keys = set()
    ledger.writerow(["length", "bits", "status", "steps", "start", "growth"])
    for i, line in zip(order(n), stream, strict=True):
        c, u, records = json.loads(line)
        assert sum(c.values()) == count("bits", i) * count("bits", n - 2 - i)
        classes.update(c)
        assert all_keys.isdisjoint(u)
        all_keys.update(u)
        assert sorted(r[1] for r in records if r[2] == "unknown") == u
        assert len(records) == sum(c.values()) - c.get("halt", 0)
        ledger.writerows(r for r in records if r[2] != "unknown")
    keys = sorted(all_keys)
    with Pool(7) as pool:
        jobs = ((row, keys[j : j + 64]) for j in range(0, len(keys), 64))
        for checked in pool.imap(recheck, jobs):
            ledger.writerows(checked)
    check_totals(row, classes, all_keys)


if __name__ == "__main__":
    if sys.argv[1] == "scan":
        start(int(sys.argv[2]), sys.stdout)
    else:
        with (
            open(sys.argv[1]) as source,
            open(sys.argv[2]) as stream,
            open(sys.argv[3], "w") as dest,
        ):
            finish(json.load(source), stream, csv.writer(dest))
