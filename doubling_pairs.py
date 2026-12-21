"""Find a pair of indices whose sum doubles on every forced call. Note 140."""

import argparse
import csv
from collections import Counter
from functools import lru_cache
from pathlib import Path

import blc
import indexed
import thin
from algebra import free
from indexed import X, Y, atoms, fill
from induction import split
from refine import beta, simplify


def constructors(t):
    if type(t) == int:
        return
    if len(t) == 1 and atoms(t) == {Y} and not free(fill(rename_marker(t), (0,))):
        yield rename_marker(t)
    for u in t:
        yield from constructors(u)


def rename_marker(t):
    """Rename opaque Y to the context hole X, never a de Bruijn variable."""
    if type(t) == int:
        return X if t == Y else t
    return tuple(map(rename_marker, t))


def reduces(t, target):
    for k in range(7):
        if t == target:
            return k
        if k == 6 or not indexed.bounded(t):
            return
        try:
            u = simplify(t)
        except RecursionError:
            return
        if u == t:
            return
        t = u


@lru_cache(maxsize=16384)
def laws(f):
    if free(f):
        return ()
    for steps, term in indexed.trace(((f, X), Y)):
        h, args = split(term)
        if h != X or len(args) < 2 or args[0] != X:
            continue
        found = []
        for c in dict.fromkeys(constructors(term)):
            # V(x) = F (C x). Both checks permit internal beta steps.
            a = reduces(((f, c), Y), (X, (X, fill(c, Y))))
            if a is None:
                continue
            b = reduces((f, fill(c, c)), c)
            if b is not None:
                found.append((c, steps, a, b))
        return tuple(found)
    return ()


def level(t, f, c):
    u = f
    for i in range(16):
        if t == u:
            return i
        if len(blc.encode(u)) >= len(blc.encode(t)):
            return
        u = (f, fill(c, u))


def search(bits, mode):
    full = mode == "full"
    t = beta(blc.parse("00" + bits)[0], -10) if full else blc.parse(bits)
    for initial, u in indexed.trace(t, 16):
        f, args = split(u)
        if type(f) == int or not args:
            continue
        for c, steps, a, b in laws(f):
            for i, left in enumerate([f, (f, args[0])]):
                if len(args) <= i or (len(args) == i + 1 and not full):
                    continue
                m = level(left, f, c)
                n = level(args[i], f, c)
                if m is not None and n is not None:
                    return initial, steps, a, b, m, n


def run(args):
    proofs = {}
    args.export.mkdir(parents=True, exist_ok=True)
    with (args.export / "pairs.txt").open("w") as out:
        for n in range(45, 51):
            name = f"remaining{n}.csv"
            with (args.source / name).open() as stream:
                rows = thin.update(list(csv.DictReader(stream)), proofs)
            for mode in thin.MODES:
                for bits in thin.goals(rows, mode):
                    if cert := search(bits, mode):
                        print(mode, bits, *cert, file=out)
                        proofs[mode, bits] = "diverge", "pairs"
                rows = thin.update(rows, proofs)
            thin.store_rows(args.export / name, rows)
            print(
                n, len(rows), Counter((r["head"], r["full"]) for r in rows), flush=True
            )
    with (args.source / "specialist46.csv").open() as stream:
        old = thin.update(list(csv.DictReader(stream)), proofs)
    thin.store_rows(args.export / "specialist46.csv", old)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--source", type=Path, required=True)
    cli.add_argument("--export", type=Path, required=True)
    run(cli.parse_args())
