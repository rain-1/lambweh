"""Replay the public BBλ(42) holdout pilot, with no solver or network dependency."""

import argparse
import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

import algebra
import flow
import induction
import neutral
import normal_size
import refine
import sample_size
import weight
from blc import encode, parse
from digits import Window

DATA = Path(__file__).parent / "results" / "bb42.json"


def source_term(s, named=False):
    """Read the two text columns of the public CSV. Each binder consumes one name."""
    if named:
        if re.search(r"[^a-z().\\\s]", s):
            raise ValueError(s)
    elif re.search(r"[^1-9()\\\s]", s):
        raise ValueError(s)
    chars = "".join(s.split())

    def expr(i, env):
        t = None
        while i < len(chars) and chars[i] != ")":
            c = chars[i]
            i += 1
            if c == "(":
                a, i = expr(i, env)
                if chars[i] != ")":
                    raise ValueError(s)
                i += 1
            elif c == "\\":
                if named:
                    x = chars[i]
                    if chars[i + 1] != ".":
                        raise ValueError(s)
                    i += 2
                else:
                    x = "?"
                v, i = expr(i, x + env)
                a = (v,)
            else:
                a = env.index(c) if named else int(c) - 1
            t = a if t is None else (t, a)
        if t is None:
            raise ValueError(s)
        return t, i

    t, i = expr(0, "")
    if i != len(chars) or parse(encode(t)) != t:
        raise ValueError(s)
    return t


def sheet(path):
    with open(path, encoding="utf-8-sig", newline="") as stream:
        for row in csv.reader(stream):
            if not row or not row[0].isdigit():
                continue
            t = source_term(row[2])
            if source_term(row[1], True) != t:
                raise ValueError(row[0])
            yield int(row[0]), encode(t), row[3]


def normal(t, interval=False, extra=False):
    b, n, m, w = neutral.calculate(t, scalar=Window if interval else int)
    result = {"rule": "normal", "shapes": n, "maps": m, "slots": w}
    if interval:
        if not (b.lo > 0 and len(str(b.lo)) == len(str(b.hi))):
            raise ArithmeticError("need tighter enclosure")
        result.update(
            lo=b.lo,
            hi=b.hi,
            exp=b.exp,
            digits=b.exp + len(str(b.lo)),
            last20=str(b.tail).zfill(20),
        )
        if sample_size.check(t, Window.modulus) != b.tail:
            raise ValueError("residue")
        old = Window.precision
        try:
            Window.precision = 90
            v = neutral.calculate(t, scalar=Window)[0]
            diff = b.exp - v.exp
            if not (
                0 <= diff <= 90 and b.lo * 10**diff <= v.lo <= v.hi <= b.hi * 10**diff
            ):
                raise ValueError("enclosure")
        finally:
            Window.precision = old
    else:
        if sample_size.check(t) != b:
            raise ValueError("size mismatch")
        result.update(size=b)
        if extra:
            a = normal_size.trees(t)
            if a.bits != b or normal_size.closures(t) != a:
                raise ValueError("normal order")
            result["normal_order_steps"] = a.steps
    return result


def verify(b, p):
    if len(b) != 42:
        raise ValueError("not a 42-bit term")
    t = parse(b)
    if p is None:
        return "unclassified"
    rule = p["rule"]
    if rule == "normal":
        if normal(t, "digits" in p, "normal_order_steps" in p) != p:
            raise ValueError(b)
        return "normal"
    if rule == "algebra":
        ok = algebra.validate(b, p)
    elif rule == "flow":
        ok = flow.check(b) == p
    elif rule == "weight":
        ok = weight.prove(b) == p
    elif rule == "peel":
        ok = induction.search(b) == p
    elif rule == "duplicate":
        r = refine.prove(b)
        ok = r.status == "duplicate" and r.steps == p["steps"]
    else:
        raise ValueError(rule)
    if not ok:
        raise ValueError(b)
    return "diverges"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ids", type=int, nargs="*", help="holdout numbers, default all")
    parser.add_argument(
        "--csv", type=Path, help="also check both term columns against a downloaded CSV"
    )
    parser.add_argument("--term", help="try full normalization of any closed BLC term")
    parser.add_argument(
        "--interval", action="store_true", help="use interval arithmetic with --term"
    )
    a = parser.parse_args()
    if a.term:
        t = parse(a.term)
        try:
            print(normal(t, a.interval))
        except (RecursionError, OverflowError):
            print("unknown (resource bound)")
        return
    data = json.loads(DATA.read_text())
    rows = {r["id"]: r for r in data["cases"]}
    if len(rows) != 113 or len(data["cases"]) != 113:
        raise ValueError("invalid snapshot")
    if len({r["bits"] for r in rows.values()}) != 113:
        raise ValueError("duplicate terms")
    if a.csv:
        src = {i: (bits, status) for i, bits, status in sheet(a.csv)}
        if len(src) != 435:
            raise ValueError("unexpected sheet length")
        if {i for i, (_, s) in src.items() if s not in ("Diverges", "Halts")} != set(
            rows
        ):
            print("The current unresolved list differs from the snapshot.")
        for i, r in rows.items():
            b, status = src[i]
            if r["bits"] != b:
                raise ValueError(f"source mismatch at {i}")
            if status != r["status"]:
                print(f"#{i} sheet status changed to {status!r}")
    stats = Counter()
    for i in a.ids or rows:
        r = rows[i]
        p = r["proof"]
        ans = verify(r["bits"], p)
        stats[ans] += 1
        if a.ids:
            print(i, r["bits"], ans, p if ans == "normal" else (p or {}).get("rule"))
    print(dict(stats))


if __name__ == "__main__":
    sys.setrecursionlimit(7000)
    main()
