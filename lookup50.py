"""Per-source native replay and exact residual pages for 45..50. Note 142."""

import csv
import ctypes
import hashlib
import json
import struct
from bisect import bisect_left, bisect_right
from pathlib import Path

import blc
from lookup_pages import Pages

ROOT = Path(__file__).resolve().parent
DATABASE = ROOT / "build/sweep50.blcdb"
MODES = ("head", "full")
VALUE = ("unknown", "halt", "diverge")
FILTER = {
    -1: ("halt", "census"),
    0: ("halt", "filter"),
    2: ("diverge", "productive prefix"),
    3: ("diverge", "pump"),
    4: ("diverge", "recurring demand"),
    6: ("diverge", "productive prefix after simplification"),
    7: ("diverge", "pump after simplification"),
    8: ("diverge", "recurring demand after simplification"),
}


def fingerprint():
    return hashlib.sha256(
        b"\0".join(
            (ROOT / path).read_bytes()
            for path in ("lookup50.cc", "filter.cc", "census.cc")
        )
    ).hexdigest()


def contributions(path):
    if path is not None and Path(path).is_file():
        with Path(path).open() as stream:
            for row in csv.DictReader(stream):
                b, m, v, method = (
                    row[k] for k in ("input", "mode", "verdict", "method")
                )
                blc.parse(b)
                if (
                    not 45 <= len(b) <= 50
                    or m not in MODES
                    or v not in VALUE[1:]
                    or not method
                ):
                    raise ValueError(("invalid decision", row))
                yield b, m, v, f"{Path(path).parent.name}/{Path(path).name} {method}"


def published_clocks():
    """Keep long decimal strings intact, including beyond Python's int limit."""
    path = ROOT / "results/sweep"
    clocks = {}
    for n in range(45, 51):
        for r in json.loads((path / f"times{n}.json").read_text())["top"]:
            clocks[r["bits"]] = {"decimal": r["steps"], "digits": len(r["steps"])}
        for r in json.loads((path / f"extra{n}.json").read_text())["intervals"]:
            clocks[r["bits"]] = {
                k: r[k] for k in ("lower", "upper", "exp", "digits", "last20")
            }
    return clocks


class Sweep:
    def __init__(self):
        if not DATABASE.is_file():
            raise FileNotFoundError("Run python3 build_lookup50.py first")
        self.table = Pages(DATABASE, "sweep50")
        try:
            sha = fingerprint()
            if self.table.meta["native"] != sha:
                raise ValueError("Native sources changed, rerun build_lookup50.py")
            lib = ctypes.CDLL(str(DATABASE.with_name(f"lookup50-{sha}.so")))
            self.measure = lib.lookup50
            self.measure.argtypes = [
                ctypes.c_uint64,
                ctypes.c_int,
                ctypes.POINTER(ctypes.c_int),
            ]
            self.measure.restype = ctypes.c_int
            self.first = self.table.meta["first"]
            self.clocks = published_clocks()
        except BaseException:
            self.close()
            raise

    def close(self):
        self.table.close()

    def residual(self, n, x, mode):
        key = ((2 + mode) << n) | x
        i = bisect_right(self.first, key) - 1
        if i >= 0:
            page = self.table.page(i)

            def entry(j):
                return struct.unpack_from("<Q", page, 8 * j)[0]

            count = len(page) // 8
            j = bisect_left(range(count), key << 3, key=entry)
            if j < count and (word := entry(j)) >> 3 == key:
                return VALUE[word & 3], "follow-up" if word & 4 else "sweep ledger"
        raise ValueError(("missing residual", n, x, MODES[mode]))

    def lookup(self, b):
        n = len(b)
        x = int(b, 2)
        out = (ctypes.c_int * 5)()
        if self.measure(x, n, out):
            raise ValueError(("invalid native replay", b))
        answers = {}
        phases = {}
        for i, m in enumerate(MODES):
            answers[m], phases[m] = (
                self.residual(n, x, i) if out[i] == 1 else FILTER[out[i]]
            )
        costs = {
            k: v
            for k, v in zip(
                ("head_steps", "normal_order_steps", "nf_bits"), out[2:], strict=True
            )
            if v >= 0
        }
        if b in self.clocks:
            costs["head_clock"] = self.clocks[b]
        return answers, {"sweep": phases, **costs}
