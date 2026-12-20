"""Parametric stack summaries on lambda-lifted syntax. See notes 109 and 110.

Trees are application pairs. Negative leaves name closed combinators.
In rule bodies nonnegative leaves index formals, while in proof goals
they stand for opaque terms, substituted only in the induction argument.
"""

from collections import deque
from itertools import product
import argparse
import csv
import json
from pathlib import Path
import blc

X, Y, Z, R = 1, 2, 3, 4


def apply(t, *xs):
    for x in xs:
        t = t, x
    return t


def spine(t):
    xs = []
    while type(t) == tuple:
        t, x = t
        xs.append(x)
    return t, xs[::-1]


def put(t, env):
    if type(t) == int:
        return t if t < 0 else env[t]
    return put(t[0], env), put(t[1], env)


def support(t):
    if type(t) == int:
        return {t} if t >= 0 else set()
    return support(t[0]) | support(t[1])


def lift(term):
    """Compile each lambda block to a saturated rule over its captures and inputs."""
    rules = {}

    def emit(t, env):
        if type(t) == int:
            return env[t]
        if len(t) == 2:
            return emit(t[0], env), emit(t[1], env)
        n = len(env)
        k = n
        while type(t) == tuple and len(t) == 1:
            k += 1
            t = t[0]
        body = emit(t, list(reversed(range(k))))
        captures = sorted(set(range(n)) & support(body))
        args = captures + list(range(n, k))
        rule = len(args), put(body, {x: i for i, x in enumerate(args)})
        if rule not in rules:
            rules[rule] = -len(rules) - 1
        return apply(rules[rule], *captures)

    root = emit(term, [])
    return root, {v: k for k, v in rules.items()}


def step(t, rules):
    h, args = spine(t)
    if h in rules:
        n, body = rules[h]
        if len(args) >= n:
            return apply(put(body, args), *args[n:])


def small(t, cap=120):
    todo = [t]
    for _ in range(cap):
        if not todo:
            return True
        x = todo.pop()
        if type(x) == tuple:
            todo.extend(x)
    return False


def options(t, rules, lemmas):
    for a, b in lemmas:
        if t == a:
            yield b
    if type(t) == tuple:
        h, args = spine(t)
        if h in rules and len(args) == rules[h][0]:
            yield put(rules[h][1], args)
        u, v = t
        for w in options(u, rules, lemmas):
            yield (w, v)
        for w in options(v, rules, lemmas):
            yield (u, w)


def reach(rules, t, target, lemmas=(), tail=False, budget=150):
    """Bounded compatible reduction using only already proved instances."""
    queue = deque([(t, 0)])
    seen = set()
    while queue and len(seen) < budget:
        u, d = queue.popleft()
        if not small(u) or u in seen:
            continue
        seen.add(u)
        w = u
        while True:
            if w == target:
                return d
            if not tail or type(w) != tuple:
                break
            w = w[0]
        queue.extend((v, d + 1) for v in options(u, rules, lemmas))
    return None


def precedes(rules, goals):
    # Each goal has explicit, local instances of the induction hypotheses.
    lengths = []
    for src, dst, ih in goals:
        n = reach(rules, src, dst, ih)
        if n is None:
            return
        lengths.append(n)
    return lengths


def simple(h, a, s, kind, out):
    # L(x) -> out for x = h^n(s).
    def L(x):
        return [(x, x), ((h, x), x), ((h, x), (a, x)), (x, (a, x))][kind]

    y = h, X
    goals = [(L(s), out, []), (L(y), out, [(L(X), out)])]
    return goals, [(L(v), out) for v in (X, y, (h, y))]


def triangle(f, h, s):
    # i <= j. In the step x = U_(i-1), y = U_(j-1).
    x, y = X, Y
    goals = [((s, y), f, []), (((h, x), (h, y)), f, [((x, y), f), ((x, (h, y)), f)])]
    return goals, [((X, X), f), (((h, X), (h, X)), f)]


