"""Search for an equivalent factor by treating a closed subterm as an atom. Note 104."""

import argparse
import csv
import json
from pathlib import Path

import blc
import call_table
import head_normal
from algebra import free
from demand import contract
from induction import split
from nonerasing import nonerasing

ATOM = -1
OUT = Path(__file__).parent / "results/branches"


def replace(t, q):
    if t == q:
        return ATOM
    if type(t) == int:
        return t
    return tuple(replace(v, q) for v in t)


def signature(q):
    # A closed lambda exposing its first parameter with no intervening binder.
    s = head_normal.signature(q, 10000)
    if s and s.binders == s.variable == 1:
        return s


def skeleton(t, limit=128):
    """Normalize on a fresh opaque atom. Require a rigid first operand at its calls."""
    steps = calls = bare = 0
    fuel = 10000

    def visit(t):
        nonlocal steps, calls, bare, fuel
        fuel -= 1
        if fuel < 0:
            raise ValueError
        h, xs = split(t)
        while type(h) != int and xs:
            if steps >= limit:
                raise ValueError
            steps += 1
            t = contract(t)
            h, xs = split(t)
        if type(h) != int:
            visit(h[0])
            return False
        rigid = [visit(v) for v in xs]
        if h == ATOM:
            if not xs:
                bare += 1
                return False
            if not rigid[0]:
                raise ValueError
            calls += 1
        return True

    visit(t)
    return dict(steps=steps, calls=calls, bare=bare)


def prefix(t):
    for i in range(65):
        if type(t) == int:
            return
        if len(t) == 1:
            return i, t
        if i < 64 and len(blc.encode(t)) < 12000:
            t = contract(t)
        else:
            return


def candidates(t):
    todo = list(t)
    seen = set()
    while todo:
        u = todo.pop()
        if type(u) == int or u in seen:
            continue
        seen.add(u)
        if not free(u):
            yield u
        todo.extend(u)


def search(t):
    if free(t):
        return
    try:
        row = prefix(t)
        if not row:
            return
        steps, u = row
        if not nonerasing(u):
            return
        for q in sorted(candidates(u), key=lambda q: -len(blc.encode(q)))[:32]:
            try:
                data = skeleton(replace(u, q))
                if not data["calls"]:
                    continue
                sig = signature(q)
                if sig:
                    return dict(cut=steps, factor=blc.encode(q), head=list(sig), **data)
            except ValueError:
                continue
    except (ValueError, RecursionError):
        return


def panel():
    report = []
    for n in (45, 46):
        with (OUT / f"remaining{n}.csv").open() as f:
            for row in csv.DictReader(f):
                if row["head"] != "halt":
                    continue
                s = row["input"]
                proof = search(blc.parse(s))
                if proof:
                    q = blc.parse(proof["factor"])
                    answer = call_table.search(q)
                    report.append(dict(input=s, equivalence=proof, table=answer))
                    print(
                        s, len(proof["factor"]), proof["calls"], proof["head"], answer
                    )
    return report


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    path = OUT / "factors.json"
    data = json.dumps(panel(), indent=2) + "\n"
    if args.write:
        path.write_text(data)
    elif data != path.read_text():
        raise ValueError("factor discrepancy")
