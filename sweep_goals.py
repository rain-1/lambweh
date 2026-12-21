"""Deduplicate the independent residuals using survey's beta reductions."""

import argparse
import os
import tempfile
import time
from pathlib import Path

import survey


def reduce_file(n, mode, src, dest):
    if dest.exists():
        return
    with tempfile.NamedTemporaryFile(mode="w", dir=dest.parent, delete=False) as out:
        try:
            with src.open() as stream:
                for line in stream:
                    x = int(line, 16)
                    b = format(x, f"0{n}b")
                    if len(b) != n:
                        raise ValueError(b)
                    goals = survey.goals(b, mode)
                    print(format(x, "x"), *goals, file=out)
            out.close()
            os.replace(out.name, dest)
        finally:
            Path(out.name).unlink(missing_ok=True)


def inventory(root, mode):
    goals = set()
    for part in sorted(root.glob("[0-9][0-9][0-9][0-9]")):
        path = part / (mode + ".goals")
        with path.open() as f:
            for row in f:
                goals.update(row.split()[1:])
    return goals


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", type=int)
    parser.add_argument("folder", type=Path)
    parser.add_argument(
        "--files", nargs=2, type=Path, help="existing head and full residuals"
    )
    parser.add_argument("--parts", type=int, default=128)
    parser.add_argument(
        "--follow", action="store_true", help="wait for atomic census checkpoints"
    )
    args = parser.parse_args()
    root = args.folder
    if args.files:
        (root / "0000").mkdir(parents=True, exist_ok=True)
    for i in range(1 if args.files else args.parts):
        part = root / f"{i:04d}"
        while args.follow and not args.files and not (part / "stats.json").exists():
            time.sleep(3)
        for j, mode in enumerate(("head", "full")):
            src = args.files[j] if args.files else part / mode
            dest = part / (mode + ".goals")
            reduce_file(args.bits, mode, src, dest)
    for mode in ("head", "full"):
        goals = inventory(root, mode)
        print(mode, len(goals), "distinct goals", flush=True)
        with (root / (mode + ".unique")).open("w") as out:
            for b in sorted(goals, key=lambda x: (len(x), x)):
                print(b, file=out)


if __name__ == "__main__":
    main()
