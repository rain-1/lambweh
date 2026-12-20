"""Induction on synchronized stacks. See reports/112-towers.md."""

import argparse
import csv
import json
from pathlib import Path
from itertools import product
from collections import deque

import blc
from stack_induction import apply, spine, step, small, lift, support, reach


def entries(root, rules):
    # A finite prefix of head reduction, potentially through rigid heads.
    todo = deque([(root, [], False)])
    seen = set()
    work = 0
    while todo:
        t, path, opened = todo.popleft()
        for i in range(160):
            if not small(t, 1800) or (t, opened) in seen:
                break
            seen.add((t, opened))
            work += 1
            if work > 650:
                return
            f, args = spine(t)
            if f == 0:
                for j, a in enumerate(args[:8]):
                    todo.append((a, path + [(i, j)], True))
                break
            yield path, i, f, args, opened
            n = rules[f][0]
            if len(args) < n:
                opened = True
                t = apply(t, *([0] * (n - len(args))))
            t = step(t, rules)


def layers(x, y):
    # Propose w^n s, optionally with a fixed prefix, from x and y.
    if x == y:
        yield ((), (), x)
        return
    prefix = []
    while True:
        z = y
        ops = []
        while type(z) == tuple and type(z[0]) == int and len(ops) < 3:
            ops.append(z[0])
            z = z[1]
            if z == x:
                yield (tuple(prefix), tuple(ops), x)
        if type(x) != tuple or type(y) != tuple or x[0] != y[0] or type(x[0]) != int:
            return
        prefix.append(x[0])
        x, y = x[1], y[1]


def wrap(ops, x):
    for op in reversed(ops):
        x = op, x
    return x


def verify_tower(rules, f, template, opened):
    # A positive symbol denotes c^n s, with n shared by every tower.
    symbols = {}

    def atom(c, s):
        if not c:
            return s
        if (c, s) not in symbols:
            symbols[c, s] = len(symbols) + 1
        return symbols[c, s]

    def make(inc):
        return [wrap(p + (c if inc else ()), atom(c, s)) for p, c, s in template]

    src, dst = make(False), make(True)

    def canon(x):
        if type(x) == int:
            return x
        a, b = x
        v = canon(b)
        if type(v) == int and v > 0:
            ops, base = list(symbols)[v - 1]
            if ops == (a,):
                return atom(ops, (a, base))
        return canon(a), v

    # Match modulo c(c^n s)=c^n(c s).
    t = apply(f, *src)
    target = apply(f, *dst)
    shortcuts = []
    borrow = False
    for cost in range(100):
        if not small(t, 480):
            return
        op, args = spine(t)
        if (
            cost
            and op == f
            and len(args) >= len(dst)
            and canon(apply(op, *args[: len(dst)])) == canon(target)
        ):
            if borrow and len(args) != len(dst):
                return
            return dict(
                borrow=borrow,
                rule="synchronized",
                mode="full" if opened else "head",
                template=template,
                steps=cost,
                returns=shortcuts,
            )
        if op == 0:
            return
        if op in rules:
            n = rules[op][0]
            if len(args) < n:
                opened = True
                borrow = True
                t = apply(t, *([0] * (n - len(args))))
            t = step(t, rules)
            continue
        if not args:
            return
        # Discover a simultaneous erasure of one layer from a pair of towers.
        a = canon(args[0])
        cs, s = list(symbols)[op - 1]
        h, v = spine(a)
        if h > 0 and not v:
            prefix = None
            b = h
        elif len(v) == 1 and type(v[0]) == int and v[0] > 0:
            prefix = h
            b = v[0]
        else:
            return
        ds, u = list(symbols)[b - 1]
        same = op == b
        x, y = 10001, 10001 if same else 10002

        def body(x, y):
            return (x, (prefix, y)) if prefix is not None else (x, y)

        z = body(wrap(cs, x), wrap(ds, y))
        for d in range(1, 15):
            z = step(z, rules)
            if z is None:
                return
            if z == body(x, y):
                break
        else:
            return
        shortcuts.append((cs, ds, prefix, same, d))
        t = apply(body(s, u), *args[1:])


def synchronized(root, rules):
    last = {}
    attempts = 0
    for path, i, f, args, opened in entries(root, rules):
        samples = last.setdefault((tuple(path), f), [])
        for j, old, start in samples[-9:]:
            choices = []
            for a, b in zip(old[:5], args):
                ways = list(layers(a, b))
                if not ways:
                    break
                choices.append(ways[:4])
                if all(x == y for x, y in zip(old[: len(choices)], args)):
                    continue
                for template in product(*choices):
                    attempts += 1
                    if attempts > 2500:
                        return
                    if proof := verify_tower(rules, f, template, start):
                        if proof["borrow"] and len(old) != len(template):
                            continue
                        return dict(path=path, entry=j, **proof)
        samples.append((i, args, opened))


