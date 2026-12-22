"""Exact BLC lookup and optional local contributions. See reports 76 and 142."""

import argparse
import csv
import gzip
import json
import sqlite3
import struct
import sys
from bisect import bisect_left, bisect_right
from functools import lru_cache
from pathlib import Path

import blc
from lookup_pages import BLOCK, Pages

ROOT = Path(__file__).resolve().parent
CHURCH = ROOT / "build/church.blcdb"
SWARM = ROOT / "results/swarm/decisions.csv"
INTERSECTIONS = ROOT / "results/intersections/decisions.csv"
RANKS = ROOT / "results/ranks"
COMPRESSED = ROOT / "results/compressed"
PARAMETERIZED = ROOT / "results/parameterized"
UNBOUNDED = ROOT / "results/unbounded"
WIDTH = ROOT / "results/width"
HALTING = ROOT / "results/halting"
UNKNOWN = "unknown"


@lru_cache(maxsize=16384)
def offset(n, k, i):
    count = blc.count
    return (
        int(n <= k + 1)
        + count("bits", n - 2, k + 1)
        + sum(count("bits", a, k) * count("bits", n - 2 - a, k) for a in range(2, i))
    )


def position(t, k=0):
    """Length and zero-based ordinal. Keep leading zeros significant."""
    if type(t) == int:
        return t + 2, 0
    i, x = position(t[0], k + (len(t) == 1))
    if len(t) == 1:
        return i + 2, int(i + 2 <= k + 1) + x
    j, y = position(t[1], k)
    return i + j + 2, offset(i + j + 2, k, i) + x * blc.count("bits", j, k) + y


def numeral(t):
    if type(t) != tuple or len(t) != 1 or type(t[0]) != tuple or len(t[0]) != 1:
        return
    t = t[0][0]
    n = 0
    while type(t) == tuple and len(t) == 2 and t[0] == 1:
        n += 1
        t = t[1]
    if t == 0:
        return n


