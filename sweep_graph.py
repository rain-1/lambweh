"""Replay the closure-family prover on the bounded sweep's remaining sources."""

import argparse
import csv
import json
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import graph_families as gf
from growth_graph import Graph


def head_loop(bits, cert):
    """Check that the proof stays on the weak head path, including its stem."""
    offset, period, side, width, depth, _ = cert
    m = Graph()
    try:
        start, _ = gf.walk(m, gf.front(m, (m.root(bits),)), offset, side, True)
        if width:
            # verify already checked the cycle with an arbitrary suffix.
            return True
        end, _ = gf.walk(m, start, period, side, True)
        pattern, _ = gf.abstract(m, start, end, depth)
        # For an exact-width recurrence, also forbid binder opening in the
        # symbolic period. Match against the entire state as in verify().
        result, cost = gf.walk(m, pattern, period, side, True)
        return bool(cost and gf.instance(m, pattern, result, False))
    except gf.Blocked:
        return False


def verify(bits, cert):
    rule = gf.verify(bits, cert)
    if not rule:
        raise ValueError(("bad graph proof", bits))
    return rule, head_loop(bits, cert)


def discover(bits):
    proof = gf.search(bits, budget=128, attempts=48)
    return proof[1] if proof else None


def follow(n, folder, jobs, write):
    with (folder / f"open{n}.csv").open() as f:
        rows = {r["input"]: r for r in csv.DictReader(f)}
    path = folder / f"graph{n}.json"
    if write:
        with ProcessPoolExecutor(jobs) as pool:
            proofs = {
                b: p
                for b, p in zip(
                    rows, pool.map(discover, rows, chunksize=32), strict=True
                )
                if p
            }
    else:
        proofs = json.loads(path.read_text())
    wins = Counter()
    rules = Counter()
    for b, cert in proofs.items():
        rule, head = verify(b, cert)
        row = rows[b]
        rules[rule] += 1
        for mode in ("head", "full") if head else ("full",):
            if row[mode] == "halt":
                raise ValueError(("conflicting verdict", b, mode))
            if row[mode] == "unknown":
                wins[mode] += 1
                row[mode] = "diverge"
                row[mode + "_goal"] = ""
    if write:
        path.write_text(json.dumps(proofs, sort_keys=True, indent=2) + "\n")
    remaining = [r for r in rows.values() if "unknown" in (r["head"], r["full"])]
    print(n, len(rows), "to", len(remaining), dict(wins), dict(rules))
    return remaining


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("sizes", type=int, nargs="+")
    cli.add_argument("--folder", type=Path, default=Path("results/sweep"))
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument(
        "--write",
        action="store_true",
        help="discover certificates instead of replaying",
    )
    cli.add_argument("--export", type=Path, help="write updated CSVs in this directory")
    args = cli.parse_args()
    for n in args.sizes:
        remaining = follow(n, args.folder, args.j, args.write)
        if args.export:
            args.export.mkdir(parents=True, exist_ok=True)
            with (args.export / f"remaining{n}.csv").open("w") as out:
                w = csv.DictWriter(
                    out,
                    fieldnames=["input", "head", "full", "head_goal", "full_goal"],
                    lineterminator="\n",
                )
                w.writeheader()
                w.writerows(remaining)
