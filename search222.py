"""Constant towers, triangular calls, and sharper max-plus grades. Note 222."""

import argparse
import csv
from functools import cache
from pathlib import Path
from blc import encode, parse
from eleven46 import Node
from refine import beta, lift, bounded
from induction import split, apply


def search(t, p=1, q=2, depth=8, budget=1800, full=True, stats=False,
           *, rigid=True, sharpen=True):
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
                ans = (max(0, a - p, c - q), terms)
                if sharpen and ans != zero and b:
                    # Seek a pointwise tighter bound even on success.
                    u = head(t)
                    if u is not None:
                        other = solve(u, b-1, r)
                        if other is not None:
                            c2, terms2 = other
                            if c2 <= ans[0] and all(i in terms and terms[i] >= v for i, v in terms2.items()):
                                return other
                return ans
        if full and rigid:
            z = t
            path = []
            while type(z) is not int and len(z.a) == 2:
                path.append(z.a[1])
                z = z.a[0]
            if type(z) is int and z >= r:
                for a in path:
                    if solve(a, b, r) == zero:
                        return zero
                return None
        # Fallback if syntax alone gave no bound.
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


def K(x):
    return (lift(x, 1),)


def delta(x):
    return ((0, lift(x, 1)),)


F = ((((1, 0), ((1, 0), K(0))),),)
G = ((((1, ((0, 0), 1)), delta(0)),),)
I = (0,)


def C(x):
    return F, K(x)


def D(x):
    return F, x


def head_step(t):
    f, args = split(t)
    if type(f) is int or not args:
        return None
    return apply(beta(f[0], args[0]), args[1:])


def carries(t, u, steps=20):
    for _ in range(steps+1):
        if t == u:
            return True
        if t is None or not bounded(t):
            break
        t = head_step(t)
    return False


def orbits(t, depth=10):
    """Family labels denote beta-reachability. 'bad' excludes weak head."""
    @cache
    def infer(x, fuel):
        if x == F:
            return 'atom'
        if type(x) is int or not bounded(x):
            return None
        h, args = split(x)
        if h == G and len(args) >= 2 and args[0] == G:
            b = args[1]
            if carries(((b, b), G), G):
                return 'triangle'
        if len(x) == 1:
            if K(x[0]) == x and infer(x[0], fuel) == 'atom':
                return 'constant'
            return None
        a, b = x
        left = infer(a, fuel)
        if left in ('triangle','bad'):
            return left
        if left:
            right = infer(b, fuel)
            if right == 'atom':
                return 'call' if left == 'atom' else 'bad' if left == 'call' else None
            if right == 'constant' and (left == 'call' or a == F):
                return 'atom'
        if fuel:
            v = head_step(x)
            if v is not None:
                return infer(v, fuel-1)
        return None

    try:
        g = infer(t, depth)
        return g if g in ('triangle','bad') else None
    finally:
        infer.cache_clear()


def decide(bits):
    t = parse(bits)
    label = orbits(t)
    if label:
        return "head/" + ("tower" if label == "bad" else label)
    for d in (1, 6, 9):
        if search(t, 1, 1, d, 9000):
            head = search(t, 1, 1, d, 9000, full=False)
            return ("head" if head else "full") + "/grade/" + str(d)
    return None


def require(ok):
    if not ok:
        raise ValueError("case 222 check failed")


def controls():
    x, y = 0, 1
    require(carries(((F, x), y), ((x, y), ((x, y), K(y)))))
    require(carries(((G, x), y), ((x, ((y, y), x)), delta(y))))
    require(carries((C(x), y), (x, ((K(x), y), K(y)))))
    require(carries((K(x), y), x))
    require(carries((C(K(x)), y), x))
    require(carries((delta(x), delta(x)), (x, x)))
    for u in (C(K(x)), D(K(K(x)))):
        v = head_step(u)
        require(len(v) == 1 and carries(v[0], lift(x, 1)))
    a = F
    for _ in range(10):
        require(orbits((D(a), F)) == "bad")
        require(orbits((D(a), K(F))) is None)
        a = C(a)
    a = I
    for _ in range(6):
        require(orbits(((G, G), a)) == "triangle")
        a = delta(a)
    dup = ((0, 0),)
    omega = dup, dup
    require(search(((0, omega),), 1, 1))
    require(not search(((0, omega),), 1, 1, full=False))
    for t in (I, dup, C(F), (F, F), G, (G, G), ((I,), omega),
              ((I,), ((G, G), I)), ((I,), (D(F), F))):
        require(decide(encode(t)) is None)


def panel(ablate=False):
    for path in ("round218/remaining46", "round219/open47"):
        with (Path(__file__).parent / "results" / (path+".csv")).open() as fp:
            for r in csv.DictReader(fp):
                proof = decide(r["input"])
                if proof:
                    require(not (proof.startswith("head/") and r["head"] == "halt"))
                    print(r.get("specialist") or r["row"], proof, r["input"])
                    if ablate and "/grade/" in proof:
                        for rigid in (False, True):
                            for sharpen in (False, True):
                                depths = [d for d in (1, 6, 9)
                                          if search(parse(r["input"]), 1, 1, d, 9000,
                                                    full=proof.startswith("full/"),
                                                    rigid=rigid, sharpen=sharpen)]
                                print(" rigid", rigid, "sharpen", sharpen, depths)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ablate", action="store_true")
    args = parser.parse_args()
    controls()
    panel(args.ablate)
