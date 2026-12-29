"""Reduce the candidate list at 45 and 46 bits. See note 197."""
from collections import Counter
import csv
import gzip
import hashlib
import json
from multiprocessing import Pool
from pathlib import Path
import sys

from blc import encode, parse
from nf_reduce import goals
from normal_size import Limit
from weighted_size import weighted
from tactics import guarded_powers
import beta_types
import call_table
import return_bounds
from algebra import free

ARCHIVE = Path("results/sweep")
FAIL = (RecursionError, OverflowError, Limit)
B43 = "0100011010000110000101100000011100111010110"
B44 = "01000101011010101000010110000001110011101010"


def first(bits):
    t = parse("00" + bits)
    if bits in (B43, B44):
        return "leader"
    # Pad the closed goal to length 43 or 44 by adding unused lambdas.
    if len(bits) + 2 * bool(free(t[0])) <= 44:
        if bits == "01000110100001100110000111000000111100111010":
            raise ValueError("44-A is not a classified normalizer")
        return "short"
    p = call_table.search(t[0], False, 3000)
    if p and p["rule"] == "finite_calls":
        return "calls"
    if return_bounds.exact(return_bounds.hoist(t), limit=12000):
        return "hoist"
    if not free(t[0]) and return_bounds.exact(return_bounds.hoist(t[0]), limit=12000):
        return "hoist"


def small(bits):
    if hit := first(bits):
        return hit
    t = parse("00" + bits)
    try:
        if weighted(t, limit=900, weights=2500).bits.bit_length() <= 100000:
            return "weighted"
    except FAIL:
        pass
    try:
        p = guarded_powers(t[0])
        if p and p["height"] <= 1000:
            return "powers"
    except FAIL:
        pass
    try:
        if beta_types.search(t):
            return "typed"
        p = call_table.search(t[0], False, 90000)
        if p and p["rule"] == "finite_calls":
            return "calls"
    except FAIL:
        pass
    return "unpriced"


