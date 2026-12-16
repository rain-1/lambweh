"""Exact recurrence with projection. Accept a strict subset of Limb BP traces."""

import json
import subprocess
from pathlib import Path

from algebra import free
from blc import encode, parse
from refine import beta


def root(t):
    (body,), x = t
    return beta(body, x)


def numbers(s):
    if s == "-":
        return []
    ns = list(map(int, s.split(",")))
    if min(ns) < 0:
        raise ValueError("negative reference")
    return ns


def derive(t, cert):
    # Every pair in db denotes a genuine beta reduction, possibly reflexive.
    bp, b, kind, before, stem, cycle, *rows = cert.split()
    if bp != "BP" or kind != "H" or free(t) or encode(t) != b:
        raise ValueError("wrong head trace")
    db = []
    for row in rows:
        op, i, j = numbers(row)
        if op == 1:
            pair = i, i
        elif op == 2:
            x, y = db[i]
            pair = (x,), (y,)
        elif op == 3:
            x, y = db[i]
            a, c = db[j]
            pair = (x, a), (y, c)
        elif op == 4:
            x, y = db[i]
            a, c = db[j]
            if y != a:
                raise ValueError("noncomposable")
            pair = x, c
        elif op == 5:
            x, y = db[i]
            pair = x, root(y)
        else:
            raise ValueError("requires exact reductions")
        db.append(pair)

    def walk(x, codes):
        for op in codes:
            if op == 0:
                x = root(x)
            elif op == 4:
                x, _ = x
            elif op >= 5:
                src, dst = db[op - 5]
                if x != src:
                    raise ValueError("wrong source")
                x = dst
            else:
                raise ValueError("not a head projection")
        return x

    pivot = walk(t, numbers(before) + numbers(stem))
    ops = numbers(cycle)
    return 0 in ops and walk(pivot, ops) == pivot


def validate(t, p):
    try:
        return derive(t, p["trace"])
    except (ValueError, IndexError, TypeError, KeyError, RecursionError):
        return False


def discover(t, limb):
    path = Path(limb) / "target/release/limb"
    out = subprocess.check_output(
        [path, "prove", "--blc", encode(t), "--deep", "--json"]
    )
    p = {"rule": "head_path", "trace": json.loads(out).get("cert") or ""}
    if validate(t, p):
        return p


if __name__ == "__main__":
    import sys

    print(json.dumps(discover(parse(sys.argv[2]), sys.argv[1])))
