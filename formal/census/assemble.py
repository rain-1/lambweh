"""Convert targeted search results into size-indexed input. Lean rechecks every hint."""

import argparse
from collections import defaultdict
from pathlib import Path

from shard import STEPS, TOWER, core, source


def split(inputs):
    path = Path("focused")
    path.mkdir(exist_ok=True)
    by_size = defaultdict(list)
    for name in inputs:
        with name.open() as f:
            for line in f:
                key = line.strip()
                by_size[core(key)].append(key + "\n")
    for n, rows in by_size.items():
        (path / f"{n}.in").write_text("".join(sorted(rows)))


def paths(line):
    """Limb relay search emits raw non-root paths. Lean expects an r prefix."""
    if line.startswith("BRy "):
        fields = line.rstrip().split(" ")
        if fields[3] != "-":
            fields[3] = ",".join(
                "r" + s if not s.startswith("r") else s for s in fields[3].split(",")
            )
        return " ".join(fields) + "\n"
    return line


def assemble(lo, hi):
    data = Path("data")
    data.mkdir(exist_ok=True)
    extras = defaultdict(list)
    with open("positive.certs") as f:
        for line in f:
            extras[core(source(line))].append(line)
    extras[core(TOWER)].append(f"Twos {TOWER} {STEPS}\n")
    for n in range(lo, hi + 1):
        inputs = Path(f"focused/{n}.in")
        wanted = set(inputs.read_text().split()) if inputs.exists() else set()
        total = len(wanted)
        rows = []
        for suffix in ("neg", "deep", "extra"):
            file = Path(f"focused/{n}.{suffix}")
            if not file.exists():
                continue
            if rows:
                rows.append("Reset\n")
            with file.open() as f:
                for line in f:
                    if not line.startswith("T "):
                        key = source(line)
                        if suffix == "extra":  # An optional closure padded to 43 or 44.
                            key = next(
                                x for x in wanted if x.lstrip("0") == key.lstrip("0")
                            )
                        wanted.remove(key)
                    rows.append(paths(line))
        Path(f"focused/{n}.missing").write_text(
            "".join(x + "\n" for x in sorted(wanted))
        )
        print(n, total, len(extras[n]), len(wanted))
        if not wanted:
            (data / f"{n}.certs").write_text("".join(rows + extras[n]))
        else:
            raise ValueError(f"{n} needs {len(wanted)} more certificates")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--split", nargs="+", type=Path)
    p.add_argument("--range", nargs=2, type=int, metavar=("LO", "HI"))
    args = p.parse_args()
    if args.split:
        split(args.split)
    if args.range:
        assemble(*args.range)
