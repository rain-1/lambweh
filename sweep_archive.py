"""Assemble a checked, sorted snapshot from the sweep. See report 130."""

import argparse
import csv
import gzip
import hashlib
import json
import os
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

import blc
import chunk_scan
import lookup
import survey

MODES = ("head", "full")
# Logs of the earlier unpartitioned first and second passes, note 102.
PRIOR47 = {
    "total": 10275069737,
    "residual": 43291745,
    "max_completed": 8598,
    "head_counts": [31565420, 175151, 4954493, 5037365, 0, 0, 1036129, 523187, 0, 0],
    "full_counts": [
        118185,
        1156412,
        18554380,
        14134542,
        4836622,
        0,
        2618735,
        1250421,
        622448,
        3661,
    ],
}
PRIOR47_SORTED = {
    "head": "4868b038b695c2967d578eef99df35fa4dadb2c0ab36ae0fa6516107a0e680c8",
    "full": "d12d5adc2e8e48bba92697923bcf4c2f3c143c3e6d3d85e5879afec99f953a79",
}


def census(root, n, parts, prior):
    if prior:
        if n != 47:
            raise ValueError("the archived pass covers 47 bits only")
        data = dict(PRIOR47)
    else:
        rows = []
        for i, (total, words) in enumerate(chunk_scan.chunks(n, parts)):
            part = root / f"{i:04d}"
            r = json.loads((part / "stats.json").read_text())
            if (r["bits"], r["part"], r["total"], r["prefixes"]) != (
                n,
                i,
                total,
                words,
            ):
                raise ValueError(("wrong partition", i))
            for name in ("head", "full", "raw"):
                if r[name] != chunk_scan.sha(part / name):
                    raise ValueError(("changed file", part / name))
            if any(
                chunk_scan.sha(Path(f)) != digest for f, digest in r["version"].items()
            ):
                raise ValueError("census code changed")
            rows.append(r)
        data = {k: sum(r[k] for r in rows) for k in ("total", "residual")}
        data["max_completed"] = max(r["max_completed"] for r in rows)
        for mode in MODES:
            key = mode + "_counts"
            data[key] = [sum(r[key][i] for r in rows) for i in range(9)]
            data[key].append(max(r[key][-1] for r in rows))
    if data["total"] != blc.count("bits", n) or any(
        sum(data[m + "_counts"][:9]) != data["residual"] for m in MODES
    ):
        raise ValueError("bad population")
    return data


def write_gz(path, rows):
    digest = hashlib.sha256()
    with (
        path.open("wb") as stream,
        gzip.GzipFile(
            filename="", fileobj=stream, mode="wb", mtime=0, compresslevel=5
        ) as f,
    ):
        for line in rows:
            text = (line + "\n").encode()
            f.write(text)
            digest.update(text)
    return digest.hexdigest()


def read_results(root, mode):
    result = {}
    with (
        (root / (mode + ".quick")).open() as f,
        (root / (mode + ".later")).open() as later,
    ):
        for b, v, r in map(str.split, f):
            if v == "unknown":
                goal, v, r = next(later).split()
                if goal != b:
                    raise ValueError("out of order")
            if (
                b in result
                or v not in ("halt", "diverge", "unknown")
                or (v == "unknown") != (r == "-")
            ):
                raise ValueError((mode, b, v, r))
            result[b] = (v, r)
        if next(later, None) is not None:
            raise ValueError("extra second-pass goals")
    return result


def decide(root, n, mode, data, out, prior):
    results = read_results(root, mode)
    seen = set()
    sources = {}
    for part in sorted(root.glob("[0-9][0-9][0-9][0-9]")):
        src = prior[MODES.index(mode)] if prior else part / mode
        with (part / (mode + ".goals")).open() as f, src.open() as inp:
            for line, raw in zip(f, inp, strict=True):
                x, *goals = line.split()
                code = int(x, 16)
                if code != int(raw, 16) or code in sources or code.bit_length() > n:
                    raise ValueError(("source mismatch", n, mode, x))
                seen.update(goals)
                verdicts = {results[g][0] for g in goals}
                sources[code] = (
                    "diverge"
                    if "diverge" in verdicts
                    else "unknown"
                    if "unknown" in verdicts
                    else "halt"
                )
    if seen != results.keys() or len(sources) != data[mode + "_counts"][1]:
        raise ValueError("incomplete coverage")
    if n == 47:
        digest = hashlib.sha256()
        for word in sorted(f"{code:x}\n" for code in sources):
            digest.update(word.encode())
        if digest.hexdigest() != PRIOR47_SORTED[mode]:
            raise ValueError("different residual from the unpartitioned 47-bit run")
    rules = Counter(r for v, r in results.values())
    stats = {
        "goals": len(results),
        "rules": rules,
        "independent": Counter(sources.values()),
    }
    stats["goals_sha256"] = write_gz(
        out / f"{mode}{n}.goals.gz",
        (f"{g} {results[g][0]} {results[g][1]}" for g in sorted(results)),
    )
    stats["sources_sha256"] = write_gz(
        out / f"{mode}{n}.hex.gz", (f"{x:x} {sources[x]}" for x in sorted(sources))
    )
    data[mode] = stats
    return sources


