"""Reverse linear weights on eager closure shapes. See note 210b.

    python3 -BO runtime_readback49.py --check
    python3 -BO runtime_readback49.py --circuit 179 > expression.json
"""
import argparse
import csv
from functools import cache
import io
import json
from pathlib import Path
import sys

import blc
from algebra import free
from normal_size import Limit, trees
from runtime_iter49 import panel
from weighted_size import weighted


LOG = Path("results/runtime49/readback.csv")


class Miss(Exception):
    """Search budget exhausted."""


def bounds(t):
    if isinstance(t, int):
        if t <= 0:
            raise ValueError("positive expression required")
        return t.bit_length() - 1, t.bit_length()
    return t.lo, t.hi


class Expr:
    """Positive arithmetic circuit, 2^lo <= value < 2^hi."""
    __slots__ = "op", "a", "b", "lo", "hi"

    def __init__(self, op, a, b):
        self.op, self.a, self.b = op, a, b
        p, q = bounds(a)
        r, s = bounds(b)
        if op == "+":
            self.lo, self.hi = max(p, r), max(q, s) + 1
        else:
            self.lo, self.hi = p + r, q + s


def circuit(x):
    """Topologically numbered arithmetic DAG, output at the last node."""
    stack, ids, nodes = [x], {}, []
    while stack:
        t = stack[-1]
        if t in ids:
            stack.pop()
            continue
        if isinstance(t, int):
            node = t
        elif t.a not in ids or t.b not in ids:
            stack.extend((t.a, t.b))
            continue
        else:
            node = [t.op, ids[t.a], ids[t.b]]
        ids[t] = len(nodes)
        nodes.append(node)
        stack.pop()
    return nodes


def score(t):
    # Every closure is a lambda code with a vector of captured values.
    # Shape 0 is an opaque neutral, -1 an unused position.
    code = [None]
    weights = [None]
    caches = []

    def memo(f):
        f = cache(f)
        caches.append(f)
        return f

    @memo
    def op(sign, a, b):
        if op.cache_info().currsize > 350000:
            raise Miss
        if sign == "*":
            if a == 0 or b == 0:
                return 0
            if a == 1 or b == 1:
                return b if a == 1 else a
        elif a == 0 or b == 0:
            return a or b
        if isinstance(a, int) and isinstance(b, int):
            if a.bit_length() < 5000 and b.bit_length() < 5000:
                return a + b if sign == "+" else a * b
        return Expr(sign, a, b)

    @memo
    def intern(body, env):
        if len(code) > 30000:
            raise Miss
        code.append((body, env))
        return len(code) - 1

    @memo
    def support(t):
        return tuple(sorted(free(t)))

    def evaluate(t, env):
        if type(t) == int:
            return env[t]
        if len(t) == 1:
            k = support(t)
            v = tuple(env[i] if i in k else -1 for i in range(k[-1] + 1)) if k else ()
            return intern(t[0], v)
        return apply(evaluate(t[0], env), evaluate(t[1], env))

    @memo
    def apply(f, x):
        if f == 0:
            return 0
        if apply.cache_info().currsize > 90000:
            raise Miss
        body, env = code[f]
        return evaluate(body, (x,) + env)

    # A weight tree has a pair (multiplicity, shift) at a neutral leaf
    # and otherwise follows the closure environment slot by slot.
    @memo
    def branch(v):
        if not any(v):
            return 0
        if len(weights) > 165000:
            raise Miss
        weights.append(v)
        return len(weights) - 1

    @memo
    def leaf(a, b):
        if not a and not b:
            return 0
        if len(weights) > 165000:
            raise Miss
        weights.append((a, b))
        return 1 - len(weights)

    @memo
    def add(x, y):
        if not x or not y:
            return x or y
        if x < 0:
            a, b = weights[-x]
            c, d = weights[-y]
            return leaf(op("+", a, c), op("+", b, d))
        return branch(tuple(add(i, j) for i, j in zip(weights[x], weights[y], strict=True)))

    @memo
    def scale(w, m, n):
        if not w or (m, n) == (1, 0):
            return w
        if w < 0:
            a, b = weights[-w]
            return leaf(op("*", a, m), op("+", op("*", b, m), op("*", a, n)))
        return branch(tuple(scale(x, m, n) for x in weights[w]))

    def route(t, env, w):
        """Pull result weights through an evaluated expression into its environment."""
        k = len(env)
        if not w:
            return 0, (0,) * k
        if type(t) == int:
            return 0, (0,) * t + (w,) + (0,) * (k - 1 - t)
        if len(t) == 1:
            v = weights[w]
            return 0, v + (0,) * (k - len(v))
        u, v = t
        f, x = evaluate(u, env), evaluate(v, env)
        c, left, right = pull(f, x, w)
        a, e = route(u, env, left)
        b, h = route(v, env, right)
        return op("+", op("+", c, a), b), tuple(add(i, j) for i, j in zip(e, h, strict=True))

    @memo
    def unit(w):
        # If exactly one slot is demanded, cache the unit request there.
        if w < 0:
            return leaf(1, 0), weights[-w]
        v = weights[w]
        if sum(1 for x in v if x) != 1:
            return w, (1, 0)
        q, m = unit(next(x for x in v if x))
        return branch(tuple(q if e else e for e in v)), m

    @memo
    def pull(f, x, w):
        if not w:
            return 0, 0, 0
        u, (m, n) = unit(w)
        if u != w:
            cost, left, right = pull(f, x, u)
            return op("*", m, cost), scale(left, m, n), scale(right, m, n)
        if f == 0:
            cost, v = quote(x)
            m, n = weights[-w]
            return op("*", op("+", 2, cost), m), w, scale(v, m, n)
        body, env = code[f]
        cost, v = route(body, (x,) + env, w)
        return cost, branch(v[1:]), v[0]

    @memo
    def quote(n):
        if n == 0:
            return 0, leaf(1, 0)
        base, w = quote(apply(n, 0))
        c, left, right = pull(n, 0, w)
        a, b = weights[-right] if right else (0, 0)
        body = op("+", op("+", base, c), op("+", op("*", 2, a), b))
        return op("+", 2, body), scale(left, 1, 1)

    try:
        x, w = quote(evaluate(t, ()))
        if w:
            raise ValueError("unaccounted neutral slots in a closed source")
        return x
    finally:
        for f in caches:
            f.cache_clear()
        code.clear()
        weights.clear()


