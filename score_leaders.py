"""Identify the finite list left by score_frontier. Notes 197 and 202."""
from collections import Counter
import csv
from pathlib import Path
import sys

import blc
import score_appenders
import score_cuts
import score_heavy
import tower_induction
from refine import beta

DIR = Path("results/reconcile46")
D = (((1, (1, 0)),),)
T = (((1, (1, (1, 0))),),)
C4 = (((1, (1, (1, (1, 0)))),),)
I = (0,)
K = ((1,),)
M = ((0, 0),)
L = (((0, D), 0),)
S = (((0, L), 0),)
B43 = "0100011010000110000101100000011100111010110"
B44 = "01000101011010101000010110000001110011101010"
B46 = "0100011010000101100001011000000111001110101010"


def require(ok, arg):
    if not ok:
        raise ValueError(arg)


def app(x, *xs):
    for y in xs:
        x = x, y
    return x


def head(t):
    xs = []
    while type(t) == tuple and len(t) == 2:
        t, x = t
        xs.append(x)
    return app(beta(t[0], xs.pop()), *reversed(xs))


def shapes():
    # Match after one head contraction of the source (at the root of
    # the open goal if there is a rigid operand).
    left = app(L, L, L)
    right = (L, (L, L))
    yield (2,), (left,), "L"
    yield (3,), (right,), "L"
    yield (4,), app(T, T, M, T), "diagonal"
    J = ((D, (0, 0)),)
    yield (5,), app(D, D, J, D), "J"
    yield (6,), app(D, (D, J), D), "J"
    R, R3 = ((0, (0, D)),), ((0, (0, T)),)
    L3 = (((0, T), 0),)
    W, W3 = (((0, (0, D)), 0),), (((0, (0, T)), 0),)
    yield (7, 16), app(L, L, K), "L"
    yield (8, 17), app(R, R, K), "R"
    yield (9,), app(L3, L3, L3), "L3"
    yield (11,), app(R3, R3, R3), "R"
    yield (12,), (L3, (L3, L3)), "L3"
    yield (13,), (W3, W3), "W"
    yield (19,), (left, 0), "L"
    yield (20,), (right, 0), "L"
    yield (21,), app(W, W, 0), "W"
    drop = (((2,),),)
    yield (23, 75), app(D, D, D, D, drop), "drop"
    yield (25, 76), app(D, (D, D), D, drop), "drop"
    yield (27, 77), (left, I), "L"
    yield (28, 78), app(R, R, R, I), "R"
    yield (32, 41, 80), app(L, L, M), "L-M"
    U = (((0, M), 0),)
    yield (33,), app(D, U, D), "U"
    yield (34,), app(L, M, L), "four diagonals"
    yield (35,), app(T, ((T, (0, 0)),), T), "J"
    yield (36, 79), (right, I), "L"
    yield (40,), app(L, L, ((L,),)), "L"
    yield (43, 81), app(W, W, I), "W"
    V = ((M, (0, D)),)
    yield (51,), app(V, V, V), "V"
    yield (54,), (U, (U, D)), "U"
    yield (55, 74), ((M, L), (M, L)), "L"
    A, triple = ((0, D),), (((0, 0), 0),)
    yield (56,), (triple, (triple, A)), "triple"
    yield (57,), (L, (L, M)), "L-M"
    Z, P = (((M, (0, D)), 0),), (app(0, (0, I), 0, D),)
    yield (61,), (Z, Z), "Z"
    yield (62,), (P, P), "P"
    for i, base in ((63, C4), (66, (M, D))):
        l4 = (((0, base), 0),)
        yield (i,), (l4, l4), "L4"
    yield (64,), (S, S), "nested square"


def check(path):
    sys.setrecursionlimit(20000)
    with path.open() as f:
        rows = list(csv.DictReader(f))
    require(len(rows) == 81, len(rows))
    by_row = {}

    def add(i, reason):
        require(reason and i not in by_row, i)
        by_row[i] = reason

    goals = {}
    for i, r in enumerate(rows, 1):
        b, g = r["input"], r["exceptional_goal"]
        require(int(r["bits"]) == len(b) == (45 if i <= 17 else 46), b)
        goals[i] = g
        if i in (1, 18):
            require(g == (B43 if i == 1 else B44) and b == "00" + g, b)
            add(i, "padded")
        elif i in (19, 20, 21):
            require(b == "00" + g, b)
        elif i in (32, 55):
            require(head(blc.parse(b)) == blc.parse(g), (b, g))
        else:
            require(b == g, (b, g))
    for ids, term, kind in shapes():
        for i in ids:
            require(head(blc.parse("00"+goals[i])[0]) == term, (i, kind))
            add(i, kind)
    p = tower_induction.prove(blc.parse(goals[10]))
    require(p == dict(rule="power", entry=14, p=2, index=7, mode="full", verdict="halt"), p)
    add(10, "right power")
    for i, (_, bits, order) in zip((14, 15), score_cuts.CASES, strict=True):
        require(bits == goals[i], bits)
        print(i, score_cuts.measure(bits, order))
        add(i, "rigid cuts")
    for i, bits in score_heavy.SAMPLES.items():
        require(bits == goals[i], i)
        add(i, score_heavy.prove(bits))
    for i, bits, rule in score_appenders.cases():
        require(bits == goals[i], i)
        add(i, rule)
    require(set(by_row) == set(goals), set(goals) ^ set(by_row))
    require(goals[64] == B46 and blc.parse(B46) == (M, S), "winner")
    require(head(head((S, S))) == app(L, L, L, S), "entry")
    for op, inc in ((L, 20), (S, 30)):
        u = 0
        for j in range(1, 11):
            u = beta(op[0], u)
            require(len(blc.encode((u,))) == (inc+2) * 2**j - inc+2, j)
    print("All", len(rows), "checked", dict(Counter(by_row.values())))
    print("Leaders", "00" + B43, B46)


if __name__ == "__main__":
    check(DIR / "candidates.csv")
