"""Audit coverage and stage counts in the published result files."""

import csv
import json
from collections import Counter
from pathlib import Path

from blc import count, parse
from finish import report
from resolve import ledger_cost, valid


def depth(t):
    if isinstance(t, int):
        return 0
    return 1 + max(map(depth, t))


def audit(row):
    mode, n = row["mode"], row["n"]
    assert count(mode, n) == row["total"] == sum(row["counts"].values())
    first = sum(row["counts"].get(k, 0) for k in ("halt", "loop", "pump"))
    assert first + sum(row["refinement"].values()) == row["total"]
    residual = set(row["unknown"])
    assert len(residual) == len(row["unknown"])
    for field in (
        "induction",
        "flow",
        "patterns",
        "late_halts",
        "cached",
        "alias",
        "certificates",
    ):
        data = row.get(field, {})
        assert residual.isdisjoint(data)
        residual.update(data)
    assert len(residual) == row["refinement"].get("unknown", 0)
    for bits, proof in row.get("certificates", {}).items():
        if not valid(bits, proof):
            raise ValueError(bits)
    for bits in residual:
        t = parse(bits)
        assert len(bits) == n if mode == "bits" else depth(t) <= n


def audit_ledger(rows, path):
    # The ledger omits direct halts. Compare proof methods and late costs.
    expected = Counter()
    exact = {}
    for r in rows:
        n = r["n"]
        for name in ("pump", "loop"):
            expected[n, name] += r["counts"].get(name, 0)
        for name, v in r["refinement"].items():
            if name != "unknown":
                expected[n, name] += v
        for bits, v in r.get("late_halts", {}).items():
            exact[bits] = ("late_halt", v)
        for field in ("induction", "patterns", "flow", "alias", "certificates"):
            for bits, p in r.get(field, {}).items():
                prefix = field + "_" if field in ("patterns", "alias") else ""
                exact[bits] = (
                    prefix + p["rule"],
                    ledger_cost(p) if field == "certificates" else None,
                )
        for bits in r["unknown"]:
            exact[bits] = ("unknown", None)
    seen = set()
    with path.open() as source:
        for line in csv.DictReader(source):
            bits = line["bits"]
            assert bits not in seen and len(bits) == int(line["length"])
            seen.add(bits)
            if bits in exact:
                rule, steps = exact.pop(bits)
                assert line["status"] == rule
                if steps is not None:
                    assert line["steps"] == str(steps)
            else:
                expected[len(bits), line["status"]] -= 1
    assert not exact and not any(expected.values())
    print("ledger rows checked", len(seen))


if __name__ == "__main__":
    root = Path("results")
    rows = list(map(json.loads, (root / "bits.jsonl").read_text().splitlines()))
    assert [r["n"] for r in rows] == list(range(4, 42))
    audit_ledger(rows, root / "ledger.csv")
    rows.extend(json.loads((root / f"depth{n}.jsonl").read_text()) for n in (4, 5))
    for r in rows:
        audit(r)
    report(rows)
    d = rows[-1]
    for field in ("patterns", "induction", "flow", "alias"):
        print(field, Counter(x["rule"] for x in d[field].values()))
