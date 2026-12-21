"""Build the optional 45–50 bit lookup from published ledgers. See note 142."""

import csv
import gzip
import hashlib
import json
import struct
import subprocess
import tempfile
from pathlib import Path

import blc
import eta_transfer
import lookup
import sweep_graph
import thin
from lookup50 import DATABASE, MODES, ROOT, VALUE, fingerprint
from lookup_pages import BLOCK, write_pages

SWEEP = ROOT / "results/sweep"
THIN = ROOT / "results/thin"


def read(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def upgrades(n, stats, db, proofs, pairs):
    """Match post-graph recipes to the original open questions, by mode."""
    rows = read(SWEEP / f"open{n}.csv")
    by_bits = {r["input"]: r for r in rows}
    if len(rows) != stats["open_rows"] or len(rows) != len(by_bits):
        raise ValueError("open row count")
    wanted = {
        m: {int(r["input"], 2): r for r in rows if r[m] == "unknown"} for m in MODES
    }
    for m in MODES:
        if len(wanted[m]) != stats[m]["total"]["unknown"]:
            raise ValueError(("open count", m))
    for b, cert in json.loads((SWEEP / f"graph{n}.json").read_text()).items():
        _, head = sweep_graph.verify(b, cert)
        for m in MODES if head else ["full"]:
            r = by_bits[b]
            if r[m] == "halt":
                raise ValueError(("graph conflict", b, m))
            r[m] = "diverge"
            r[m + "_goal"] = ""
    pending = thin.update(rows, proofs)
    evidence = []
    pending = eta_transfer.finish(pending, db, evidence, [])
    if [" ".join(map(str, e)) for e in evidence] != (
        THIN / f"eta{n}.txt"
    ).read_text().splitlines():
        raise ValueError(("eta", n))
    pending = thin.update(pending, pairs)
    if pending != read(THIN / f"remaining{n}.csv"):
        raise ValueError(("frontier", n))
    return {m: {x: VALUE.index(r[m]) for x, r in wanted[m].items()} for m in MODES}


def make_pages(add, meta, n, m, stats, upgrade):
    digest = hashlib.sha256()
    base = (2 + MODES.index(m)) << n
    counts = [0, 0, 0]
    codes = {v.encode(): i for i, v in enumerate(VALUE)}
    last = -1
    page = []

    def flush():
        meta["first"].append(page[0] >> 3)
        add(struct.pack(f"<{len(page)}Q", *page))
        page.clear()

    with gzip.open(SWEEP / f"{m}{n}.hex.gz") as f:
        for line in f:
            digest.update(line)
            b, v = line.split()
            x = int(b, 16)
            if not last < x < (1 << n):
                raise ValueError("invalid or duplicate key")
            last = x
            code = codes[v]
            counts[code] += 1
            if not code and (changed := upgrade.pop(x, None)) is not None:
                code = changed | 4
            page.append(((base + x) << 3) | code)
            if len(page) == BLOCK // 8:
                flush()
    if page:
        flush()
    if (
        upgrade
        or digest.hexdigest() != stats["sources_sha256"]
        or any(
            stats["independent"].get(label, 0) != counts[i]
            for i, label in enumerate(VALUE)
        )
    ):
        raise ValueError(("inconsistent ledger", n, m))
    return sum(counts)


def build():
    DATABASE.parent.mkdir(exist_ok=True, parents=True)
    tag = fingerprint()
    with tempfile.TemporaryDirectory(dir=DATABASE.parent) as tmp:
        lib = Path(tmp) / "lookup50.so"
        subprocess.run(
            [
                "g++",
                "-std=c++17",
                "-O3",
                "-shared",
                "-fPIC",
                "-fopenmp",
                ROOT / "lookup50.cc",
                "-o",
                lib,
            ],
            check=True,
        )
        lib.replace(DATABASE.with_name(f"lookup50-{tag}.so"))
    meta = {"kind": "sweep50", "native": tag, "first": [], "counts": {}}
    proofs = eta_transfer.pool(THIN)
    pairs = {
        (m, b): ("diverge", "pairs")
        for m, b, *_ in map(str.split, (THIN / "pairs.txt").read_text().splitlines())
    }
    with lookup.Index(church=None) as db, write_pages(DATABASE, meta) as add:
        for n in range(45, 51):
            stats = json.loads((SWEEP / f"summary{n}.json").read_text())
            if stats["total"] != blc.count("bits", n):
                raise ValueError("wrong grammar count")
            changes = upgrades(n, stats, db, proofs, pairs)
            meta["counts"][n] = {}
            for m in MODES:
                count = make_pages(add, meta, n, m, stats[m], changes[m])
                if count != stats[m + "_counts"][1]:
                    raise ValueError("filter count")
                meta["counts"][n][m] = count
            print(n, meta["counts"][n], flush=True)
    print(DATABASE, DATABASE.stat().st_size, "bytes")


if __name__ == "__main__":
    build()