def words(t, rules):
    """Recognize the algebra of positive numerals and right applications."""

    def value(x):
        if type(x) == tuple:
            return value(x[0]) and value(x[1])
        if x not in rules:
            return False
        n, body = rules[x]
        if n == 2:
            k = 0
            while type(body) == tuple and body[0] == 0:
                k += 1
                body = body[1]
            return k > 0 and body == 1
        op, args = spine(body)
        return n == 1 and op == 0 and bool(args) and all(value(a) for a in args)

    for i in range(24):
        if not small(t, 500):
            return
        if value(t):
            return dict(rule="words", entry=i, mode="full", verdict="halt")
        t = step(t, rules)
        if t is None:
            return


def ladder(root, rules):
    """Eliminate an arbitrary B prefix with a single saved continuation."""
    for path, index, f, args, opened in entries(root, rules):
        if not args or rules[f][0] != 1:
            continue
        for h, (n, body) in rules.items():
            if rules[f][1] != (0, (h, 0)) or n != 2:
                continue
            for b in rules:
                if body != (0, (b, 1)):
                    continue
                for c in rules:
                    if rules[c] != (3, 0) or rules[b] != (2, ((1, (c, 0)), 1)):
                        continue
                    t = args[0]
                    letters = ""
                    while type(t) == tuple and t[0] in (h, b):
                        letters += "H" if t[0] == h else "B"
                        t = t[1]
                    if t == f:
                        return dict(
                            rule="ladder",
                            mode="full" if opened else "head",
                            entry=index,
                            path=path,
                            letters=letters,
                        )


def fresh(t, rules, lim=100):
    """Prove that t reduces to a swap applied to the returned operand."""
    x = t, 1001
    for _ in range(lim):
        if not small(x, 2500):
            break
        a, b = spine(x)
        if a == 1001 and len(b) == 1 and 1001 not in support(b[0]):
            return b[0]
        x = step(x, rules)
        if x is None:
            return


def peel(t, rules, lim=14):
    out = [t]
    for _ in range(lim):
        x = fresh(out[-1], rules)
        if x is None:
            break
        out.append(x)
    return out


N = 1111


def affine_step(rules, f, A, B, i, j, c, fold):
    # N x denotes C^n x. N (N x) denotes C^(2n) x.
    def make(x, y):
        return apply(f, wrap((c,) * x, (N, A)), wrap((c,) * y, (N, (N, B))))

    def fold_term(t):
        if type(t) == int:
            return t
        a, b = map(fold_term, t)
        if a == N and type(b) == tuple and b[0] == c:
            return c, fold_term((N, b[1]))
        if type(a) == tuple and a[0] in fold and type(a[1]) == tuple and a[1][0] == c:
            return c, b
        return a, b

    target = make(i + 1, j + 2)
    t = make(i, j)
    for k in range(60):
        if not small(t, 500):
            return
        if t == target:
            return k
        h, args = spine(t)
        if h == N:
            if len(args) < 2 or type(args[1]) != tuple:
                return
            x, y = args[:2]
            p = 0
            while type(y) == tuple and y[0] == c:
                y = y[1]
                p += 1
            if type(y) != tuple or y[0] != N:
                return
            t = apply(x, wrap((c,) * p, y[1]), *args[2:])
        else:
            t = step(t, rules)
        if t is None:
            return
        t = fold_term(t)