def replay(bits, method=None):
    t = blc.parse(bits)
    if method in (None, "dual"):
        try:
            return "dual", score(t)
        except (Miss, RecursionError):
            if method:
                raise
    if method in (None, "weighted"):
        try:
            return "weighted", weighted(t, limit=30000, weights=100000).bits
        except (Limit, RecursionError):
            if method:
                raise
    return "unpriced", None


def render(entries):
    lookup = {row["input"]: i for i, row in enumerate(panel(), 1)}
    buf = io.StringIO()
    out = csv.writer(buf, lineterminator="\n")
    out.writerow("input row pricing bits lo hi circuit_nodes".split())
    for bits, mode in entries:
        method, x = replay(bits, mode)
        if x is None:
            out.writerow([bits, lookup[bits], method, "", "", "", ""])
        else:
            size = x if type(x) is int else ""
            out.writerow([bits, lookup[bits], method, size, *bounds(x), len(circuit(x))])
    return buf.getvalue()


def check_formula(bits):
    # Note 208, original row 193 = filtered row 179. Check the independently
    # derived closed formula against the arithmetic DAG without expanding N.
    nodes = circuit(score(blc.parse(bits)))
    m, q, b = 2**25, 2**510, 239674502
    for modulus in (10**40, 1000000007, 1000000009, 2**127 - 1):
        values = []
        for v in nodes:
            if isinstance(v, int):
                result = v
            else:
                op, i, j = v
                result = values[i] + values[j] if op == "+" else values[i] * values[j]
            values.append(result % modulus)
        # Compute the geometric sum by exact division before reducing mod n.
        power = pow(m, q, modulus * (m-1))
        expected = 4 + (2 + 8*q)*power + b*((power-1)//(m-1))
        if values[-1] != expected % modulus:
            raise ValueError(("closed formula mismatch", modulus))


def controls():
    for length in range(4, 17):
        for t in blc.generate("size", length):
            if score(t) != trees(t).bits:
                raise ValueError(("control", t))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    args = parser.add_mutually_exclusive_group(required=True)
    args.add_argument("--check", action="store_true")
    args.add_argument("--inputs", type=Path, help="one BLC input per line")
    args.add_argument("--circuit", type=int, help="filtered panel row")
    a = parser.parse_args()
    sys.setrecursionlimit(75000)
    if a.inputs:
        entries = [(s, None) for s in a.inputs.read_text().split()]
        sys.stdout.write(render(entries))
        return
    rows = list(csv.DictReader(io.StringIO(LOG.read_text())))
    if a.circuit is not None:
        row = next(r for r in rows if int(r["row"]) == a.circuit)
        method, x = replay(row["input"], row["pricing"])
        if x is None:
            raise ValueError("no price")
        print(json.dumps(circuit(x)))
        return
    if len(rows) != 39 or len({r["input"] for r in rows}) != 39:
        raise ValueError("unexpected panel")
    controls()
    for r in rows:
        if int(r["row"]) == 179:
            check_formula(r["input"])
        if int(r["row"]) in (752, 760, 844, 1156, 1157, 1405):
            _, price = replay(r["input"], "weighted")
            if price != int(r["bits"]):
                raise ValueError("independent score mismatch")
    if render([(r["input"], r["pricing"]) for r in rows]) != LOG.read_text():
        raise ValueError("ledger mismatch")
    print("Small controls and all recorded prices agree.")


if __name__ == "__main__":
    # Deep @cache calls also use native stack in CPython. Give the
    # replay one explicitly sized stack regardless of the shell's limit.
    import threading
    from concurrent.futures import ThreadPoolExecutor

    threading.stack_size(128 * 1024**2)
    with ThreadPoolExecutor(max_workers=1) as pool:
        pool.submit(main).result()
