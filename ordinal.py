"""Audit possible ordinal records from ordinal.cc. See note 97."""

import argparse
import csv
from collections import Counter
from pathlib import Path
import subprocess
import sys
import tempfile

import blc
import flow
from lookup import Index

Z, S, L, P = -1, -2, -3, -4
I = (0,)
ZERO = ((0,),)
TWO = (((1, (1, 0)),),)
FINITE = {6: 1, 18: 2, 23: 3}
OMEGA = {27: 0, 32: 1, 37: 2, 42: 3}


def record(n):
    if n in FINITE:
        if n == 6:
            return (I,)
        body = 0
        for _ in range(FINITE[n]):
            body = (1, body)
    elif n in OMEGA:
        body = (2, (((0, 2), 1),))
        for _ in range(OMEGA[n]):
            body = 1, body
    else:
        return None
    return (((body,),),)


class Budget(Exception):
    pass


def projected(db, t):
    # All prefixes are necessary weak heads. We can also inline I at
    # syntactically exposed binders before consulting the closed census.
    def fails(x):
        bits = blc.encode(x)
        return len(bits) <= 44 and db.lookup(bits)["head"] == "diverge"

    v = t
    for _ in range(4):
        if fails(v):
            return "lookup"
        if len(v) != 1:
            break
        v = blc.subst(v[0], I)
    v = t
    for _ in range(3):
        v = v, I
        if fails(v):
            return "lookup"
    for k, m in ((0, 0), (1, 0), (2, 0), (3, 1), (4, 0)):
        if flow.analyze(v, k, 2500, m):
            return "flow"


def rigid(v, args, fuel):
    # Closures are (syntax, env). A negative int is an external atom.
    while type(v) != int:
        fuel[0] -= 1
        if fuel[0] < 0:
            raise Budget
        t, env = v
        if type(t) == int:
            v = env[t]
        elif len(t) == 2:
            args.append((t[1], env))
            v = t[0], env
        elif args:
            v = t[0], (args.pop(),) + env
        else:
            return None
    return v


def observe(t, branches, steps=40000):
    # One exact path. None means malformed, 'limit' stops before
    # instantiating the next branch, an integer is a finite endpoint.
    args = [Z, S, L]
    fuel = [steps]
    v = t, ()
    k = 0
    for _ in range(1000):
        h = rigid(v, args, fuel)
        if h == Z and not args:
            return k
        if len(args) != 1 or h not in (S, L):
            return None
        v = args.pop()
        if h == L:
            if not branches:
                return "limit"
            args.append((branches[0], ()))
            branches = branches[1:]
        else:
            k += 1
    raise Budget


def expand(v, fuel, depth=0):
    # Reify with rigid atoms for the external arguments. Environment entries
    # are closed modulo these atoms, so no index lifting is required.
    fuel[0] -= 1
    if fuel[0] < 0:
        raise Budget
    if type(v) == int:
        return v
    t, env = v
    if type(t) == int:
        if t < depth:
            return t
        return expand(env[t - depth], fuel)
    return tuple(expand((a, env), fuel, depth + (len(t) == 1)) for a in t)


def contains(t, x):
    if type(t) == int:
        return t == x
    return any(contains(a, x) for a in t)


def bounded(t, n):
    # Bounds are conditional on being a valid ordinal. At most omega+j
    # beats no earlier record once n > 27+5j.
    args = [Z, S, L]
    fuel = [50000]
    v = t, ()
    k = 0
    limits = 0
    for _ in range(80):
        h = rigid(v, args, fuel)
        if h == Z and not args:
            # The entire symbolic path is independent of every branch.
            return "constant" if n > 27 or k <= sum(i < n for i in FINITE) else None
        if h == P:
            if limits and n > 27:
                if not any(contains(expand(a, [1200]), S) for a in args):
                    return "finite"
            if limits >= 1 and n > 27 + 5 * k:
                parts = [expand(a, [1200]) for a in args]
                if all(not contains(a, L) for a in parts):
                    return "finite-branches"
                # An iteration of successor on a constant zero limit.
                if parts == [(L, (Z,)), S]:
                    return "zero-base"
            return None
        if h not in (S, L) or len(args) != 1:
            return "shape"
        v = args.pop()
        if h == L:
            args.append(P)
            limits += 1
        else:
            k += 1
    raise Budget


def missing(t, n):
    if n <= 6:
        return
    v = t, ()
    args = [Z, S, L]
    for _ in range(80):
        a = expand(v, [1200])
        b = [expand(q, [1200]) for q in args]
        for atom in ([S, Z, L] if n > 27 else [S, Z]):
            if not contains(a, atom) and not any(contains(u, atom) for u in b):
                return "absent"
        if type(v) == int:
            break
        u, env = v
        if type(u) == int:
            v = env[u]
        elif len(u) == 2:
            args.append((u[1], env))
            v = u[0], env
        elif args:
            v = u[0], (args.pop(),) + env
        else:
            break


def numeral_tree(t):
    return t == 0 or type(t) == tuple and len(t) == 2 and all(map(numeral_tree, t))


def classify(db, t, n, status):
    if t == record(n):
        return "record"
    if status >= 0:
        return "open"
    if len(t) == 2 and t[1] == TWO and len(t[0]) == 1 and numeral_tree(t[0][0]):
        return "numeral"
    if status == -3:
        proof = projected(db, t)
        if proof:
            return proof
    for i in (ZERO, (((1, 0),),), TWO):
        try:
            if observe(t, [i] + [ZERO] * 5) is None:
                return "shape"
        except Budget:
            pass
    try:
        proof = bounded(t, n)
        if proof:
            return proof
    except (Budget, RecursionError):
        pass
    try:
        proof = missing(t, n)
        if proof:
            return proof
    except (RecursionError, Budget):
        pass
    return "open"


def audit(db, n, lines):
    counts = Counter()
    for line in lines:
        size, b, status, _ = line.split()
        assert int(size) == n
        bits = format(int(b, 16), f"0{n}b")
        t = blc.parse(bits)
        try:
            ans = classify(db, t, n, int(status))
        except (Budget, RecursionError):
            ans = "open"
        if ans == "open":
            print("open", bits, file=sys.stderr, flush=True)
        counts[ans] += 1
    assert counts["record"] == int(record(n) is not None)
    return counts


def run(limit):
    with tempfile.TemporaryDirectory() as tmp, Index(church=None) as db:
        exe = Path(tmp) / "ordinals"
        subprocess.run(
            [
                "g++",
                "-std=c++17",
                "-O3",
                str(Path(__file__).with_suffix(".cc")),
                "-o",
                exe,
            ],
            check=True,
        )
        for n in range(4, limit + 1):
            proc = subprocess.run(
                [exe, str(n)], text=True, capture_output=True, check=True
            )
            size, total = map(int, proc.stderr.split())
            if (size, total) != (n, blc.count("bits", n)):
                raise ValueError(f"coverage mismatch at {n} bits")
            c = audit(db, n, proc.stdout.splitlines())
            yield dict(bits=n, total=total, screened=total - sum(c.values()), **c)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--through", type=int, choices=range(4, 43), default=38)
    args = parser.parse_args()
    fields = "bits total screened shape lookup flow constant finite finite-branches zero-base absent numeral record open".split()
    out = csv.DictWriter(sys.stdout, fieldnames=fields, restval=0, lineterminator="\n")
    out.writeheader()
    unresolved = 0
    for row in run(args.through):
        out.writerow(row)
        sys.stdout.flush()
        unresolved += row.get("open", 0)
    if unresolved:
        raise SystemExit(f"{unresolved} unresolved candidates")
