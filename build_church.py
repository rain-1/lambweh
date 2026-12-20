"""Build the optional random-access companion directly from Church Growth."""

import csv
import gzip
import subprocess
import sys
import tempfile
from pathlib import Path

import blc
from lookup_pages import BLOCK, write_pages


def rows(path):
    with path.open() as f:
        yield from csv.DictReader(f)


def build(root, target, small):
    r = root / "results"
    atlas = r / "records37"
    meta = {
        "kind": "church",
        "tables": {},
        "labels": {},
        "details": {},
        "laws": {
            row["record"]: [int(row["stratum"]), int(row["layer"])]
            for row in rows(atlas / "laws.csv")
        },
        "domains": {
            row["program"]: [row["cutoff_or_holes"], row["method"]]
            for row in rows(r / "32/domains.csv")
        },
    }
    with (small / "ids.csv").open() as f:
        meta["small"] = {i: v for i, *v in csv.reader(f)}
    with write_pages(target, meta) as add:
        page = 0

        def table(kind, n, stream, width):
            nonlocal page
            meta["tables"][kind + str(n)] = [page, width]
            total = 0
            while chunk := stream.read(BLOCK):
                total += len(chunk)
                add(chunk)
                page += 1
            if total != width * blc.count("bits", n):
                raise ValueError((n, total))

        for n in range(4, 39):
            for kind in "sr" if n <= 37 else "s":
                with (small / f"{kind}{n}").open("rb") as f:
                    table(kind, n, f, 2)
        for n in range(39, 45):
            d = r / str(n)
            meta["labels"][n] = {
                x["byte"]: [x["always"], x["proof"], x["input"]]
                for x in rows(d / "labels.csv")
            }
            if (d / "by_rank.csv").exists():
                meta["details"][n] = {
                    x["rank"]: [x["always"], x["proof"], x["input"]]
                    for x in rows(d / "by_rank.csv")
                }
            with gzip.open(d / "strict.bin.gz", "rb") as f:
                table("s", n, f, 1)
            print(n, page, flush=True)


def install(root, target):
    with tempfile.TemporaryDirectory() as name:
        tmp = Path(name)
        binary = tmp / "convert"
        subprocess.run(
            [
                "g++",
                "-std=c++17",
                "-O3",
                str(Path(__file__).with_name("lookup_rank.cc")),
                "-lz",
                "-o",
                binary,
            ],
            check=True,
        )
        subprocess.run([binary, root, tmp], check=True)
        build(root, target, tmp)


if __name__ == "__main__":
    install(Path(sys.argv[1]), Path(__file__).resolve().parent / "build/church.blcdb")
