"""Independent finite checks for the tower frontiers and the three halters."""

import csv
import json
import unittest

import blc
import call_table
from head_normal import expose
from lookup import Index
import tower_induction as tw
from stack_induction import apply, lift, step

records = json.loads((tw.DATA / "proofs.json").read_text())


def source(n, row):
    with (tw.ROOT / f"stacks/remaining{n}.csv").open() as f:
        return blc.parse(list(csv.DictReader(f))[row - 1]["input"])


class Towers(unittest.TestCase):
    def test_replay(self):
        tw.replay()

    def test_frontiers(self):
        self.assertEqual(len(records), 28)
        with Index(church=None) as db:
            for n, count, heads in ((45, 17, 3), (46, 70, 15)):
                for p in records:
                    bits = p["input"]
                    if len(bits) != n:
                        continue
                    self.assertEqual(blc.encode(source(n, p["row"])), bits)
                    ans = db.lookup(bits)
                    self.assertEqual(ans["full"], p["verdict"])
                    self.assertEqual(
                        ans["head"], "diverge" if p["mode"] == "head" else "halt"
                    )
                with (tw.DATA / f"remaining{n}.csv").open() as f:
                    rest = list(csv.DictReader(f))
                self.assertEqual(len(rest), count)
                self.assertEqual(sum(r["head"] == "unknown" for r in rest), heads)
                for r in rest:
                    self.assertEqual(db.lookup(r["input"])["full"], "unknown")

    def test_independent_halts(self):
        for row, work in [(4, 1179943), (8, 606431), (31, 1179948)]:
            p = call_table.search(source(46, row), False, 2000000)
            self.assertEqual((p["rule"], p["work"]), ("finite_calls", work))

    def test_identical_reduct(self):
        for row in (4, 31):
            t, rules = lift(source(46, row))
            for _ in range(25):
                t = step(t, rules)
            d, a = -2, -3
            self.assertEqual(rules[d], (2, (0, (0, 1))))
            self.assertEqual(rules[a], (1, (0, d)))
            self.assertEqual(t, apply(d, d, d, d, d, a))

    def test_ladder(self):
        for row in (26, 37):
            root, rules = lift(source(46, row))
            f, h, b = -5, -4, -3
            t = root
            w = f
            for n in range(8):
                w = tw.wrap((b,) * n, (h, w))
                for _ in range(5000):
                    t = step(t, rules)
                    op, xs = tw.spine(t)
                    if op == f and xs[0] == w:
                        break
                else:
                    self.fail(n)

    def test_skips_and_parity(self):
        for n, row in [(45, 18), (46, 71)]:
            root, rules = lift(source(n, row))
            f = root[1]
            h = rules[f][1][1][0]
            constructor = h if n == 45 else rules[h][1][1][0]
            w = f
            t = root
            for i in range(1, 7):
                w = constructor, w
                for elapsed in range(150000):
                    t = step(t, rules)
                    op, xs = tw.spine(t)
                    if op == f and xs[0] == w:
                        if row == 71:
                            cost = 0
                            for j in range(i + 1, 0, -1):
                                cost = i + 1 + j + (i + 1 - j) * cost
                            # The initial call starts one step before F F.
                            self.assertEqual(
                                elapsed + 1, cost + 2 * i + 10 + int(i == 1)
                            )
                        break
                else:
                    self.fail((row, i))

    def test_readback(self):
        value = (source(46, 8), ())
        depth = total = 0
        for j in range(65538):
            sig, args = expose(value, 200000, depth)
            depth += sig.binders
            total += sig.head_steps
            self.assertEqual(depth, 1 if j < 65534 else 2)
            self.assertEqual(sig.variable, 1 if j < 65534 or j == 65536 else 2)
            self.assertEqual(len(args), int(j < 65537))
            if args:
                value = args[0]
        self.assertEqual(total, 131089)

    def test_small(self):
        # No positive rule should accidentally classify a small divergent term.
        with Index(church=None) as db:
            for n in range(4, 21):
                for t in blc.generate("bits", n):
                    proof = tw.prove(t)
                    if proof:
                        self.assertEqual(
                            db.lookup(blc.encode(t))[proof["mode"]], proof["verdict"]
                        )

    def test_buffer(self):
        # Direct computation of the induction hypothesis on an opaque operand.
        for j, rounds in [(2, 4), (38, 4), (89, 4)]:
            root, rules = lift(source(46, j))
            p = tw.buffer(root, rules)
            op, b = next(
                (x, y)
                for x, (n, u) in rules.items()
                for y in rules
                if n == p["r"] + 2 and u == apply(0, n - 1, (y, n - 1))
            )
            f = next(x for x, v in rules.items() if v == (1, (0, (0, (op, 0)))))
            v = (f, f) if j == 38 else f
            for m in range(p["m"], p["m"] + rounds):
                t = v, 1
                target = apply(f, 1, *([(b, 1)] * m))
                for _ in range(60000):
                    if t == target:
                        break
                    t = step(t, rules)
                else:
                    self.fail((j, m))
                v = v, (op, v)

    def test_interval(self):
        _, rules = lift(source(45, 21))
        f, h, k, q = -5, -4, -2, -3
        self.assertEqual(rules[q], (2, 1))
        u = f
        for i in range(4):
            d = 2 ** (i + 1) - 1
            for seed in [q, (q, 1)]:
                t = seed
                for j in range(d):
                    v = apply(u, t, q)
                    for _ in range(10000):
                        if (j % 2 == 0) == (seed == q):
                            if v == q:
                                break
                        elif type(v) == tuple and v[0] == q:
                            break
                        v = step(v, rules)
                    else:
                        self.fail((i, j))
                    t = k, t
                v = u, t
                for _ in range(10000):
                    if v == seed:
                        break
                    v = step(v, rules)
                else:
                    self.fail((i, seed))
            u = h, u
