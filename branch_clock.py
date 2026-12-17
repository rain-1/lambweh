"""Replay the finite two-scale branch theorem of note 61. No NF verdict."""

import argparse
import os
from pathlib import Path
import subprocess
import tempfile

from blc import parse
from rigid_copies import family


def valuation(n):
    if n < 1:
        raise ValueError("positive integer required")
    r = 0
    while n % 3 == 0:
        n //= 3
        r += 1
    return r


def carry(n):
    r = valuation(n)
    return 0 if not r else 411 if r == 1 else 416 + r


def gap(i):
    """Paired ticks at a boundary, excluding the short insertions at i=16."""
    if i in (15, 16):
        return 6_402_017_981
    if not 0 <= i < 15:
        raise ValueError("outside the proved range")
    return 6_402_016_511 + 833 * (i // 8) + (0, 1, 2, 3, 4, 4, 415, 826)[i % 8]


def lengths():
    s = 1334
    m = s + sum(s + (1 if not r else 7 + r)
                for r in map(valuation, range(1, 728)))
    large = 1769 + m + sum(1347 + carry(n) + m for n in range(1, 2186))
    p = sum(1_950_072 + carry(n) + large for n in range(2, 2186))
    result = dict(S=s, M=m, L=large)
    for i in range(18):
        # Among boundaries 1 through 3^i - 1, exactly 2*3^(i-1-j)
        # have valuation j. Count gaps independently of the replay loop.
        result[f"P{i}"] = 3**i*p + sum(2*3**(i-1-j)*gap(j) for j in range(i))
    return result


def check(lines):
    """Audit the replay's counters. This alone does not verify the branch."""
    lines = iter(lines)

    def read(label, size):
        row = next(lines, "").split()
        if len(row) != size + 1 or row[0] != label:
            raise ValueError(f"expected {label}")
        return tuple(map(int, row[1:]))

    def scale():
        data = {name: read(name, 5)[:2] for name in ("T", "S", "M", "L")}
        base = read("base", 2)
        data["P0"] = read("P0", 5)[:2]
        for i in range(16):
            if read("gap", 2) != (i, gap(i)):
                raise ValueError("wrong ternary gap")
            data[f"P{i+1}"] = read(f"P{i+1}", 5)[:2]
        path = read("path", 2)
        if path != tuple(a + b for a, b in zip(base, data["P16"])):
            raise ValueError("wrong path total")
        return data, base

    small, lower_base = scale()
    lower_end = read("extension", 2)
    read("suffix", 5)
    variants, = read("variants", 1)
    big, upper_base = scale()
    comparisons, exceptions = read("comparison", 2)
    short = read("short", 2)
    if short != read("short", 2):
        raise ValueError("different short ticks")
    path = read("extension", 2)
    if next(lines, None) is not None or exceptions != 2:
        raise ValueError("incomplete comparison")
    counts = lengths()
    delta = tuple(b - a + pad for a, b, pad in zip(small["T"], big["T"], (40, 1487)))
    paired = counts.pop("P17")
    for name, n in counts.items():
        extra = (28, 912) if name == "P16" else (0, 0)
        expected = tuple(a + n*d + e for a, d, e in zip(small[name], delta, extra))
        if big[name] != expected:
            raise ValueError(f"wrong cost at {name}")
    for j, correction in enumerate((3*28 - 2, 3*912 - 82)):
        expected = lower_end[j] - lower_base[j] + paired*delta[j] + correction + 2*short[j]
        if path[j] - upper_base[j] != expected:
            raise ValueError("wrong extension cost")
    return dict(heads=path[0], beta=path[1], paired_ticks=paired, shift=delta,
                events_p16=comparisons, exceptions_p16=exceptions, variants=variants,
                insertions=2, short=short)


def inspect(term):
    prefix = family(term)
    if prefix is None:
        return None
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "clock"
        src = Path(__file__).with_suffix(".cc")
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", src, "-o", exe],
                       check=True)
        proc = subprocess.run([exe], stdout=subprocess.PIPE, text=True)
        if proc.returncode == 2:
            return None
        proc.check_returncode()
    stats = check(proc.stdout.splitlines())
    stats["beta"] += prefix
    return stats


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    result = inspect(parse(parser.parse_args().bits))
    if result is None:
        raise SystemExit("No bound established.")
    for name, value in result.items():
        print(name, value)
    print("If a normal form exists its head path exceeds the reported descent count.")
