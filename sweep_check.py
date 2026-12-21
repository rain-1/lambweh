"""Audit published sweep results. Use --stride 1 for every residual and solved goal."""

import argparse
import gzip
import hashlib
import json
from collections import Counter
from pathlib import Path

import blc
import lookup
import survey
import sweep_archive
import sweep_finish
import sweep_prove
import tactics


def rows(path, digest):
    h = hashlib.sha256()
    with gzip.open(path) as f:
        for line in f:
            h.update(line)
            yield line.decode("ascii").split()
    if h.hexdigest() != digest:
        raise ValueError(f"{path}: digest")


def verify(db, mode, b, verdict, rule):
    if rule == "-":
        if verdict != "unknown":
            raise ValueError("unproved verdict")
        return
    if rule.startswith("deeper"):
        k, m = map(int, rule[6:])
        t = blc.parse(b) if mode == "head" else blc.parse("00" + b)[0]
        if verdict != "diverge" or not tactics.analyze(mode, t, k, 60000, m):
            raise ValueError((b, rule))
        return
    if rule in {
        "index",
        "pair",
        "closures",
        "closures12000",
        "bottom_calls",
        "cyclic_calls",
        "finite_calls",
        "bottom_calls3000",
        "cyclic_calls3000",
        "finite_calls3000",
        "flow00",
        "flow01",
        "flow10",
        "flow11",
    }:
        found = sweep_prove.quick(mode, b, db)
    else:
        found = sweep_finish.extra(mode, b)
    if found != (verdict, rule):
        raise ValueError((b, (verdict, rule), found))


def check_mode(n, folder, mode, stats, stride, db):
    results = {}
    counts = Counter()
    checked = 0
    last = ""
    for b, v, r in rows(folder / f"{mode}{n}.goals.gz", stats["goals_sha256"]):
        if (
            b <= last
            or v not in {"halt", "diverge", "unknown"}
            or (r == "-") != (v == "unknown")
        ):
            raise ValueError((b, v, r))
        last = b
        if r != "-" and counts[r] % stride == 0:
            verify(db, mode, b, v, r)
            checked += 1
        counts[r] += 1
        results[b] = v
    if counts != stats["rules"] or len(results) != stats["goals"]:
        raise ValueError("rule counts")
    sources = {}
    seen = set()
    last = -1
    for i, (word, v) in enumerate(
        rows(folder / f"{mode}{n}.hex.gz", stats["sources_sha256"])
    ):
        x = int(word, 16)
        if x <= last or x.bit_length() > n:
            raise ValueError(word)
        last = x
        if i % stride == 0 or v == "unknown":
            gs = survey.goals(f"{x:0{n}b}", mode)
            seen.update(gs)
            answers = {results[g] for g in gs}
            expected = (
                "diverge"
                if "diverge" in answers
                else "unknown"
                if "unknown" in answers
                else "halt"
            )
            if v != expected:
                raise ValueError((word, mode, v, expected))
        sources[x] = v
    if Counter(sources.values()) != stats["independent"]:
        raise ValueError("verdict counts")
    if stride == 1 and seen != results.keys():
        raise ValueError("goal coverage")
    print(
        n, mode, len(results), "goals,", checked, "replayed,", len(sources), "residuals"
    )
    return sources


def check(n, folder, stride):
    data = json.loads((folder / f"summary{n}.json").read_text())
    if data["total"] != blc.count("bits", n):
        raise ValueError("population")
    with lookup.Index(church=None) as db:
        answers = {}
        for m in sweep_archive.MODES:
            answers[m] = check_mode(n, folder, m, data[m], stride, db)
            counts = data[m + "_counts"]
            if counts[1] != len(answers[m]) or sum(counts[:9]) != data["residual"]:
                raise ValueError("filter counts")
    # Recompute the final frontier in a fresh directory, including opposite-mode checks.
    import tempfile

    expected = json.loads(json.dumps(data))
    with tempfile.TemporaryDirectory() as tmp:
        sweep_archive.reconcile(n, answers, data, Path(tmp))
        name = f"open{n}.csv"
        if (
            data != expected
            or (Path(tmp) / name).read_bytes() != (folder / name).read_bytes()
        ):
            raise ValueError("final frontier")
    print(n, data["open_rows"], "open sources")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", type=int, nargs="+")
    parser.add_argument("--folder", type=Path, default=Path("results/sweep"))
    parser.add_argument("--stride", type=int, default=500)
    args = parser.parse_args()
    if args.stride < 1:
        parser.error("stride must be positive")
    for n in args.bits:
        check(n, args.folder, args.stride)


if __name__ == "__main__":
    main()