def project(h, q):
    # First U_i (Q z) a -> a, proved independently for arbitrary z and a.
    def aux(x, z, a):
        return apply(x, (q, z), a), a

    goals = [(*aux(q, Z, R), []), (*aux((h, X), Z, R), [aux(X, Z, R)])]
    # Simultaneous induction on i+j, i<=j and i>j respectively.
    goals.extend(
        [
            ((q, Y), (q, Y), []),
            (((h, X), Y), (q, Y), [((Y, X), X), ((X, Y), (q, Y))]),
            (((h, X), Y), Y, [((Y, X), (q, X)), aux(Y, X, Y)]),
        ]
    )
    return goals, [((X, X), (q, X)), (((h, X), (h, X)), (q, (h, X)))]


def cancel(f, h, k, identity):
    # A(i,j) = U_i (K U_j) I, D(i,j) = U_i (K U_j).
    def A(x, y):
        return apply(x, (k, y), identity)

    def D(x, y):
        return x, (k, y)

    hx, hy = (h, X), (h, Y)
    goals = [
        (A(f, hy), identity, []),
        (A((h, f), f), f, []),
        (A(hx, hy), identity, [(A(hy, X), X), (A(X, hy), identity)]),
        (A((h, hx), Y), Y, [(A(Y, hx), identity)]),
        (D(f, Y), Y, []),
        (D(hx, Y), Y, [(A(Y, X), X), (D(X, Y), Y)]),
        ((hx, Y), (f, Y), [(D(Y, Y), Y), (A(Y, X), X), ((X, Y), (f, Y))]),
    ]
    return goals, [
        ((X, (h, X)), (f, (h, X))),
        (((h, X), (h, (h, X))), (f, (h, (h, X)))),
    ]


def trial(rules, f, h, summary, extra):
    goals, lemmas = summary
    # Cut the first outer contraction off separately to ensure strict progress.
    for offset in range(2):
        x = (h, X) if offset else X
        t = apply(f, x, *extra)
        v = step(t, rules)
        if v is None:
            continue
        target = apply(f, (h, x), *extra)
        m = reach(rules, v, target, lemmas, tail=True, budget=550)
        if m is None:
            continue
        sizes = precedes(rules, goals)
        if sizes is not None:
            return offset, sizes, m + 1


def starters(root, rules):
    t = root
    for i in range(100):
        if not small(t, 350):
            return
        f, args = spine(t)
        if not args:
            return
        yield i, f, args
        t = step(t, rules)
        if t is None:
            return


def guesses(root, rules):
    samples = list(starters(root, rules))
    if len(samples) > 1:
        for h in rules:
            yield samples[1][1], h, samples[1][2][0]
    seen = set()
    for i, f, args in samples:
        x = args[0]
        if type(x) != tuple or x[0] not in rules:
            continue
        h, s = x
        if not any(j < i and g == f and xs[0] == s for j, g, xs in samples):
            continue
        if (f, h) in seen:
            continue
        seen.add((f, h))
        yield f, h, s


def schemes(rules, f, h, s):
    yield "triangle", [], triangle(f, h, s)
    if type(s) == int:
        yield "project", [f], project(h, s)
    for k, i in product(rules, repeat=2):
        if rules[k][0] == 2 and rules[i][0] == 1 and s == f:
            yield "cancel", [], cancel(f, h, k, i)
    for kind in range(4):
        for a in list(rules) if kind >= 2 else [h]:
            for out in dict.fromkeys((f, s, (a, f), s[1] if type(s) == tuple else f)):
                yield f"unary-{kind}", [], simple(h, a, s, kind, out)


def direct(rules, t, target, lemmas):
    """Only head reductions. An induction instance preserves the old suffix."""
    for i in range(40):
        if t == target:
            return i
        if not small(t):
            return
        for u, v in lemmas:
            a, b = spine(u)
            c, d = spine(t)
            if a == c and d[: len(b)] == b:
                t = apply(v, *d[len(b) :])
                break
        else:
            t = step(t, rules)
            if t is None:
                return


