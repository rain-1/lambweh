"""Prove normalization of a second copying context and lift its bounds. Note 58."""

import argparse
import json
import os
import subprocess
import tempfile
from pathlib import Path

import rigid_copies as rc
from blc import parse


def inspect(t, heads, power=27):
    if rc.family(t) is None:
        return
    if type(heads) != int or not 1 <= heads <= 2_000_000_000:
        raise ValueError("head budget")
    if type(power) != int or not 4 <= power <= 27:
        raise ValueError("table size")
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "nested"
        src = Path(__file__).with_suffix(".cc")
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", src, "-o", exe],
                       check=True)
        lines = subprocess.check_output([exe], input=f"{heads} {power}\n",
                                        text=True).splitlines()
    if not lines:
        return
    keys = ("first", "coverage", "goals", "calls", "gain", "heads",
            "trials", "matches", "before_beta")
    result = dict(zip(keys, map(int, lines[0].split()), strict=True))
    code = []
    for row in lines[1:]:
        a, b = map(int, row.split())
        if b in (2**32 - 1, 2**32 - 2):
            code.append(("H" if b == 2**32 - 1 else "B", a))
        else:
            code.append(("@", a, b))
    return result, tuple(code)


def lift(stats, code):
    try:
        _, _, copies, goals, _, y_depth = rc.statistics(code)
    except OverflowError:
        return
    if not copies or not stats["gain"]:
        return
    # Use a power of two below M+1. Never allocate the outer multiplier.
    weight = stats["gain"] * ((copies + 1).bit_length() - 1)
    height = 1 + stats["gain"] * (1 + y_depth)
    return dict(stats, inner_goals=goals, inner_y_depth=y_depth,
                size_exponent=weight * stats["matches"],
                beta_exponent=weight * stats["before_beta"],
                head_path=1 + height * stats["matches"])


def bound(t, heads):
    if result := inspect(t, heads):
        return lift(*result)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--heads", type=int, default=1000)
    args = cli.parse_args()
    print(json.dumps({"if_normalizing": bound(parse(args.bits), args.heads)}, indent=2))