def affine(root, rules):
    c = next((k for k, v in rules.items() if v == (2, (1, 0))), min(rules) - 1)
    native = c in rules
    rules = {**rules, c: (2, (1, 0))}

    def returns(x):
        for _ in range(10):
            if x is None:
                return False
            if x == 2:
                return True
            x = step(x, rules)
        return False

    fold = {
        k
        for k, (n, _) in rules.items()
        if n == 3 and returns(fresh(apply(k, (c, 1), 2), rules))
    }
    # A synthetic C applied to x abbreviates the literal lambda z.z x.
    # Keep an original curried swap unchanged when one occurs in the source.
    if native:
        fold.clear()
    for path, index, f, args, opened in entries(root, rules):
        if (
            len(args) < 2
            or rules[f][0] != 2
            or not small(args[0], 320)
            or not small(args[1], 320)
        ):
            continue
        us = peel(args[0], rules)
        if len(us) < 2:
            continue
        vs = peel(args[1], rules)

        def wh(t):
            for _ in range(10):
                u = step(t, rules)
                if u is None or not small(u, 320):
                    break
                t = u
            return t

        for i in range(len(us) - 1, 0, -1):
            for j in range(len(vs) - 1, 0, -1):
                if not small(us[i], 34) or not small(vs[j], 34):
                    continue
                if k := affine_step(rules, f, wh(us[i]), wh(vs[j]), i, j, c, fold):
                    return dict(
                        rule="affine",
                        mode="full" if opened else "head",
                        entry=index,
                        path=path,
                        left=(i, wh(us[i])),
                        right=(j, wh(vs[j])),
                        cost=k,
                    )


def contains(t, pattern):
    return t == pattern or type(t) == tuple and any(contains(a, pattern) for a in t)


def descent(root, rules):
    for path, index, f, args, opened in entries(root, rules):
        if not args or args[0] != f or rules[f][0] != 1:
            continue
        for h, (n, body) in rules.items():
            if rules[f][1] != (0, (h, 0)) or n < 2:
                continue
            if contains(body, (0, 1)) and all(
                support(r) == set(range(k)) for k, r in rules.values()
            ):
                return dict(rule="subterm", entry=index, path=path, mode="full")
            if n == 3 and len(args) == 1:
                for k, v in rules.items():
                    if v == (2, 0) and body == apply(0, 2, (k, 2), (0, 1)):
                        return dict(rule="shield", entry=index, path=path, mode="full")


def powers(t, rules):
    for i in range(60):
        if not small(t, 500):
            return
        d, args = spine(t)
        if rules[d][0] == 2 and len(args) >= 2 and all(x == d for x in args[:-1]):
            a = args[-1]
            p = 0
            u = rules[d][1]
            while type(u) == tuple and u[0] == 1:
                u = u[1]
                p += 1
            if u == (0, 1) and p > 0 and rules.get(a) == (1, (0, d)):
                r = 0
                for _ in args[:-1]:
                    r = p * r + 1
                return dict(
                    rule="power", entry=i, p=p, index=r, mode="full", verdict="halt"
                )
        t = step(t, rules)
        if t is None:
            return


def prove_lemmas(rules, goals):
    costs = []
    for src, dst, ih in goals:
        cost = reach(rules, src, dst, ih, budget=1500)
        if cost is None:
            return
        costs.append(cost)
    return costs


def compare(rules, f, k, identity, h=None):
    """Two forms of the skew comparison lemma, see note 114."""
    x, y = 1, 2
    K = lambda a: (k, a)
    if h is None:
        L = lambda a: (a, K(a))
        lo = lambda a, b: ((a, K(b)), (f, K(b)))
        hi = lambda a, b: ((a, K(b)), K(b))
        goals = [
            (*lo(f, y), []),
            (*lo(L(x), y), [lo(x, x), hi(y, x), lo(x, y)]),
            (*hi(L(x), y), [lo(x, x), lo(y, x)]),
        ]
        # Enter with A_(i+1) already reduced via the diagonal.
        source = (f, K(x)), L(L(x))
        target = (f, K(L(x))), L(L(L(x)))
        ih = [lo(x, x), lo(L(x), L(x))]
    else:
        L = lambda a: (h, a)
        s = K(f)
        J = L(identity)
        lo = lambda a, b: ((a, b), identity)
        hi = lambda a, b: ((a, b), f)
        test = lambda a: ((a, identity), f)
        aux = lambda a: ((a, J), identity)
        goals = [
            (*test(s), []),
            (*test(L(x)), [test(x)]),
            ((J, x), (x, J), [test(x)]),
            (*aux(L(s)), [((J, s), (s, J))]),
            (*aux(L(L(x))), [((J, L(x)), (L(x), J)), aux(L(x))]),
            (*hi(s, y), []),
            (*hi(L(x), s), []),
            (*lo(L(x), L(y)), [hi(L(y), x), aux(L(y))]),
            (*hi(L(x), L(y)), [lo(L(y), x), test(L(y))]),
        ]
        source = f, L(x)
        target = f, L(L(x))
        ih = [lo(L(x), L(x)), test(L(x))]
    first = step(source, rules)
    if first is None:
        return
    cost = reach(rules, first, target, ih, tail=True, budget=3000)
    if cost is not None and (lengths := prove_lemmas(rules, goals)):
        return dict(
            rule="comparison",
            f=f,
            k=k,
            h=h,
            identity=identity,
            goals=lengths,
            advance=cost + 1,
        )


