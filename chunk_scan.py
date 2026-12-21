"""Resumable census with both independent filter passes. See reports/130-sweep.md."""

import argparse
import hashlib
import json
import os
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor, as_completed
from functools import cache
from pathlib import Path
from time import monotonic

import blc


@cache
def ways(left, holes):
    if not holes:
        return int(left == 0)
    if left < 2 * len(holes):
        return 0
    if len(holes) == 1:
        return blc.count("bits", left, holes[0])
    return sum(
        blc.count("bits", i, holes[0]) * ways(left - i, holes[1:])
        for i in range(2, left - 2 * (len(holes) - 1) + 1)
    )


def prefixes(n, prefix="", holes=(0,)):
    left = n - len(prefix)
    count = ways(left, holes)
    if not count:
        return
    if not holes or len(prefix) >= 14:
        yield count, prefix
        return
    d, *tail = holes
    tail = tuple(tail)
    yield from prefixes(n, prefix + "00", (d + 1,) + tail)
    yield from prefixes(n, prefix + "01", (d, d) + tail)
    for i in range(d):
        yield from prefixes(n, prefix + "1" * (i + 1) + "0", tail)


def chunks(n, parts):
    bins = [[] for _ in range(parts)]
    weights = [0] * parts
    for weight, prefix in sorted(prefixes(n), reverse=True):
        i = weights.index(min(weights))
        bins[i].append(prefix)
        weights[i] += weight
    if sum(weights) != blc.count("bits", n) or not min(weights):
        raise ValueError("invalid partition")
    return list(zip(weights, bins))


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run(n, i, part, folder, version):
    start = monotonic()
    weight, words = part
    dest = folder / f"{i:04d}"
    key = {"bits": n, "part": i, "prefixes": words, "total": weight, "version": version}
    if dest.exists():
        row = json.loads((dest / "stats.json").read_text())
        if any(row[k] != v for k, v in key.items()) or any(
            sha(dest / name) != row[name] for name in ("head", "full", "raw")
        ):
            raise ValueError(f"inconsistent checkpoint {dest}")
        return row
    with tempfile.TemporaryDirectory(dir=folder) as temp:
        path = Path(temp)
        with (path / "raw").open("wb") as stream:
            log = subprocess.run(
                [folder / "chunk_census", str(n)],
                check=True,
                input=("\n".join(words) + "\n").encode(),
                stdout=stream,
                stderr=subprocess.PIPE,
            )
        total, residual, largest = map(int, log.stderr.split())
        if total != weight or len((path / "raw").read_bytes().splitlines()) != residual:
            raise ValueError("wrong chunk population")
        row = dict(key, residual=residual, max_completed=largest)
        for mode, flags in (("head", ["--head"]), ("full", [])):
            with (path / "raw").open("rb") as stream:
                out = subprocess.run(
                    [folder / "filter", str(n), *flags],
                    stdin=stream,
                    capture_output=True,
                    check=True,
                    env=dict(os.environ, OMP_NUM_THREADS="1"),
                )
            counts = [int(x.split(b"=")[1]) for x in out.stderr.split()]
            lines = sorted(out.stdout.splitlines(keepends=True))
            if (
                len(counts) != 10
                or sum(counts[:9]) != residual
                or counts[1] != len(lines)
            ):
                raise ValueError("wrong filter population")
            (path / mode).write_bytes(b"".join(lines))
            row[mode + "_counts"] = counts
        for name in ("raw", "head", "full"):
            row[name] = sha(path / name)
        (path / "stats.json").write_text(json.dumps(row, sort_keys=True) + "\n")
        path.rename(dest)
        print(f"part {i} done in {monotonic() - start:.1f}s", flush=True)
        return row


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", type=int, choices=range(4, 56))
    parser.add_argument("folder", type=Path)
    parser.add_argument("-j", type=int, default=5)
    parser.add_argument("--parts", type=int, default=128)
    parser.add_argument("--only", type=int, nargs="+")
    a = parser.parse_args()
    folder = a.folder.resolve()
    folder.mkdir(parents=True, exist_ok=True)
    jobs = chunks(a.bits, a.parts)
    sources = ["chunk_census.cc", "filter.cc", "census.cc", "blc.py", "chunk_scan.py"]
    version = {f: sha(Path(f)) for f in sources}
    for name in ("chunk_census", "filter"):
        subprocess.run(
            ["g++", "-std=c++17", "-O3", "-fopenmp", name + ".cc", "-o", folder / name],
            check=True,
        )
    chosen = list(range(len(jobs))) if a.only is None else sorted(set(a.only))
    if min(chosen) < 0 or max(chosen) >= len(jobs):
        raise ValueError("part out of range")
    print("population", sum(x for x, _ in jobs), "chunks", len(jobs), flush=True)
    rows = []
    with ThreadPoolExecutor(a.j) as pool:
        for fut in as_completed(
            [pool.submit(run, a.bits, i, jobs[i], folder, version) for i in chosen]
        ):
            rows.append(fut.result())
            print(
                len(rows), "chunks checked", sum(r["total"] for r in rows), flush=True
            )
    for name in ("total", "residual"):
        print(name, sum(r[name] for r in rows))
    for mode in ("head", "full"):
        print(mode, [sum(r[mode + "_counts"][j] for r in rows) for j in range(9)])


if __name__ == "__main__":
    main()
