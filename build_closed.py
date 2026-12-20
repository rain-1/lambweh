"""Assemble the exact closed-term index from the published censuses."""

import csv
import hashlib
import itertools
import json
import struct
import sys
from collections import Counter
from pathlib import Path

import frontier42
import head42
import nf_reduce
import survey
from compare43 import C43, C44, ROOT
from lookup_pages import BLOCK, write_pages

FIRST = {
    42: "d88c2492b0d336d88ca03fb0d4253fa73f10f9b235f2bb1a969d81a446712186",
    43: C43.first,
    44: C44.first,
}
HEAD = {
    42: head42.SHA,
    43: "254c0b90968a4ccec43b4859e2532986042f9401953d29852d2b798cae30daa5",
    44: "ccbf35aba861771acfb059831f26524cc31b06fb3a861c2764193d24dbabfff1",
}
FULL = {42: frontier42.SHA, 43: C43.second, 44: C44.second}
# Expected weak-head negatives, full negatives, and full unknowns.
EXPECTED = {
    42: (542875, 1716327, 0),
    43: (959294, 3161060, 0),
    44: (1864913, 6257584, 1),
}


def rows(name):
    with (ROOT / name).open() as f:
        yield from csv.DictReader(f)


def earlier():
    path = ROOT / "ledger.csv"
    if (
        hashlib.sha256(path.read_bytes()).hexdigest()
        != "131d1e70a5818737af947fb2d3a71db42180c8c25841cad6711daeb024897244"
    ):
        raise ValueError("unrecognized through-41 inventory")
    for r in rows("ledger.csv"):
        if r["status"] not in ("late_halt", "dag", "church"):
            yield int("1" + r["bits"], 2) * 8 + 2


def build(path, n):
    data = {
        m: survey.load(ROOT / f"{m}{n}.json.gz")
        for m in ["head", "full"]
        if m != "full" or n != 42
    }
    extra = json.loads((ROOT / "advance44.json").read_text())
    simple = {r["goal"]: r["result"] for r in rows("frontier42.csv")}
    # These are the exact original-input gaps filled by the later reports.
    finish = {r["input"] for r in rows(f"full{n}-open.csv")} if n > 42 else set()
    remaining = {r["input"] for r in rows("open44.csv")} if n == 44 else set()
    hashes = [hashlib.sha256() for _ in range(3)]
    result = []
    hist = Counter()

    def decide(code, m):
        if code != 1:
            return "diverge" if code else "halt"
        b = f"{i:0{n}b}"
        if m == "full" and n == 42:
            return {"normal": "halt", "diverges": "diverge"}[simple[nf_reduce.goal(b)]]
        goals = survey.goals(b, m)
        if n == 42:
            (g,) = goals
            return head42.check(g, data[m][g])
        answer = survey.combine(goals, data[m])
        if answer == "unknown":
            if m == "full":
                finish.remove(b)
                # All 24 gaps at 43 and 58 of 60 at 44 were proved
                # divergent. One 44-bit input halts, one remains open.
                if n == 44 and "full" in extra.get(b, {}):
                    entry = extra[b][m]
                    if entry["goal"] not in goals:
                        raise ValueError(b)
                    answer = survey.check(m, entry["goal"], entry["proof"])
                    if answer == "halt" and len(goals) != 1:
                        raise ValueError(b)
                    return answer
                return "unknown" if b in remaining else "diverge"
            if n != 44:
                raise ValueError(b)
            entry = extra[b][m]
            if goals != [entry["goal"]]:
                raise ValueError(b)
            return survey.check(m, goals[0], entry["proof"])
        return answer

    with path.open("rb") as stream:
        for line in stream:
            hx, x, y = line.split()
            i = int(hx, 16)
            key = hx + b"\n"
            hashes[0].update(key)
            if x == b"1":
                hashes[1].update(key)
            if y == b"1":
                hashes[2].update(key)
            h = decide(int(x), "head")
            f = decide(int(y), "full")
            status = {
                ("halt", "halt"): 0,
                ("halt", "diverge"): 1,
                ("diverge", "diverge"): 2,
                ("halt", "unknown"): 3,
            }[h, f]
            hist[status] += 1
            if status:
                result.append(((1 << n) + i) * 8 + status)
    print(n, hist, flush=True)
    if finish or [d.hexdigest() for d in hashes] != [FIRST[n], HEAD[n], FULL[n]]:
        raise ValueError("residual coverage")
    if (hist[2], hist[2] + hist[1], hist[3]) != EXPECTED[n]:
        raise ValueError("inconsistent census")
    return sorted(result)


def publish(folder, target):
    # For 42 we also store full status as an independent padding check.
    meta = {"kind": "closed", "last": 44, "first": [], "counts": EXPECTED}
    with write_pages(target, meta) as add:
        for n in range(41, 45):
            entries = sorted(earlier()) if n == 41 else build(folder / f"f{n}", n)
            if n == 41 and len(entries) != 588163:
                raise ValueError("through 41")
            if any(a >> 3 >= b >> 3 for a, b in itertools.pairwise(entries)):
                raise ValueError("duplicate key")
            for j in range(0, len(entries), BLOCK // 8):
                part = entries[j : j + BLOCK // 8]
                meta["first"].append(part[0] >> 3)
                add(struct.pack(f"<{len(part)}Q", *part))
            del entries


if __name__ == "__main__":
    publish(Path(sys.argv[1]), ROOT / "closed.blcdb")
