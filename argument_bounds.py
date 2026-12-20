"""Two parametric arity proofs and an inductive stack fold. Notes 118–120."""

import argparse
import csv
import json
from pathlib import Path

import blc
from stack_induction import apply, lift, options, small, spine, step
from tower_induction import entries


def leaves(t, left=1, right=2, cost=0):
    """Least cost on a path to each occurrence of a formal."""
    if type(t) == int:
        return {t: cost}
    out = leaves(t[0], left, right, cost + left)
    for x, v in leaves(t[1], left, right, cost + right).items():
        out[x] = min(out.get(x, v), v)
    return out


def delayed(body):
    costs = leaves(body)
    if all(0 <= k < 4 and d >= (1, 5, 4, 3)[k] for k, d in costs.items()):
        return {"rule": "delayed", "costs": [costs.get(k) for k in range(4)]}


# S_i and T_i marks. A tuple (kind, c, coefficients) bounds the index
# by max(c, index[0]+coeff[0], ...). Absent variables have no summand.
def mark(t, env):
    if type(t) == int:
        return env.get(t)
    a, b = (mark(v, env) for v in t)
    if a is None or b is None:
        return
    x, c, u = a
    y, d, v = b
    shift = x + y - 1
    # A negative result is weakened to S_0 for use in another application.
    return (
        0,
        max(0, c + shift, d + shift),
        {k: max(w[k] for w in (u, v) if k in w) + shift for k in u.keys() | v.keys()},
    )


def bounds(t, kinds, target):
    env = {i: (kind, 0, {i: 0}) for i, kind in enumerate(kinds)}
    out = mark(t, env)
    if out is None or out[0]:
        return False
    # For a possibly negative target we must NOT weaken the last step.
    if type(t) == int:
        _, c, coeff = out
    else:
        a, b = (mark(v, env) for v in t)
        delta = a[0] + b[0] - 1
        c = max(a[1], b[1]) + delta
        coeff = out[2]
    return c <= max(target) and all(v <= target[k] for k, v in coeff.items())


def bridge(rules, h, body):
    # H x y z = y (B x z). Synthesize the two obligations for B
    # and a separate shortcut for the saturated exceptional closure.
    for b, (arity, rhs) in rules.items():
        if arity != 3 or body != (1, apply(b, 0, 2)):
            continue
        if not all(
            bounds(rhs, (0, z, a), (a - 1, z + a - 2, a - 1))
            for z in range(2)
            for a in range(2)
        ):
            continue
        # Q(x) a = H (H x) (B x (H x)) a. Only x and a are opaque.
        t = apply(h, (h, 0), apply(b, 0, (h, 0)), 1)
        for n in range(1, 21):
            t = step(t, rules) if n == 1 else next(options(t, rules, ()), None)
            if t is None or not small(t):
                break

            def abstract(v):
                if v == (h, 0):
                    return 2
                return v if type(v) == int else tuple(map(abstract, v))

            # The last formal is T_i with the *same* index as x.
            if all(
                bounds(abstract(t), (0, a, 1), (a - 1, a - 1, a - 1)) for a in range(2)
            ):
                return {"rule": "bridge", "shortcut": n}


def grades(f, h, rule, t):
    """Infer a sufficient grade at the entry. None means unclassified."""
    if t == f:
        return 1 if rule == "delayed" else 0
    if type(t) == int:
        return
    op, args = spine(t)
    if rule == "delayed":
        if op == h and 1 <= len(args) <= 3:
            vs = [grades(f, h, rule, v) for v in args]
            if None in vs:
                return
            return max(1, *(v - d for v, d in zip(vs, (0, 4, 3)))) + 3 - len(args)
        a, b = (grades(f, h, rule, v) for v in t)
        if a is not None and b is not None:
            return max(0, a - 1, b - 2)
    else:

        def kind(v):
            is_t = type(v) == tuple and v[0] == h
            n = grades(f, h, rule, v[1] if is_t else v)
            if n is not None:
                return int(is_t), max(0, n)

        a, b = map(kind, t)
        if a is not None and b is not None:
            return max(a[1], b[1]) + a[0] + b[0] - 1


def find_bounds(rules):
    for f, rule in rules.items():
        for h, (n, body) in rules.items():
            if rule != (1, apply(0, (h, 0), 0)):
                continue
            if n == 4:
                proof = delayed(body)
            elif n == 3:
                proof = bridge(rules, h, body)
            else:
                continue
            if proof:
                yield f, h, proof


