"""Tromp's C,S,H,R and the seven children of R. Notes 77–82."""

import json
import sys
from functools import cache
from pathlib import Path

import fragile
import head_normal
import rigid_copies
import tromp_size
from blc import parse
from tromp_words import prove, search, verify
from word_counts import count_trees

HOLDOUT = "01000110100001100110000111000000111100111010"
DATA = Path(__file__).parent / "results"

# Literal syntax for the independent head calculation. All names in
# Tromp's definitions are inlined, without sharing via extra lambdas.
B = ((((2, (1, 0)),),),)
T = (((1, (B, 0)),),)
A = ((0, (0, (T, 0))),)
C = T, (T, A)
TTTAo = T, (B, C)
S = (B, C), ((B, C), TTTAo)
H = (B, S), (T, (B, S))
R = (B, S), H


def expose_r():
    z = (R, ())
    outer = cost = 0
    for i in range(82):
        sig, v = head_normal.expose(z, 1000, outer)
        assert (sig.variable, len(v)) == ((1, 1) if i < 81 else (2, 7))
        if i == 0:
            assert tuple(sig) == (2, 140, 15, 1, 1)
        outer += sig.binders
        cost += sig.head_steps
        z = v[0]
    assert (cost, outer) == (6972, 463)
    p = v[3]
    for _ in range(11):
        t, ys = head_normal.expose(p, 1000, outer)
        outer += t.binders
        p = ys[-1]
    # Suspension equality includes the environment. These are actual
    # copies of the three older children (no identification of names).
    assert all(z in ys for z in v[:3])
    return cost


def splits():
    """Expose the same path with F, H and B constructors (notes 58–59).

    Here tags -1 and -2 mean H(u)=T u and B(u)=o u in that grammar.
    0 identifies rigid variables. 2 and 3 record leaf and prefix cuts.
    """
    db = [0, 1, 2, 3]

    @cache
    def app(f, x):
        db.append((f, x))
        return len(db) - 1

    def expand(z):
        a = []

        def get():
            return a.pop() if a else 0

        while z > 0:
            if z == 1:
                z = get()
                a.append(app(z, app(z, -1)))
            else:
                z, v = db[z]
                if v == -1:
                    a.append(app(get(), -2))
                elif v == -2:
                    a.append(app(get(), get()))
                else:
                    a.append(v)
        return a[::-1]

    @cache
    def weak(z):
        if z < 4:
            return z
        f, v = db[z]
        if v < 0:
            return z
        f = weak(f)
        if f >= 4:
            a, b = db[f]
            if b == -1:
                return weak(app(a, app(v, -2)))
            if b >= 0 and a >= 4 and db[a][1] == -2:
                return weak(app(db[a][0], app(b, v)))
        return app(f, v)

    def cut(z, prior):
        @cache
        def strip(t):
            p = weak(t)
            if p < 4:
                return 2 if p == 0 else p
            i = p
            a = []
            while i >= 4 and db[i][1] >= 0:
                i, j = db[i]
                a.append(j)
            if prior and i == 0 and a[::-1] == prior:
                return 3
            f, x = db[p]
            return app(strip(f), strip(x))

        return strip(z)

    def canon(root):
        d = {0: 0, 1: 1, 2: 2, 3: 3}
        out = []

        def rec(t):
            if t in d:
                return d[t]
            f, x = db[t]
            i = rec(f)
            row = ["H", i] if x == -1 else ["B", i] if x == -2 else ["@", i, rec(x)]
            d[t] = len(out) + 4
            out.append(row)
            return d[t]

        rec(root)
        return out

    G = app(1, -1)
    C = app(G, -1)
    S = app(G, C)
    R = app(G, S)
    z = R
    for n in range(82):
        args = expand(z)
        assert len(args) == (1 if n < 81 else 7)
        z = args[-1]

    parts = [canon(cut(t, args[:i])) for i, t in enumerate(args)]

    # Compare as ordered trees by interning, independent of graph IDs.
    graph = json.loads((DATA / "split44.json").read_text())
    assert graph["code"][4] == ["B", 2] and graph["root"] == len(graph["code"]) + 3

    def load(rows, cut8):
        data = [2, 1, 2, 3]
        for tag, i, *rest in rows:
            assert tag in ("@", "H", "B")
            data.append(
                2
                if cut8 and len(data) == 8
                else app(data[i], data[rest[0]] if rest else -1 if tag == "H" else -2)
            )
        return data[-1]

    assert load(parts[4], False) == load(graph["code"], True)
    return parts


def free_bound(precision=32):
    """Stop as soon as the free count of a completed subproblem suffices."""
    c = fragile.A
    s = ("H", fragile.compose(c, fragile.compose(c, fragile.box(c))))
    h = fragile.compose(s, ("H", fragile.box(s)))

    class Enough(Exception):
        pass

    def observe(m, e):
        if m and m.bit_length() - 1 + e > 10**1000:
            raise Enough(m.bit_length() - 1 + e)

    try:
        count_trees(
            [fragile.call(h, fragile.X)],
            bound_weight=0,
            precision=precision,
            observe_free=observe,
        )
    except Enough as found:
        return found.args[0]
    raise ValueError("bound not reached")


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    assert rigid_copies.family(parse(HOLDOUT)) == 1
    assert (
        tromp_size.decimal(tromp_size.size(tromp_size.S)) + "\n"
        == (DATA / "tromp-s.txt").read_text()
    )
    assert expose_r() == 6972
    parts = splits()
    assert [len(a) for a in parts] == [1255, 2279, 2737, 2967, 122, 42, 28]
    stats = verify(parts)
    bridge = tuple(prove(mode=m) for m in ("bases", "necessity", "sufficiency"))
    assert bridge == (1631, 9, 1646)
    controls = tuple(prove(mode=m) for m in ("both", "p", "left"))
    assert controls == (15, 10265, 15360)
    print("Note 82 controls", controls)
    lower = free_bound()
    print("S checked. H and splits 5–7", stats)
    print(
        "log2 of first parameter uses in H is at least",
        str(lower)[:18] + "… (" + str(len(str(lower))) + " digits)",
    )
    print("R iff child 4 iff note 81 core", bridge, "Full normalization open.")


if __name__ == "__main__":
    sys.setrecursionlimit(5000)
    if sys.argv[1:] == ["--search"]:
        search()
    elif not sys.argv[1:]:
        replay()
    else:
        raise SystemExit("usage: python3 tromp.py [--search]")
