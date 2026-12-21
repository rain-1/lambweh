"""Exact portfolio coverage and empirical inclusion on the frozen panels. Note 147."""

import argparse
import tempfile
from collections import Counter
from itertools import combinations
from pathlib import Path

import blc
import discovery as d
import discovery_bench as bench
import lazy_flow


def checked(folder):
    refs = d.read(folder / "reference.csv")
    if len({r["id"] for r in refs}) != len(refs):
        raise ValueError("duplicate task ID")
    matrix = list(bench.matrix(refs, d.read(folder / "attempts.csv")))
    saved = d.read(folder / "matrix.csv")
    if [{k: str(v) for k, v in row.items()} for row in matrix] != saved:
        raise ValueError("matrix differs from the attempts")
    return [r for r in matrix if r["reference"] != bench.U]


def masks(rows):
    return {
        method: sum(
            1 << i
            for i, r in enumerate(rows)
            if r["reference"] in (bench.H, bench.D) and r[method] == r["reference"]
        )
        for method in bench.METHODS
    }


def frontier(scores):
    """Enumerate all tied optima until matching the union of all successes."""
    total = 0
    for v in scores.values():
        total |= v
    for n in range(len(scores) + 1):
        best = -1
        winners = []
        for methods in combinations(scores, n):
            bits = 0
            for m in methods:
                bits |= scores[m]
            value = bits.bit_count()
            if value > best:
                best = value
                winners = []
            if value == best:
                winners.append(methods)
        yield n, best, winners
        if best == total.bit_count():
            break


def includes(scores):
    """Nonempty coverage of a included in coverage of b."""
    for a, bits in scores.items():
        if bits:
            for b, other in scores.items():
                if a != b and not bits & ~other:
                    yield a, b


SHALLOW = [1, 2, 11, 12, 21, 22, 31, 32]


def shallow(folder):
    """Fresh experiment, separate from the archived matrix."""
    rows = d.read(folder / "matrix.csv")
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "lazy"
        lazy_flow.build(exe)
        for mode in d.MODES:
            eligible = {
                r["input"]: r
                for r in rows
                if r["mode"] == mode and r["lazy"] == bench.U
            }
            bits = list(eligible)
            extra = Counter()
            for i in range(0, len(bits), 32):
                job = (exe, mode, SHALLOW, lazy_flow.BUDGET, bits[i : i + 32])
                for _, b, p, count in lazy_flow.batch(job):
                    row = eligible[b]
                    if row["reference"] == bench.H:
                        raise ValueError(("conflict", row))
                    if row["reference"] == bench.U:
                        print("proposal", row["id"], mode, b, p, count)
                    extra[row["reference"], row["wins"]] += 1
            print(mode, extra)


def stress(folder):
    """Test inclusions on disjoint inputs from the published reach panel."""
    covered = {r["input"] for r in d.read(folder / "reference.csv")}
    tests = sorted(
        {
            r["bits"]
            for r in d.read(Path("results/reach/head.csv"))
            if r["truth"] == bench.D
        }
        - covered
    )
    if max(map(len, tests)) > 60:
        raise ValueError("lazy flow size limit")
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "lazy"
        lazy_flow.build(exe)

        def successes(bits, policies):
            for i in range(0, len(bits), 32):
                job = (exe, "head", policies, lazy_flow.BUDGET, bits[i : i + 32])
                for _, b, _, _ in lazy_flow.batch(job):
                    yield b

        remaining = sorted(set(tests) - set(successes(tests, lazy_flow.POLICIES)))
        print("stress", len(tests), "lazy misses", len(remaining))
        extra = set(successes(remaining, [2]))
        print("extra at policy 2", len(extra))
        shallow_wins = extra | set(
            successes(sorted(set(remaining) - extra), [p for p in SHALLOW if p != 2])
        )
        print("extra from all shallow policies", len(shallow_wins))
        for method in ("flow", "ctl"):
            wins = [
                b
                for b in remaining
                if bench.run_one(method, b, blc.parse(b), False)[0] == bench.D
            ]
            print(
                method,
                len(wins),
                "shortest",
                min(wins, key=len, default=None),
                "survive policy 2",
                len(set(wins) - extra),
                "survive all shallow",
                len(set(wins) - shallow_wins),
            )


def main(folder):
    rows = checked(folder)
    for label in ("all", "ledger", "local", "application", "head", "full"):
        sub = [r for r in rows if label == "all" or label in (r["mode"], r["panel"])]
        scores = masks(sub)
        print(label, len(sub), "reference answers")
        for n, best, opts in frontier(scores):
            print(n, best, " | ".join(" ".join(w) for w in opts))
        print("inclusions", list(includes(scores)))
    for m, mask in masks(rows).items():
        print(
            m,
            mask.bit_count(),
            "unique",
            sum(r["only"] == m for r in rows),
            "skipped",
            sum(r[m] == "skip" for r in rows),
        )
    misses = [r for r in rows if r["wins"] == 0]
    print("known misses", len(misses))
    print(Counter((r["panel"], r["group"]) for r in misses).most_common(10))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--folder", type=Path, default=d.BASE)
    cli.add_argument("--stress", action="store_true")
    cli.add_argument("--shallow", action="store_true")
    args = cli.parse_args()
    main(args.folder)
    if args.shallow:
        shallow(args.folder)
    if args.stress:
        stress(args.folder)