def comparison(root, rules):
    for k, i in product(rules, repeat=2):
        if rules[k] != (2, 0) or rules[i] != (1, 0):
            continue
        for f in rules:
            if rules[f][0] == 2:
                x = f, (k, f)
                targets = [(None, ((f, (k, f)), (x, (k, x))))]
            elif rules[f][0] == 1:
                targets = [(h, (f, (h, (k, f)))) for h in rules if rules[h][0] == 2]
            else:
                continue
            for h, target in targets:
                if proof := compare(rules, f, k, i, h):
                    entry = reach(rules, root, target, tail=True, budget=3000)
                    if entry is not None:
                        return dict(mode="head", entry=entry, **proof)


def forwarding(root, rules):
    """Recognize the two forwarding lemmas proved in note 115."""
    for path, index, f, args, opened in entries(root, rules):
        if not args or args[0] != f or rules[f][0] != 1:
            continue
        for h, (n, body) in rules.items():
            if rules[f][1] != (0, (h, 0)) or n != 2:
                continue
            for k, rule in rules.items():
                if rule != (2, 0):
                    continue
                for c, v in rules.items():
                    label = None
                    if v == (2, 1) and body == apply(1, (k, 0), apply(0, 1, c)):
                        label = "parity"
                    if v == (2, 1) and body == (0, apply(0, (k, 1), c, 1)):
                        label = "interval"
                    if v == (2, apply(0, 1, (k, 1))) and body == apply(
                        1, (k, 1), (c, 0)
                    ):
                        label = "skips"
                    if label:
                        return dict(
                            rule=label,
                            entry=index,
                            path=path,
                            mode="full" if opened else "head",
                        )


def buffer(root, rules):
    """Find an initial call with enough deferred operands for the buffer lemma."""
    choices = []
    for f in rules:
        for h, (n, body) in rules.items():
            if n < 3 or rules[f] != (1, (0, (0, (h, 0)))):
                continue
            for b in rules:
                if body != apply(0, n - 1, (b, n - 1)):
                    continue
                r = n - 2
                if rules[b] == (2, 0):
                    choices.append((f, h, b, r, "drop"))
                elif r == 1 and any(
                    v == (2, 0) and rules[b] == (2, (1, (k, 0)))
                    for k, v in rules.items()
                ):
                    choices.append((f, h, b, r, "turn"))
    if not choices:
        return
    for path, index, op, args, opened in entries(root, rules):
        for f, h, b, r, kind in choices:
            if op != f or not args or not small(args[0], 100):
                continue
            seed = args[0]
            t = seed, 1
            for steps in range(50):
                if not small(t, 500):
                    break
                head, xs = spine(t)
                if head == f and len(xs) >= r and xs == [1] + [(b, 1)] * (len(xs) - 1):
                    return dict(
                        rule="buffer",
                        entry=index,
                        path=path,
                        mode="full" if opened else "head",
                        base=steps,
                        r=r,
                        m=len(xs) - 1,
                        kind=kind,
                    )
                t = step(t, rules)
                if t is None:
                    break


def prove(term):
    rt, rules = lift(term)
    for check in [
        words,
        powers,
        descent,
        ladder,
        buffer,
        forwarding,
        synchronized,
        affine,
        comparison,
    ]:
        if proof := check(rt, rules):
            proof.setdefault("verdict", "diverge")
            return proof


ROOT = Path(__file__).resolve().parent / "results"
DATA = ROOT / "towers"


def panel():
    proofs = []
    for n in (45, 46):
        with (ROOT / f"stacks/remaining{n}.csv").open() as file:
            rows = list(csv.DictReader(file))
        remaining = []
        for i, row in enumerate(rows, 1):
            bits = row["input"]
            proof = prove(blc.parse(bits))
            if proof is None:
                remaining.append(row)
                continue
            if (
                row["full"] != "unknown"
                or (proof["mode"] == "head" and row["head"] == "halt")
                or (proof["verdict"] == "halt" and proof["mode"] != "full")
            ):
                raise ValueError(row)
            proofs.append(dict(input=bits, row=i, **proof))
            print(n, i, proof["mode"], proof["verdict"], proof["rule"])
        print(
            n,
            len(remaining),
            "full open,",
            sum(x["head"] == "unknown" for x in remaining),
            "weak head open",
        )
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
