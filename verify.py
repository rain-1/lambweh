"""Cross-check the bit census using whole-tree reduction for halting times."""

import csv
import json
import sys
from collections import Counter

import alias_flow
import flow
import patterns
from blc import count, encode, generate, parse, run
from induction import search
from refine import beta, prove
from resolve import ledger_cost, valid
from retry import krivine


def step(t):
    f, a = t
    return beta(f[0], a) if len(f) == 1 else (step(f), a)


def scan(job):
    from lengths import applications

    row, left = job
    n = row["n"]
    terms = generate("bits", n) if left is None else applications(n, left)
    return check_terms(row, terms)


def check_terms(row, terms):
    n = row["n"]
    classes = Counter()
    unknown = set()
    records = []
    for t in terms:
        r = run(t)
        if r.status == "halt":
            for _ in range(r.steps):
                assert len(t) == 2
                t = step(t)
            assert len(t) == 1
        elif r.status not in ("loop", "pump"):
            bits = encode(t)
            r = prove(bits)
            if r.status == "unknown":
                unknown.add(bits)
        if r.status != "halt":
            bits = encode(t)
            status = r.status
            steps = r.steps if status not in ("demand", "unknown") else ""
            if bits in row.get("late_halts", {}):
                status = "late_halt"
                steps = row["late_halts"][bits]
            if bits in row.get("induction", {}):
                proof = search(bits)
                assert proof == row["induction"][bits]
                status = proof["rule"]
            for name, module in [
                ("patterns", patterns),
                ("flow", flow),
                ("alias", alias_flow),
            ]:
                if bits in row.get(name, {}):
                    proof = module.check(bits)
                    assert json.loads(json.dumps(proof)) == row[name][bits]
                    status = name + "_" + proof["rule"] if name != "flow" else "flow"
            if bits in row.get("certificates", {}):
                proof = row["certificates"][bits]
                assert valid(bits, proof)
                status = proof["rule"]
                steps = ledger_cost(proof)
            records.append(
                [n, bits, status, steps, r.start if r.start >= 0 else "", r.growth]
            )
        classes[r.status] += 1
    return classes, unknown, records


def verify(row, ledger):
    from multiprocessing import Pool

    n = row["n"]
    if "zero_steps" in row:
        assert row["zero_steps"] == count("bits", n - 2, 1)
        classes = Counter(halt=row["zero_steps"])
        unknown = set()
        with Pool(6) as pool:
            for stats, keys, records in pool.imap(
                scan, [(row, i) for i in range(4, n - 5)]
            ):
                classes.update(stats)
                unknown.update(keys)
                ledger.writerows(records)
    else:
        classes, unknown, records = scan((row, None))
        ledger.writerows(records)
    check_totals(row, classes, unknown)


def check_totals(row, classes, unknown):
    n = row["n"]
    assert classes.total() == row["total"] == count("bits", n)
    late = row.get("late_halts", {})
    claimed = set(row["unknown"])
    for name in (
        "late_halts",
        "induction",
        "patterns",
        "flow",
        "alias",
        "certificates",
    ):
        assert claimed.isdisjoint(row.get(name, {}))
        claimed.update(row.get(name, {}))
    assert unknown == claimed
    for bits, steps in late.items():
        t = parse(bits)
        assert krivine(t) == steps
        for _ in range(steps):
            assert len(t) == 2
            t = step(t)
        assert len(t) == 1
    for key in ("halt", "pump", "loop"):
        assert classes.pop(key, 0) == row["counts"].get(key, 0)
    assert classes == Counter(row["refinement"])
    print("verified", n, flush=True)


if __name__ == "__main__":
    with open(sys.argv[1]) as source, open(sys.argv[2], "w") as out:
        ledger = csv.writer(out)
        ledger.writerow(["length", "bits", "status", "steps", "start", "growth"])
        for line in source:
            verify(json.loads(line), ledger)
