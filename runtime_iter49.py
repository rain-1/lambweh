"""Evaluate towers over D_r and their right operands. See note 210.

  python3 -BO runtime_iter49.py > results/runtime49/iterate.csv
  python3 -BO runtime_iter49.py --check
"""
import argparse
import csv
import io
import sys
from pathlib import Path

import blc
from algebra import free


LIMIT = 10**15
D, IDENTITY = ("D",), ("I",)
LOG = Path("results/runtime49/iterate.csv")


class Miss(Exception):
    """No conclusion with this seed and budget."""


def shape(t):
    """Recognize the closed literal D_r = lambda x y. y^r (x y)."""
    if type(t) != tuple or len(t) != 1 or type(t[0]) != tuple or len(t[0]) != 1:
        return 0
    z = t[0][0]
    k = 0
    while type(z) == tuple and len(z) == 2 and z[0] == 0:
        k += 1
        z = z[1]
    return k if z == (1, 0) else 0


def seeds(t):
    if type(t) == tuple:
        if n := shape(t):
            yield n
        for child in t:
            yield from seeds(child)


# Numbers have a capped value and an exact symbolic expression.
def number(n):
    return min(n, LIMIT + 1), str(n)


def combine(a, b, op):
    z = a[0] * b[0] if op == "*" else a[0] + b[0]
    if z <= LIMIT:
        return number(z)
    if len(a[1]) + len(b[1]) > 2000:
        raise Miss
    return LIMIT + 1, f"({a[1]}{op}{b[1]})"


def bounded(r, i, j):
    """min(g_i(j), LIMIT+1), on positive arguments."""
    if r == 1:
        return min(j + 1, LIMIT + 1)
    if i == 0:
        return min(r * j + 1, LIMIT + 1)
    y = 1
    for _ in range(r * j):
        y = bounded(r, i - 1, y)
        if y > LIMIT:
            break
    return y


def height(a):
    """Read i in A_i."""
    i = 0
    while a[0] == "push" and len(a[1]) == 1:
        a = a[1][0]
        i += 1
    return i if a == D else None


class Machine:
    def __init__(self, r):
        self.r = r
        self.work = self.greatest = self.calls = 0

    def pay(self):
        self.work += 1
        if self.work > 3000:
            raise Miss

    def read(self, t, env):
        self.pay()
        if type(t) == int:
            return env[t]
        if len(t) == 2:
            return self.call(self.read(t[0], env), self.read(t[1], env))
        if shape(t) == self.r:
            return D
        b, = t
        if b == 0:
            return IDENTITY
        # The dummy slot is unread because the binder is absent.
        if 0 not in free(b):
            return "const", self.read(b, (None,) + env)
        pending = []
        z = b
        while type(z) == tuple and len(z) == 2 and 0 not in free(z[1]):
            pending.append(z[1])
            z = z[0]
        if z == 0:
            args = tuple(self.read(x, (None,) + env) for x in reversed(pending))
            return "push", args
        return "lam", b, env

    @staticmethod
    def tower(n, a):
        if a[0] == "tower":
            return "tower", combine(n, a[1], "+"), a[2]
        return "tower", n, a

    def jump(self, i, j):
        if i > 8:
            raise Miss
        self.greatest = max(i, self.greatest)
        self.calls += 1
        y = bounded(self.r, i, j[0])
        if y <= LIMIT:
            return number(y)
        if len(j[1]) > 2000:
            raise Miss
        return y, f"g{i}({j[1]})"

    def power(self, f, n, x):
        """n is strictly positive in every call."""
        self.pay()
        if f == D:
            return self.tower(n, x)
        if f == IDENTITY:
            return x
        if f[0] == "const":
            return f[1]
        if n[0] > 3000:
            raise Miss
        for _ in range(n[0]):
            x = self.call(f, x)
        return x

    def call(self, f, x):
        self.pay()
        if f == D:
            return self.tower(number(1), x)
        if f == IDENTITY:
            return x
        if f[0] == "lam":
            return self.read(f[1], (x,) + f[2])
        if f[0] == "const":
            return f[1]
        if f[0] == "push":
            for arg in f[1]:
                x = self.call(x, arg)
            return x
        if f[0] == "tower":
            _, n, a = f
            if a == D and (i := height(x)) is not None:
                return self.tower(self.jump(i, n), D)
            return self.power(x, combine(number(self.r), n, "*"), self.call(a, x))
        raise Miss

    def solve(self, t):
        x = self.read(t, ())
        pad = 0
        while x[0] == "const":
            pad += 1
            x = x[1]
        if x[0] == "tower" and x[2] == D:
            return "T", pad, x[1][1]
        if x == ("tower", number(1), IDENTITY):
            return "DI", pad, ""
        raise Miss


