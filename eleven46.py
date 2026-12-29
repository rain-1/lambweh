"""Interleave head contraction with max-plus grade inference. Note 216."""

import csv
from functools import cache
from pathlib import Path
from blc import parse

SOURCE = "0100011001101000011000000111100111001111000110"


class Node:
    def __init__(self, a):
        self.a = a
        self.free = max(0, max(x + 1 if type(x) is int else x.free for x in a) - (len(a) == 1))


def search(t, p=1, q=2, depth=24, budget=5000, full=True, stats=False):
    """Prove divergence. False means unknown. Use full=False for weak head."""

    if any(type(i) is not int or i <= 0 for i in (p, q, budget, depth)):
        raise ValueError("positive integer weights and limits required")

    @cache
    def make(*a):
        if make.cache_info().misses > 2 * budget:
            raise TimeoutError
        return Node(a)

    def convert(t):
        return t if type(t) is int else make(*map(convert, t))

    @cache
    def sub(t, u, d=0):
        if type(t) is int:
            return lift(u, d) if t == d else t - (t > d)
        return make(*(sub(x, u, d + (len(t.a) == 1)) for x in t.a))

    @cache
    def lift(t, d, k=0):
        if d == 0:
            return t
        if type(t) is int:
            return t + d if t >= k else t
        return make(*(lift(x, d, k + (len(t.a) == 1)) for x in t.a))

    @cache
    def head(t):
        if type(t) is int or len(t.a) == 1:
            return None
        f, a = t.a
        if type(f) is int:
            return None
        if len(f.a) == 1:
            return sub(f.a[0], a)
        u = head(f)
        return make(u, a) if u is not None else None

    zero = 0, {}

    def solve(t, b, r=0):
        # Only the innermost r slots may assume finite grades. Free names
        # encountered on descending through a top-level lambda are rigid.
        if type(t) is int:
            return (0, {t: 0}) if t < r else None
        return run(t, b, min(r, t.free))

    @cache
    def run(t, b, r):
        if run.cache_info().misses > budget:
            raise TimeoutError
        if len(t.a) == 1:
            g = solve(t.a[0], b, r + 1)
            if g is None or (full and g == zero):
                return g
            c, terms = g
            if terms.get(0, -q) > -q:
                return None
            return (c + p if c else 1), {i - 1: n + p for i, n in terms.items() if i}
        f, arg = t.a
        op = solve(f, b, r)
        if op is not None:
            if op == zero:
                return op
            val = solve(arg, b, r)
            if val is not None:
                a, x = op
                c, y = val
                terms = {i: k - p for i, k in x.items()}
                for i, k in y.items():
                    terms[i] = max(terms.get(i, k - q), k - q)
                return max(0, a - p, c - q), terms
        # Try a head contraction here only if syntax alone gave no bound.
        # All positive verdicts use finite proofs, even on looping inputs.
        if b:
            u = head(t)
            if u is not None:
                return solve(u, b - 1, r)
        return None

    try:
        t = convert(t)
        for i in range(31):
            if solve(t, depth) == zero:
                if stats:
                    print("prefix", i)
                return True
            if type(t) is int:
                break
            if len(t.a) == 1:
                if not full:
                    break
                t = t.a[0]
            else:
                t = head(t)
                if t is None:
                    break
        return False
    except (TimeoutError, RecursionError):
        return False
    finally:
        if stats:
            print("calls", run.cache_info().misses, make.cache_info().misses)
        for f in (make, sub, lift, head, run):
            f.cache_clear()


def decide(bits):
    """Return 'head' or 'full' for proofs of divergence, None if inconclusive."""
    t = parse(bits)
    for p, q in [(1, 2), (1, 3), (1, 1), (3, 2)]:
        if search(t, p, q):
            return "head" if search(t, p, q, full=False) else "full"
    return None


def controls():
    import feedback46 as earlier
    from stack_grade import grade
    from strict46 import K, L
    from refine import lift

    earlier.controls()
    earlier.check(earlier.F(earlier.T), earlier.F(earlier.B(earlier.L(earlier.T))))

    def f(x):
        return x, L(x)

    def d(x):
        return (f((lift(x, 1), 0)),)

    def b(x):
        return (d((lift(x, 1), K(f(0)))),)

    def j(x):
        return f(f(b(x)))

    u = (K(j(f(0))),)
    goal = j(f(L(u)))
    for t, expected in [(L(0), (2, {0: 1})), (f(0), (0, {0: -1})),
                        (d(0), (1, {0: -1})), (b(0), (2, {0: -1})),
                        (j(0), (0, {0: -3})), (u, (2, {})), (goal, (0, {}))]:
        got = grade(t, 1, 2)
        if got != expected:
            raise ValueError(("grade", got, expected))

    ident = (0,)
    dup = ((0, 0),)
    omega = dup, dup
    for t, weak, full in [(omega, True, True), ((omega,), False, True),
                          (((ident,), omega), False, False),
                          (((0, omega),), False, False),
                          ((dup, ident), False, False),
                          (((ident,), (0, 0)), False, False)]:
        if search(t, 1, 1, full=False) != weak or search(t, 1, 1) != full:
            raise ValueError("regression")
    if not search(parse(SOURCE), stats=True) or decide(SOURCE) != 'full':
        raise ValueError("case 11")
    print("Hand grades and automatic case 11 proof checked.")


def panel():
    for n in (46, 49):
        proved = {'head': [], 'full': []}
        path = Path(__file__).parent / 'results' / 'round214' / f'remaining{n}.csv'
        with path.open() as fp:
            for r in csv.DictReader(fp):
                proof = decide(r["input"])
                if proof:
                    if proof == "head" and r["head"] == "halt":
                        raise ValueError("weak-head conflict")
                    proved[proof].append(int(r["specialist"] or r["row"]))
        print(n, proved, flush=True)


if __name__ == "__main__":
    import sys
    controls()
    if sys.argv[1:] == ["--panel"]:
        panel()
