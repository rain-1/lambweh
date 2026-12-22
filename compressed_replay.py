"""Replay compact strong normalization proofs and produce the post-rank frontier."""

import argparse
import gzip
import json
from collections import Counter
from pathlib import Path

from blc import parse
from compressed_bench import (
    EXTENDED,
    MAX,
    OUT,
    RANKS,
    STATES,
    VOLUME,
    extra_sample,
    init,
    read,
    sample,
    weak_extra_sample,
    weak_sample,
    write,
)
from compressed_check import check
from compressed_rank import Machine, decide
from intersection_check import require
from intersection_paths import focused_loop, verify
from rank_types import attempt


def controls(out=OUT):
    counts = Counter()
    for r in read(RANKS / "types.csv"):
        b, k = r["input"], int(r["rank"])
        answer = decide(b, k, STATES, volume=VOLUME)[0]
        require(answer == "yes")
        counts["upper", answer] += 1
        if k:
            lower = decide(b, 0 if k == 2 else k - 1, STATES, volume=VOLUME)[0]
            require(lower == "no")
            counts["lower", lower] += 1
    print("archive controls", counts)
    for n in (1, 10, 50, 100):
        b = "0100011010" * n + "0010"
        m = Machine(2, STATES, tape=[], volume=VOLUME)
        m.visit(m.closure(parse(b), ()), 2)
        require(check(b, 2, m.tape) == (m.calls, m.visits))
        print("D^n I", n, m.calls, m.visits, "original", 7 * 2**n - 5)
    b = "01000101101000000011000010110000001110011101010"
    for cut in (False, True):
        print("47 bits, cut", cut, decide(b, 8, STATES, cut, volume=VOLUME))
    print(
        "unshared at successful rank",
        Counter(
            attempt(r["input"], int(r["last"]), 60000)[0]
            for r in read(out / "matrix.csv")
            if r["result"] == "yes"
        ),
    )


def replay(out, generate):
    def emit(name, rows):
        if generate:
            write(out / name, rows)
        else:
            require(read(out / name) == rows)

    def stage(prefix, cases, winners, *, weak=False, extend=False):
        rows = read(out / (prefix + "matrix.csv"))
        require(len(rows) == len(cases))
        with gzip.open(out / (prefix + "proofs.json.gz")) as f:
            proofs = json.load(f)
        end = EXTENDED if extend else MAX
        for r, case in zip(rows, cases):
            b, k = r["input"], int(r["last"])
            start = MAX + 1 if extend else 2 if weak else int(case["test_rank"])
            require(b == case["input"] and int(r["first"]) == start)
            require(start <= k <= end and len(r["work"].split("/")) == k - start + 1)
            require(r["result"] in ("unknown", "yes", "no"))
            if r["result"] == "no":
                require(k == end)
            if r["result"] != "yes":
                continue
            require(b not in winners)
            require(
                check(b, k, proofs.pop(b), weak=weak)
                == (int(r["states"]), int(r["visits"]))
            )
            if not weak:
                # Retest ALL lower ranks, independent of any previous cutoff.
                for j in (0, *range(2, k)):
                    require(decide(b, j, STATES, volume=VOLUME)[0] == "no")
            winners[b] = str(k)
        require(not proofs)
        return rows

    won, weak = {}, {}
    rows = stage("", sample(), won)
    primary = {r["input"] for r in rows}
    initial = set(won)
    extra = stage("extra-", extra_sample(out), won, extend=True)
    extended = set(won) - initial
    print("extra", Counter((r["input"] in primary, r["result"]) for r in extra))
    weak_rows = stage("weak-", weak_sample(out), weak, weak=True)
    weak_tail = stage(
        "weak-extra-", weak_extra_sample(out), weak, weak=True, extend=True
    )
    print("extra erasing", Counter(r["result"] for r in weak_tail))
    for b in won:
        weak.pop(b, None)
    path = out / "paths.json"
    if generate:
        paths = {b: p for b in weak if (p := focused_loop(parse(b), limit=3000))}
        path.write_text(json.dumps(paths, indent=2) + "\n")
    else:
        paths = json.loads(path.read_text())
    for b, p in paths.items():
        require(b in weak and verify(b, p) == "no")
    print("infinite paths", len(paths), Counter(map(len, paths)))
    print(
        "largest weak", max(weak_rows + weak_tail, key=lambda r: int(r["visits"] or 0))
    )
    all_hits = won | weak
    require(all(45 <= len(b) <= 50 for b in all_hits))
    print("erasing follow-up", len(weak_rows), len(weak))
    emit(
        "decisions.csv",
        [
            {
                "input": b,
                "mode": "full",
                "verdict": "halt",
                "method": ("shared-rank-" if b in won else "shared-erasing-") + k,
            }
            for b, k in sorted(all_hits.items())
        ],
    )
    emit("types.csv", [{"input": b, "rank": k} for b, k in sorted(won.items())])
    require(len([r for r in rows if len(r["input"]) == 44]) == 1)
    original = [r for r in rows if len(r["input"]) >= 45]
    print("44", rows[0])
    print("attempted", len(original), "answers", Counter(r["result"] for r in original))
    print("by rank", Counter(won.values()))
    print(
        "head gains",
        Counter(
            "strong" if r["input"] in won else "full"
            for n in range(45, 51)
            for r in read(RANKS / f"remaining{n}.csv")
            if r["input"] in all_hits and r["head"] == "unknown"
        ),
    )
    print(
        "advanced",
        sum(
            int(r["last"]) > int(r["first"]) or r["result"] != "unknown"
            for r in original
        ),
    )
    print(
        "new no tests",
        sum(int(r["last"]) - int(r["first"]) + (r["result"] == "no") for r in original),
    )
    print(
        "60k exceeded",
        sum(int(r["visits"]) > 60000 for r in rows if r["result"] == "yes"),
    )
    print("largest", max(rows, key=lambda r: int(r["visits"] or 0)))
    for n in range(45, 51):
        source = read(RANKS / f"remaining{n}.csv")
        hits = [r for r in source if r["input"] in all_hits]
        require(all(r["head"] != "diverge" and r["full"] == "unknown" for r in hits))
        remaining = [r for r in source if r["input"] not in all_hits]
        emit(f"remaining{n}.csv", remaining)
        decisions = Counter(r["result"] for r in original if len(r["input"]) == n)
        print(
            n,
            sum(decisions.values()),
            decisions["yes"],
            sum(r["input"] in extended for r in hits),
            sum(r["input"] in weak for r in hits),
            len(hits),
            sum(r["head"] == "unknown" for r in hits),
            decisions["no"],
            decisions["unknown"],
            len(remaining),
        )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=Path, default=OUT)
    cli.add_argument("--write", action="store_true")
    cli.add_argument("--controls", action="store_true")
    args = cli.parse_args()
    init()
    if args.controls:
        controls(args.out)
    replay(args.out, args.write)