class Index:
    def __init__(
        self,
        church=CHURCH,
        overlay=None,
        closed=ROOT / "results/closed.blcdb",
        *,
        through50=False,
        swarm=SWARM,
        intersections=True,
        ranks=True,
        compressed=True,
        parameterized=True,
        unbounded=True,
        width=True,
        halting=True,
    ):
        self.closed = Pages(closed, "closed")
        self.church = (
            Pages(church, "church") if church and Path(church).exists() else None
        )
        self.extra = {}
        for name in ("remaining45", "remaining46", "iterate-proofs"):
            with (ROOT / f"results/{name}.csv").open() as f:
                for r in csv.DictReader(f):
                    self.extra[r["input"]] = (
                        (r["head"], r["full"]) if "head" in r else ("halt", "halt")
                    )
        # Later proofs extend the archived frontiers without changing their digests.
        self.proofs = {}
        legacy = ("model_flow", "learn_flow")
        for folder in (
            *legacy,
            "grammars",
            "branches",
            "fans",
            "stacks",
            "towers",
            "arguments",
            "returns",
            "composition",
            "optional",
        ):
            path = f"{folder}/proofs.json"
            for r in json.loads((ROOT / "results" / path).read_text()):
                value = "diverge" if folder in legacy else r["verdict"]
                self.proofs.setdefault(r["input"], []).append((r["mode"], value, path))
        path = "branches/panel47.jsonl.gz"
        with gzip.open(ROOT / "results" / path, "rt") as f:
            for b, sig, p in map(json.loads, f):
                if sig[0] < 0:
                    raise ValueError(b)
                self.extra[b] = ("halt", UNKNOWN)
                if p:
                    value = {
                        "finite_calls": "halt",
                        "cyclic_calls": "diverge",
                        "branch_words": "diverge",
                    }[p["rule"]]
                    self.proofs.setdefault(b, []).append(("full", value, path))
        # Opt-in only. Replaying a historical survey should never draw on its
        # own output, even on a workstation with the new cache installed.
        self.sweep = None
        self.ranks = {}
        self.rank_sources = {}
        self.rank_bounds = {}
        self.width_bounds = {}
        self.normal_costs = {}
        if through50:
            from lookup50 import Sweep, contributions

            for b, m, value, source in contributions(swarm):
                self.proofs.setdefault(b, []).append((m, value, source))
            if intersections and swarm == SWARM:
                folders = [INTERSECTIONS.parent]
                if ranks:
                    folders.append(RANKS)
                    if compressed:
                        folders.append(COMPRESSED)
                        if parameterized:
                            folders.append(PARAMETERIZED)
                            if unbounded:
                                folders.append(UNBOUNDED)
                                if width:
                                    folders.append(WIDTH)
                                    if halting:
                                        folders.append(HALTING)
                                w = json.loads((UNBOUNDED / "width.json").read_text())
                                self.width_bounds[w["input"]] = w["lower"]
                            with (PARAMETERIZED / "normal.csv").open() as f:
                                self.normal_costs = {
                                    r["input"]: (
                                        int(r["normal_order"]),
                                        int(r["normal_bits"]),
                                    )
                                    for r in csv.DictReader(f)
                                }
                            with (PARAMETERIZED / "improvements.csv").open() as f:
                                self.rank_bounds = {
                                    r["input"]: int(r["new_lower"])
                                    for r in csv.DictReader(f)
                                }
                            for p in json.loads(
                                (PARAMETERIZED / "forks.json").read_text()
                            ):
                                b = p["input"]
                                self.rank_bounds[b] = max(
                                    self.rank_bounds.get(b, 0), p["excluded"] + 1
                                )
                if HALTING in folders:
                    with (HALTING / "normal.csv").open() as f:
                        self.normal_costs.update(
                            {
                                r["input"]: (
                                    int(r["normal_order"]),
                                    int(r["normal_bits"]),
                                )
                                for r in csv.DictReader(f)
                                if r["normal_order"]
                            }
                        )
                for folder in folders:
                    if (folder / "types.csv").is_file():
                        with (folder / "types.csv").open() as f:
                            for r in csv.DictReader(f):
                                b, k = r["input"], int(r["rank"])
                                if self.ranks.setdefault(b, k) != k:
                                    raise ValueError(("conflicting ranks", b))
                                self.rank_sources[b] = f"{folder.name}/types.csv"
                    for b, m, value, source in contributions(folder / "decisions.csv"):
                        self.proofs.setdefault(b, []).append((m, value, source))
                        if source.endswith("-strong"):
                            self.proofs[b].append(
                                ("strong_normalization", "yes", source)
                            )
                    paths = folder / "paths.json"
                    if paths.is_file():
                        from intersection_paths import verify

                        for b, cert in json.loads(paths.read_text()).items():
                            self.proofs.setdefault(b, []).append(
                                (
                                    "strong_normalization",
                                    verify(b, cert),
                                    f"{folder.name}/paths.json",
                                )
                            )
            self.sweep = Sweep()
        self.db = None
        if overlay:
            self.db = sqlite3.connect(overlay)
            self.db.execute(
                "CREATE TABLE IF NOT EXISTS evidence(bits TEXT,kind TEXT,value TEXT,source TEXT,PRIMARY KEY(bits,kind,source)) WITHOUT ROWID"
            )

    def __enter__(self):
        return self

    def close(self):
        if self.sweep:
            self.sweep.close()
        if self.db:
            self.db.close()
        if self.church:
            self.church.close()
        self.closed.close()

    def __exit__(self, *args):
        self.close()

    def _code(self, n, k):
        key = (1 << n) | k
        i = bisect_right(self.closed.meta["first"], key) - 1
        if i < 0:
            return 0
        block = self.closed.page(i)

        def entry(j):
            return struct.unpack_from("<Q", block, 8 * j)[0]

        j = bisect_left(range(len(block) // 8), key * 8, key=entry)
        if j == len(block) // 8:
            return 0
        x = entry(j)
        return x % 8 if x >> 3 == key else 0

    def _closed(self, b):
        n = len(b)
        if n > 44:
            return self.extra.get(
                b, ("halt" if b.startswith("00") else UNKNOWN, UNKNOWN)
            )
        k = int(b, 2)
        code = self._code(n, k)
        # λ^j.t has a full normal form iff t does. Its weak head tells
        # us nothing about t, so use the separate short-term inventory.
        pad = code if n >= 42 else self._code(44 - n % 2, k)
        return (
            "diverge" if code == 2 else "halt",
            ("halt", "diverge", "diverge", UNKNOWN)[pad],
        )

    def _function(self, b, t):
        n = len(b)
        if n > 44 or self.church is None:
            return {"always": UNKNOWN}
        index = self.church
        meta = index.meta
        _, r = position(t)

        def read(kind):
            start, width = meta["tables"][kind + str(n)]
            p, i = divmod(r * width, BLOCK)
            page = index.page(start + p)
            return page[i] if width == 1 else struct.unpack_from("<H", page, i)[0]

        data = {"rank": r}
        code = str(read("s"))
        if n <= 38:
            row = meta["small"][code]
            if n <= 32:
                data["domain"], always, data["eventual"], rule, k = row
                if b in meta["domains"]:
                    data["domain_detail"] = meta["domains"][b]
            else:
                always, rule, k = row
            if n <= 37 and always == "yes":
                record = read("r")
                data["record"] = record
                data["stratum"], data["layer"] = meta["laws"][str(record)]
        else:
            always, rule, k = meta["labels"][str(n)][code]
            if rule == "by-rank":
                always, rule, k = meta["details"][str(n)][str(r)]
        data.update(always=UNKNOWN if always == "open" else always, rule=rule)
        if k != "":
            data["ledger_input"] = int(k)
        return data

    def lookup(self, b):
        t = blc.parse(b)
        head, full = self._closed(b)
        row = {"bits": b, "head": head, "full": full, **self._function(b, t)}

        def merge(kind, v, source):
            if row[kind] not in (v, UNKNOWN):
                raise ValueError((b, kind, row[kind], v, source))
            if row[kind] == UNKNOWN:
                row[kind] = v
                row.setdefault("evidence", {})[kind] = source

        if self.sweep and 45 <= len(b) <= 50:
            decisions, details = self.sweep.lookup(b)
            row.update(details)
            for kind, value in decisions.items():
                if value != UNKNOWN:
                    merge(kind, value, details["sweep"][kind])
        for kind, value, path in self.proofs.get(b, ()):
            if kind == "strong_normalization":
                row.setdefault(kind, UNKNOWN)
            merge(kind, value, path)
        if b in self.normal_costs:
            row["normal_order_steps"], row["nf_bits"] = self.normal_costs[b]
        if b in self.width_bounds:
            row["first_domain_width_lower_if_typable"] = self.width_bounds[b]
        if b in self.rank_bounds and b not in self.ranks:
            row["intersection_rank_lower_if_typable"] = self.rank_bounds[b]
        if b in self.ranks:
            row["intersection_rank"] = self.ranks[b]
            row.setdefault("strong_normalization", UNKNOWN)
            merge("strong_normalization", "yes", self.rank_sources[b])
            merge("full", "halt", self.rank_sources[b])
        if self.db:
            for k, v, s in self.db.execute(
                "SELECT kind,value,source FROM evidence WHERE bits=?", (b,)
            ):
                merge(k, v, s)
        if row["head"] == "diverge":
            merge("full", "diverge", "head")
            merge("always", "no", "head")
        if row["full"] == "halt" or row["always"] == "yes":
            merge("head", "halt", "normal form or universal numeral output")
        if row["always"] == "yes" and row.get("domain", "total") not in (
            "total",
            "open",
        ):
            raise ValueError("incompatible domain")
        return row

    def add(self, b, kind, value, source):
        """Add a reviewed assertion to an explicitly selected local overlay."""
        if not self.db:
            raise ValueError("select an overlay")
        if not source.strip() or value not in {
            "head": ("halt", "diverge"),
            "full": ("halt", "diverge"),
            "always": ("yes", "no"),
        }.get(kind, ()):
            raise ValueError("missing source or invalid verdict")
        with self.db:
            self.db.execute(
                "INSERT OR IGNORE INTO evidence VALUES (?,?,?,?)",
                (b, kind, value, source),
            )
            if self.derive(b)[kind] != value:
                raise ValueError("contradiction")

    def derive(self, b):
        """One-way transfer for larger inputs, retaining the exact census row."""
        row = self.lookup(b)
        if len(b) <= 44:
            return row

        def infer(h, f, reason):
            if row["head"] not in (h, UNKNOWN) or row["full"] not in (f, UNKNOWN):
                raise ValueError("contradiction with " + reason)
            if h == "diverge":
                if row["always"] == "yes":
                    raise ValueError("diverging operator")
                row["always"] = "no"
            row.update(head=h, full=f, derived=reason)

        t = blc.parse(b)
        if len(t) == 1:
            inner = b
            while inner.startswith("00"):
                inner = inner[2:]
                try:
                    blc.parse(inner)
                except ValueError:
                    break
                f = self.lookup(inner)["full"]
                if f != UNKNOWN:
                    infer("halt", f, "unused binder")
                    break
            return row
        f, x = t
        op = self.lookup(blc.encode(f))
        if op["head"] == "diverge":
            infer("diverge", "diverge", "forced operator")
        elif op["always"] == "yes" and (n := numeral(x)) is not None:
            infer("halt", "halt", "universal Church output")
            row["church_input"] = n
        return row


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="*")
    cli.add_argument(
        "--stdin", action="store_true", help="read one binary term per line"
    )
    cli.add_argument(
        "--through50",
        action="store_true",
        help="use the 45–50 cache from build_lookup50.py",
    )
    cli.add_argument("--overlay", type=Path)
    cli.add_argument(
        "--tail",
        action="store_true",
        help="also prove sufficient weak-head divergence on numeral inputs",
    )
    cli.add_argument("--add", nargs=3, metavar=("KIND", "VALUE", "SOURCE"))
    args = cli.parse_args()
    if bool(args.bits) == args.stdin:
        cli.error("provide terms or use --stdin")
    if args.add and len(args.bits) != 1:
        cli.error("add one reviewed assertion at a time")
    with Index(overlay=args.overlay, through50=args.through50) as index:
        for b in map(str.strip, sys.stdin) if args.stdin else args.bits:
            if args.add:
                index.add(b, *args.add)
            row = index.derive(b)
            if args.tail:
                from chain import church_tail

                flags = church_tail(blc.parse(b))
                row["proved_head_divergence"] = [
                    s for s, v in zip(["0", "1", "2+"], flags, strict=True) if v
                ]
            print(json.dumps(row))