def read(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def later_answers(n):
    """Join the published post-sweep decisions. No inference from absence."""
    root = ARCHIVE.parent
    rows = {r["input"]: r for r in read(ARCHIVE / f"open{n}.csv")
            if r["full"] == "unknown"}
    decisions = {}

    def record(b, v):
        if b in rows and (v not in {"halt", "diverge"} or decisions.setdefault(b, v) != v):
            raise ValueError(("conflict", b, v))

    for b in json.loads((ARCHIVE / f"graph{n}.json").read_text()):
        record(b, "diverge")
    thin = root / "thin"
    proofs, head_no = {}, set()
    for name in ("thin", "develop", "intensive", "lazy", "deep"):
        for j in range(45, 47 if name == "intensive" else 51):
            path = thin / f"{name}{j}.txt"
            for m, g, v, _ in map(str.split, path.read_text().splitlines()):
                if name in {"lazy", "deep"}:
                    v = "diverge"
                if m == "head" and v == "diverge":
                    head_no.add(g)
                if m == "full" or v == "diverge":
                    if proofs.setdefault(g, v) != v:
                        raise ValueError(g)
    for m, g, *_ in map(str.split, (thin / "pairs.txt").read_text().splitlines()):
        if m == "head":
            head_no.add(g)
        if proofs.setdefault(g, "diverge") != "diverge":
            raise ValueError(g)
    for b, r in rows.items():
        if r["full_goal"] in proofs:
            record(b, proofs[r["full_goal"]])
        if r["head_goal"] in head_no:
            record(b, "diverge")
    for line in (thin / f"eta{n}.txt").read_text().splitlines():
        b, m, v, *_ = line.split()
        if m == "full":
            record(b, v)

    def verify(path):
        pending = {r["input"] for r in read(path) if r["full"] == "unknown"}
        if pending != rows.keys() - decisions.keys():
            raise ValueError((path, sorted(pending ^ (rows.keys() - decisions.keys()))[:5]))

    verify(thin / f"remaining{n}.csv")
    later = ("reconcile46",) if n < 47 else ("source", "extended", "extended/combined", "rankings")
    for folder in ("swarm", "intersections", "ranks", "compressed", "parameterized",
                   "unbounded", "width", "halting", *later):
        path = root / folder / ("intermediate.csv" if folder == "reconcile46" else "decisions.csv")
        for r in read(path):
            if r["mode"] == "full" or r["verdict"] == "diverge":
                record(r["input"], r["verdict"])
    verify(root / "rankings" / f"remaining{n}.csv")
    if n == 45:
        record("010001100110100001100000011110000101110101110", "diverge")  # 189
        record("010001101000010110000001111001111000111000110", "diverge")  # 184
        if rows.keys() - decisions.keys() != {"010001101000011001011000000001111100111101010"}:
            raise ValueError("45-C")
    elif n == 46:
        for r in read(root / "reconcile46/ledger.csv"):
            if r["full"] != "unknown":
                record(r["input"], r["full"])
        verify(root / "reconcile46/full46.csv")
    print(n, "after sweep", Counter(decisions.values()), file=sys.stderr)
    return {b for b, v in decisions.items() if v == "halt"}


def positive_sets(n):
    # Positive contributions to the archived reconciliation, as in lookup.Index.
    if n in (47, 48, 50):
        # No positive transfers at these lengths, checked against totals in load().
        return set(), later_answers(n)
    results = ARCHIVE.parent
    old = {r["input"] for r in read(results / f"remaining{n}.csv") if r["full"] == "halt"}
    old.update(r["input"] for r in read(results / "iterate-proofs.csv"))
    for name in ("grammars", "branches", "fans", "stacks", "towers",
                 "arguments", "returns", "composition", "optional"):
        for r in json.loads((results / name / "proofs.json").read_text()):
            if r["mode"] == "full" and r["verdict"] == "halt":
                old.add(r["input"])
    return old, later_answers(n)


def load(n):
    old, later = positive_sets(n)
    data = json.loads((ARCHIVE / f"summary{n}.json").read_text())
    stats = data["full"]
    raw = gzip.decompress((ARCHIVE / f"full{n}.hex.gz").read_bytes())
    if hashlib.sha256(raw).hexdigest() != stats["sources_sha256"]:
        raise ValueError(n)
    rows = {}
    counts = Counter()
    for line in raw.decode().splitlines():
        word, v = line.split()
        b = format(int(word, 16), f"0{n}b")
        counts[v] += 1
        if v == "halt" or b in old or b in later:
            if v == "diverge":
                raise ValueError(b)
            if v == "unknown":
                v = "transfer" if b in old else "later"
            gs = tuple(map(encode, goals(parse(b))))
            if not gs or b in rows or len(b) != n:
                raise ValueError(b)
            rows[b] = v, gs
    if counts != stats["independent"]:
        raise ValueError(counts)
    if not later <= rows.keys() or any(rows[b][0] != "later" for b in later):
        raise ValueError("later records do not match sweep")
    early = data["total"] - data["residual"] + data["full_counts"][0]
    if early + len(rows) - len(later) != stats["total"]["halt"]:
        raise ValueError("unaccounted positives")
    if early + len(rows) != {45: 2921437280, 46: 5473058886,
                             47: 10231985479, 48: 19198738323, 50: 67618482988}[n]:
        raise ValueError("unexpected total")
    print(n, early, Counter(v for v, _ in rows.values()), file=sys.stderr)
    return rows


def main():
    sys.setrecursionlimit(20000)
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow(["bits", "input", "positive", "exceptional_goal"])
    for n in (45, 46):
        rows = load(n)
        tasks = sorted({g for v, gs in rows.values() for g in gs})
        print(n, len(rows), len(tasks), file=sys.stderr, flush=True)
        with Pool(2, maxtasksperchild=80) as pool:
            result = dict(zip(tasks, pool.imap(small, tasks, chunksize=16), strict=True))
        print(n, Counter(result.values()), file=sys.stderr, flush=True)
        tally = Counter()
        for b, (v, gs) in rows.items():
            missing = [g for g in gs if result[g] in ("leader", "unpriced")]
            tally[v, bool(missing)] += 1
            if missing:
                if len(gs) != 1:
                    raise ValueError(("exceptional sibling", b))
                out.writerow([n, b, v, missing[0]])
        print(n, tally, file=sys.stderr, flush=True)
        sys.stdout.flush()


if __name__ == "__main__":
    main()