# Tokens for P_L. D x is F x, C is K F, w represents W(C:L).
F = "F"


def D(x):
    return ("D", x)


def K(x):
    return ("K", x)


C = K(F)
A = D(C)


class Miss(Exception):
    pass


def fold(seed):
    """Grow a conjunction of induction hypotheses by evaluating the step."""
    pending = [C, D(A)]
    known = []
    fuel = 4000

    def contains_new(x):
        return x == "new" or (type(x) == tuple and any(map(contains_new, x)))

    def run(x, stack):
        nonlocal fuel
        for v in stack:
            fuel -= 1
            if fuel < 0:
                raise Miss
            if v == "tail":
                # All queries have to be expressible at the old index.
                if contains_new(x):
                    raise Miss
                if x not in pending and x not in known:
                    pending.append(x)
                x = A
            elif x == F:
                x = D(K(v))
            elif x == "w":
                x = D(run(v, ("tail",)))
            elif x == "new":
                x = D(run(v, ("w", A, "tail")))
            elif x[0] == "K":
                x = x[1]
            elif x[0] == "D":
                x = run(x[1], (v, v))
            else:
                x = D(run(K(v), x[1]))
        return x

    def subst(x, w):
        if x == "w":
            return w
        if x == F:
            return x
        if x[0] not in ("D", "K"):
            raise Miss
        return (x[0], subst(x[1], w))

    try:
        while pending and len(known) < 32:
            u = pending.pop(0)
            known.append(u)
            if run(subst(u, ("W", (C,) + seed)), seed) != A:
                return
            if run(subst(u, "new"), ("w", A, "tail")) != A:
                return
        if not pending:
            return known
    except (Miss, RecursionError):
        return


def encode(t, f, h, k):
    if t == f:
        return F
    if type(t) != tuple:
        raise Miss
    if t[0] in (f, k):
        return (D if t[0] == f else K)(encode(t[1], f, h, k))
    xs = []
    while t != f:
        if type(t) != tuple or type(t[0]) != tuple or t[0][0] != h:
            raise Miss
        xs.append(encode(t[0][1], f, h, k))
        t = t[1]
    return "W", tuple(xs)


def folding(f, args, rules):
    if len(args) < 2 or rules[f][0] != 2:
        return
    for h, v in rules.items():
        if rules[f][1] != apply(0, 1, apply(h, 0, 1)):
            continue
        for k, r in rules.items():
            if r != (2, 0) or v != (3, (1, (2, (k, 0)))):
                continue
            x, y = args[:2]
            if (
                type(x) != tuple
                or x[0] != (h, (k, f))
                or type(y) != tuple
                or y[1] != x[1]
            ):
                continue
            if type(y[0]) != tuple or y[0][0] != h:
                continue
            u = y[0][1]
            for _ in range(20):
                if u == (f, (k, f)):
                    break
                u = step(u, rules)
                if u is None or not small(u):
                    break
            if u != (f, (k, f)):
                continue
            try:
                w = encode(x, f, h, k)[1]
            except Miss:
                continue
            if subgoals := fold(w[1:]):
                return {"rule": "fold", "length": len(w) - 1, "subgoals": subgoals}


def prove(term):
    root, rules = lift(term)
    methods = list(find_bounds(rules))
    for path, index, op, args, opened in entries(root, rules):
        meta = {
            "entry": index,
            "path": path,
            "mode": "full" if opened else "head",
            "verdict": "diverge",
        }
        if proof := folding(op, args, rules):
            return dict(**meta, **proof)
        for f, h, proof in methods:
            for n in range(1, len(args) + 1):
                g = grades(f, h, proof["rule"], apply(op, *args[:n]))
                if g == (-1 if proof["rule"] == "bridge" else 0):
                    return dict(**meta, **proof, prefix=n)


ROOT = Path(__file__).resolve().parent / "results"
DATA = ROOT / "arguments"


def panel():
    proofs = []
    for n in (45, 46):
        with (ROOT / f"stacks/remaining{n}.csv").open() as file:
            original = {r["input"]: i for i, r in enumerate(csv.DictReader(file), 1)}
        with (ROOT / f"towers/remaining{n}.csv").open() as file:
            rows = list(csv.DictReader(file))
        remaining = []
        for row in rows:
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
            proofs.append(dict(input=bits, row=original[bits], **proof))
            print(n, original[bits], proof["mode"], proof["verdict"], proof["rule"])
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
