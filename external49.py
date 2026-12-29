"""Recognize three divergence families and exercise the equations of note 212b."""
import csv
from pathlib import Path
import blc
from refine import beta, lift, bounded
from induction import split, apply


def lam(t, n):
    for _ in range(n):
        t = (t,)
    return t


def twice(x, y):
    return x, (x, y)


def const(x):
    return (lift(x, 1),)


def layer(x, kind):
    if kind == "right":
        return lam(((0, twice(lift(x, 2), 1)), const(1)), 2)
    if kind == "left":
        return ((lift(x, 1), const(0)), twice(lift(x, 1), 0)),
    raise ValueError(kind)


def iterate(f, n, x):
    for _ in range(n):
        x = f(x)
    return x


def wrap(x, kind, s):
    return iterate(lambda t: layer(t, kind), s, x)


def feedback(kind, s, rigid=1):
    y = (0, wrap(0, kind, s))
    return (y,) if kind == "right" else ((y, rigid),)


F = lam(((2, twice(0, 1)), 2), 3)
B = ((F, F), F)


def tower(k):
    return iterate(lambda t: (F, t), k, F)


def detect(bits):
    t = blc.parse(bits)
    for step in range(12):
        if not bounded(t):
            return
        h, args = split(t)
        if type(h) is int:
            return
        if t == (F, B):
            return "counter", 1, step
        if len(args) == 1 and h == args[0]:
            body = h[0]
            op, operands = split(body)
            if op == 0 and len(operands) in (1, 2):
                kind = "left" if len(operands) == 2 else "right"
                rigid = operands[1] if kind == "left" else 1
                if type(rigid) is int and rigid > 0:
                    for s in range(1, 6):
                        if h == feedback(kind, s, rigid):
                            return kind, s, step
        if len(args) == 3 and args[2] == (t[0], F):
            # Handle A_i(R_k) (A_i(R_k) F) directly.
            x, y = t[0]
            for i in range(1, 10):
                for k in range(10):
                    if x == tower(i) and y == tower(k) and (i >= 3 or (i == 2 and k >= 2)):
                        return "counter", (i, k), step
        if args:
            t = apply(beta(h[0], args[0]), args[1:])
        else:
            t = beta(h[0], 0)  # identify external names


def check(test):
    if not test:
        raise ValueError("equation failed")


def trace(u, goal):
    for _ in range(250):
        if goal(u):
            return
        f, args = split(u)
        if type(f) is int or not args:
            break
        u = apply(beta(f[0], args[0]), args[1:])
    raise ValueError("head trace failed")


def controls():
    for s in (1, 2, 3):
        for kind in ("left", "right"):
            f = feedback(kind, s)
            p = [wrap(f, kind, i) for i in range(11)]
            for n in range(2, 5):
                if kind == "right":
                    target = (p[n+s], const(twice(p[n-1], p[n+s])))
                    trace(twice(f, p[n]), lambda t: t == target)
                else:
                    for j in range(1, 4):
                        tail = (p[n-1], (p[n-1], p[j]))
                        trace((p[n], p[j]), lambda t: split(t)[0] == 0 and tail in split(t)[1])
    for i in range(1, 6):
        x, y = 0, 1
        z = twice(y, x)
        for k in reversed(range(1, i)):
            z = twice(tower(k), z)
        trace(((tower(i), x), y), lambda t: t == ((F, z), F))


if __name__ == "__main__":
    controls()
    path = Path(__file__).parent / "results/runtime49/remaining.csv"
    for r in csv.DictReader(path.open()):
        found = detect(r["input"])
        if found:
            print(r["row"], r["input"], found)