def credit(root, rules):
    """Recognize the family from note 110. Extra operands can be arbitrary."""
    for i, f, args in starters(root, rules):
        if not args or args[0] != f or rules[f][0] != 1:
            continue
        op, xs = spine(rules[f][1])
        if op != 0 or len(xs) != 1:
            continue
        h, ys = spine(xs[0])
        if ys != [0] or h not in rules or rules[h][0] != 2:
            continue
        op, zs = spine(rules[h][1])
        if op != 0 or len(zs) != 1:
            continue
        z = zs[0]
        if type(z) != tuple or z[0] not in rules:
            continue
        b = z[0]
        r = 0
        while type(z) == tuple and z[0] == b:
            r += 1
            z = z[1]
        if z != 1 or rules[b][0] != 3:
            continue
        v, ts = spine(rules[b][1])
        if v == 1 and ts[:2] == [2, (0, 1)]:
            return dict(
                rule="credit",
                entry=i,
                wraps=r,
                surplus=len(ts) - 2,
                mode="full" if len(args) == 1 else "head",
            )


def prove(root, rules):
    """Return a sufficient divergence proof or None. Use on lift(closed_term)."""
    result = credit(root, rules)
    if result:
        return result
    for f, h, s in guesses(root, rules):
        if s == f and rules[f][0] == 1:
            for k in rules:
                if rules[k][0] != 2:
                    continue

                def pair(x):
                    return apply(x, (k, x), (k, x))

                hx = h, X
                hh = h, hx
                goals = [
                    (pair(f), f, []),
                    (pair(hx), f, [(pair(X), f)]),
                ]
                sizes = [direct(rules, *goal) for goal in goals]
                if None in sizes:
                    continue
                source = apply(f, hx, Z)
                cost = direct(rules, source, (f, hh), [(pair(hx), f)])
                if cost:
                    for i, g, args in starters(root, rules):
                        if f == g and args == [(h, s)]:
                            return dict(
                                rule="open",
                                mode="full",
                                entry=i,
                                goals=sizes,
                                advance=cost,
                            )

        for label, extra, summary in schemes(rules, f, h, s):
            hit = trial(rules, f, h, summary, extra)
            if hit is None:
                continue
            offset, sizes, cost = hit
            start = (h, s) if offset else s
            for i, g, args in starters(root, rules):
                if f == g and args[: 1 + len(extra)] == [start, *extra]:
                    return dict(
                        rule=label,
                        mode="head",
                        entry=i,
                        f=f,
                        h=h,
                        seed=s,
                        offset=offset,
                        goals=sizes,
                        advance=cost,
                    )


ROOT = Path(__file__).resolve().parent / "results"
DATA = ROOT / "stacks"


def panel():
    proofs = []
    for n, source in [
        (44, ROOT / "open44.csv"),
        (45, ROOT / "fans/remaining45.csv"),
        (46, ROOT / "branches/remaining46.csv"),
    ]:
        with source.open() as file:
            rows = list(csv.DictReader(file))
        remaining = []
        for i, row in enumerate(rows, 1):
            bits = row["input"]
            proof = prove(*lift(blc.parse(bits)))
            if proof is None:
                remaining.append(row)
                continue
            if row["full"] != "unknown" or (
                proof["mode"] == "head" and row["head"] == "halt"
            ):
                raise ValueError(row)
            proofs.append(dict(input=bits, row=i, verdict="diverge", **proof))
            print(n, i, proof)
        print(
            n,
            len(remaining),
            "full open,",
            sum(x["head"] == "unknown" for x in remaining),
            "weak head open",
        )
        if n >= 45:
            yield f"remaining{n}.csv", remaining
    yield "proofs.json", proofs


def replay(write=False):
    if write:
        DATA.mkdir(exist_ok=True)
    for name, rows in panel():
        path = DATA / name
        if name.endswith(".json"):
            if write:
                path.write_text(json.dumps(rows, indent=2) + "\n")
            saved = json.loads(path.read_text())
        else:
            if write:
                with path.open("w", newline="") as file:
                    writer = csv.DictWriter(
                        file,
                        fieldnames=("input", "head", "full", "head_goal", "full_goal"),
                        lineterminator="\n",
                    )
                    writer.writeheader()
                    writer.writerows(rows)
            with path.open() as file:
                saved = list(csv.DictReader(file))
        if json.loads(json.dumps(rows)) != saved:
            raise ValueError(name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write", action="store_true", help="replace the saved panel results"
    )
    replay(parser.parse_args().write)