def panel():
    def read(path):
        with open(path) as fp:
            return list(csv.DictReader(fp))

    old = {r["input"] for r in read("results/archive47/literal49.csv")}
    return [r for r in read("results/rankings/remaining49.csv")
            if r["full"] == "unknown" and r["input"] not in old]


def search(t):
    for r in sorted(set(seeds(t))):
        machine = Machine(r)
        try:
            ans = machine.solve(t)
            return r, machine.work, machine.greatest, machine.calls, *ans
        except (Miss, RecursionError):
            pass


def render():
    buf = io.StringIO()
    out = csv.writer(buf, lineterminator="\n")
    out.writerow("input full evidence row head_before r work level jumps result pad index".split())
    rows = panel()
    if len(rows) != 2011 or len({r["input"] for r in rows}) != len(rows):
        raise ValueError("unexpected panel")
    for i, row in enumerate(rows, 1):
        bits = row["input"]
        if ans := search(blc.parse(bits)):
            out.writerow([bits, "halt", "iterate49", i, row["head"], *ans])
    return buf.getvalue()


def controls(ledger):
    # A separate one-based closure evaluator, without any tower operations.
    from formal.square.independent import decode, encode, iterate, normal

    for r in range(1, 4):
        d = ((iterate(1, r, (2, 1)),),)
        a = d
        for i in range(4):
            for j in range(1, 4):
                n = bounded(r, i, j)
                if n <= 2000:
                    t = iterate(d, j, d), a
                    expected = (iterate(1, r * n, d[0]),)
                    if normal(t) != expected:
                        raise ValueError((r, i, j))
                    answer = search(blc.parse(encode(t)))
                    if answer is None or answer[-3:] != ("T", 0, str(n)):
                        raise ValueError((r, i, j, answer))
            a = ((1, a),)
    # Use the same surrounding code as in each hit, with D_1 at the leaf.
    def shrink(t):
        if shape(t):
            return (((0, (1, 0)),),)
        if type(t) == int:
            return t
        return tuple(shrink(a) for a in t)

    for row in csv.DictReader(io.StringIO(ledger)):
        t = shrink(blc.parse(row["input"]))
        ans = search(t)
        if ans is None:
            raise ValueError(row)
        kind, pad, j = ans[-3:]
        if kind == "DI":
            expected = ((1, 1),)
        else:
            expected = (iterate(1, int(j), ((1, (2, 1)),)),)
        for _ in range(pad):
            expected = (expected,)
        if normal(decode(blc.encode(t))) != expected:
            raise ValueError(row)
        if row["row"] == "1405":
            base = (iterate(1, 2, (2, 1)),)
            if normal(decode(row["input"])) != (iterate(1, 2 * int(row["index"]), base),):
                raise ValueError(row)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--check", action="store_true")
    args = p.parse_args()
    sys.setrecursionlimit(30000)
    result = render()
    if args.check:
        if result != LOG.read_text():
            raise ValueError("ledger mismatch")
        controls(result)
        print("Ledger and small instances checked.")
    else:
        sys.stdout.write(result)


if __name__ == "__main__":
    main()