def paired(n, codes):
    if not codes:
        return
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "paired"
        subprocess.run(
            ["g++", "-std=c++17", "-O3", "-fopenmp", "lookup_filter.cc", "-o", exe],
            check=True,
        )
        p = subprocess.run(
            [exe, str(n)],
            text=True,
            input="".join(f"{x:x}\n" for x in codes),
            check=True,
            capture_output=True,
            env=dict(os.environ, OMP_NUM_THREADS="1"),
        )
    for code, line in zip(codes, p.stdout.splitlines(), strict=True):
        x, h, f = line.split()
        if int(x, 16) != code:
            raise ValueError("paired filter")
        yield code, (int(h), int(f))


def reconcile(n, answers, data, out):
    pending = {k for m in MODES for k, v in answers[m].items() if v == "unknown"}
    totals = {}
    for m in MODES:
        counts = data[m + "_counts"]
        totals[m] = Counter(data[m]["independent"])
        totals[m]["halt"] += data["total"] - data["residual"] + counts[0]
        totals[m]["diverge"] += sum(counts[2:9])
    both = answers["head"].keys() & answers["full"].keys()
    if any(
        answers["head"][x] == "diverge" and answers["full"][x] == "halt" for x in both
    ):
        raise ValueError("incompatible results")
    transfers = Counter()
    distinct = {m: set() for m in MODES}
    open_rows = 0
    with lookup.Index(church=None) as db, (out / f"open{n}.csv").open("w") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["input", "head", "full", "head_goal", "full_goal"])
        archive = {int(b, 2) for b in db.extra.keys() | db.proofs.keys() if len(b) == n}
        for x, pair in paired(n, sorted(pending | archive)):
            b = f"{x:0{n}b}"
            old = db.lookup(b)
            status = {}
            for m, code in zip(MODES, pair):
                if (code == 1) != (x in answers[m]):
                    raise ValueError(("missing residual", b, m))
                v = answers[m][x] if code == 1 else ("halt" if code == 0 else "diverge")
                if old[m] != "unknown":
                    if v not in ("unknown", old[m]):
                        raise ValueError(("archive conflict", b, m))
                    if v == "unknown":
                        transfers["archive_" + m] += 1
                    v = old[m]
                status[m] = v
            if status["head"] == "diverge":
                if status["full"] == "halt":
                    raise ValueError(b)
                if status["full"] == "unknown":
                    transfers["head_to_full"] += 1
                status["full"] = "diverge"
            if status["full"] == "halt" and status["head"] == "unknown":
                status["head"] = "halt"
                transfers["full_to_head"] += 1
            missing = []
            for m in MODES:
                v = status[m]
                if answers[m].get(x) == "unknown" and v != "unknown":
                    totals[m]["unknown"] -= 1
                    totals[m][v] += 1
                if v == "unknown":
                    gs = survey.goals(b, m)
                    distinct[m].update(gs)
                    missing.append(" ".join(gs))
                else:
                    missing.append("")
            if "unknown" in status.values():
                open_rows += 1
                writer.writerow([b, status["head"], status["full"], *missing])
    for m in MODES:
        if sum(totals[m].values()) != data["total"]:
            raise ValueError("accounting")
        data[m]["total"] = totals[m]
        data[m]["distinct_goals_on_open_rows"] = len(distinct[m])
    data.update(open_rows=open_rows, transfers=transfers)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", type=int)
    parser.add_argument("folder", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--files", type=Path, nargs=2)
    parser.add_argument("--parts", type=int, default=128)
    a = parser.parse_args()
    data = census(a.folder, a.bits, a.parts, a.files)
    a.output.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(dir=a.output) as tmp:
        out = Path(tmp)
        answers = {m: decide(a.folder, a.bits, m, data, out, a.files) for m in MODES}
        reconcile(a.bits, answers, data, out)
        text = json.dumps(data, sort_keys=True, indent=2) + "\n"
        (out / f"summary{a.bits}.json").write_text(text)
        for path in out.iterdir():
            path.replace(a.output / path.name)
        print(text)


if __name__ == "__main__":
    main()
