"""Induction depth bounds for the 47/48-bit archive. See note 205.

python3 -BO archive48.py [--list]
"""
import csv
import sys
from collections import Counter
from pathlib import Path

import blc
import iterate_classes as ic
from nf_reduce import goals
from refine import beta

DIR = Path(__file__).parent / "results/archive47"
D = (((1, (1, 0)),),)
M = ((0, 0),)
L = (((0, D), 0),)
S = (((0, L), 0),)
A = ((0, ((0, (0, 1)),)),)
F = ((0, (((0, (1, D)), 0),)),)
B = ((0, (((1, (0, D)), 0),)),)
EXACT = {(47, 50): (L, A), (47, 138): (M, F), (47, 139): (M, B),
         (48, 45): (M, S)}


def require(ok, label):
    if not ok:
        raise ValueError(label)


def depth(t, limit=3000):
    """Longest chain of actual induction rules, counting memoized premises."""
    if len(blc.encode(t)) > 256:
        return None
    for policy in ic.POLICIES:
        trace = {}
        proof = ic.attempt(t, policy, limit, trace=trace)
        if proof:
            require(len(trace) == proof["judgments"] <= 3000, "table size")
            require(sum(flag for flag, _ in trace.values()) == proof["invariants"],
                    "induction count")
            heights = {}
            for key, (flag, children) in trace.items():
                require(len(children) <= 512, "out-degree")
                heights[key] = flag + max((heights[c] for c in children), default=0)
            return max(heights.values(), default=0)


def contract(t, parallel):
    """One normal-order step or one simultaneous development of old redexes."""
    if type(t) is int:
        return t
    if len(t) == 1:
        return (contract(t[0], parallel),)
    f, x = t
    if type(f) is tuple and len(f) == 1:
        if parallel:
            return beta(contract(f[0], True), contract(x, True))
        return beta(f[0], x)
    left = contract(f, parallel)
    return left, contract(x, parallel) if parallel or left == f else x


def shallow(t):
    """Return a successful replay policy, step count and depth, or None."""
    d = depth(t)
    if d is not None and d <= 2:
        return "direct", 0, d
    seen = {t}
    for parallel, limit in ((False, 12), (True, 6)):
        u = t
        for j in range(1, limit + 1):
            u = contract(u, parallel)
            if len(blc.encode(u)) > 256:
                break
            if u in seen:
                continue
            seen.add(u)
            d = depth(u, 300)
            if d is not None and d <= 2:
                return "parallel" if parallel else "normal", j, d


def certify(n, i, g):
    t = blc.parse("00" + g)[0]
    if (n, i) in EXACT:
        require(t == EXACT[n, i], (n, i))
        return "square" if n == 48 else "algebra"
    if shallow(t):
        return "shallow"


def check_clock():
    # Independent one-based readback for the fourth-power size formula.
    from formal.square.independent import decode, encode, normal, numeral
    d, b = map(lambda t: decode(blc.encode(t)), (D, B))
    def u(x):
        return (((x, (1, d)), 1),)
    y = u(u(b))
    require(normal((b,)) == (b,), "B normal")
    for j in range(1, 7):
        output = normal((numeral(j), y))
        size = 2 + 2 * 4**j + 124 * (4**j - 1) // 3 + j * 4**(j-1)
        require(len(encode(output)) == size, (j, len(encode(output)), size))
    # Small C_a, C_n controls for U_{C_a} C_n = C_(n^(2^(an))).
    for a, n in [(1, 2), (2, 1), (1, 3)]:
        require(normal((u(numeral(a)), numeral(n))) == numeral(n ** (2 ** (a*n))),
                ("update", a, n))


def main():
    sys.setrecursionlimit(20000)
    check_clock()
    for n in (47, 48):
        before, after = Counter(), Counter()
        changes = []
        with (DIR / f"{n}.csv").open() as fp:
            for i, row in enumerate(csv.DictReader(fp), 1):
                g = row["exceptional_goal"]
                t = blc.parse(row["input"])
                require(len(row["input"]) == n and list(map(blc.encode, goals(t))) == [g],
                        ("source", n, i))
                u = blc.parse("00" + g)[0]
                d = depth(u)
                before[d] += 1
                kind = certify(n, i, g)
                after[kind] += 1
                if kind in ("algebra", "square"):
                    require(t == (u if n == 47 else (u,)), ("wrapper", n, i))
                if kind == "shallow" and (d is None or d > 2):
                    changes.append((i, *shallow(u)))
                if "--list" in sys.argv:
                    print(n, i, d, kind or "-", g)
        print(n, "initial", dict(before), "bounds", dict(after))
        print("extra", changes)


if __name__ == "__main__":
    main()
