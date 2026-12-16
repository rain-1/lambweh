"""Regression checks for the census and finite parts of its paper arguments."""

import json
import unittest
from collections import Counter

import bb42
import frontier42
import nf_families as families
import nf_flow
import nf_powers
import nf_reduce
import nf_table
import normal_size
from blc import count, encode, parse, run
from nf_stacks import K, normal
from nf_table import advance


def app(t, *args):
    for x in args:
        t = t, x
    return t


class Census(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = frontier42.proofs()
        cls.pilot = {
            r["id"]: r["bits"]
            for r in json.loads(bb42.DATA.read_text())["cases"]
            if not r["proof"]
        }

    def test_domains(self):
        self.assertEqual(count("bits", 42), 452574468)
        self.assertEqual(len(self.data), 14634)
        self.assertEqual(len(self.pilot), 41)
        self.assertEqual(
            Counter(self.data[b]["rule"] for b in self.pilot.values()),
            {"nf_flow": 10, "nf_table": 23, "stack": 5, "family": 3},
        )
        for b in self.pilot.values():
            self.assertEqual(nf_reduce.goal(b), b)
            self.assertFalse(frontier42.check(b, self.data[b]))

    def test_bad_table(self):
        b = self.pilot[252]
        p = self.data[b]
        t = advance(parse(b), p["cut"])
        self.assertTrue(nf_table.validate(t, p))
        self.assertFalse(nf_table.validate(t, dict(p, good=[True] * len(p["app"]))))
        self.assertFalse(nf_table.validate(t, dict(p, labels=[])))
        bad = [row.copy() for row in p["app"]]
        bad[1][1] = 0
        self.assertFalse(nf_table.validate(t, dict(p, app=bad)))

    def test_readback(self):
        d = families.D
        omega = (d, d)
        self.assertEqual(run((omega,)).steps, 0)
        for k in range(4):
            self.assertTrue(nf_flow.analyze((omega,), k))
            self.assertTrue(nf_flow.analyze(((0, omega),), k))
            self.assertIsNone(nf_flow.analyze(((d,), omega), k))
            self.assertIsNone(nf_flow.analyze(((0, (0, 0)),), k))

    def test_independent_trees(self):
        for b, p in self.data.items():
            if p["rule"] == "tree":
                t = parse("00" + b)
                expected = normal_size.trees(t)
                self.assertEqual(expected.bits, p["bits"])
                self.assertEqual(normal_size.closures(t), expected)

    def test_force164(self):
        f = parse(self.pilot[164])[1]
        u, v = -1, -2
        d = app(f, (f, u), K(u))
        z = app(f, u, app(f, u, K(u)), K(K(u)))
        b = app(d, app(d, v), K(v))
        self.assertEqual(
            advance(app(f, f, u, v), 8), app(u, app(u, app(u, z), K(z)), b)
        )
        self.assertEqual(normal(app(f, f, K(u))), normal((f, u)))

    def test_descent356(self):
        f = parse(self.pilot[356])[1]
        self.assertEqual(run(parse(self.pilot[356])).steps, 4)
        z, u, v, x, a, b, c = range(-1, -8, -1)

        # Templates use only opaque atoms and closed terms for x.
        def T(x):
            return (((x, (1, (x, (1,)))),),)

        h = T(f)
        self.assertEqual(advance((f, x), 1), (x, T(x)))
        self.assertEqual(normal(app(T(h), z, u, v)), normal((f, app(z, K((f, u)), v))))
        d = T(x)
        q = T(d)
        w = (x, K(b))
        self.assertEqual(advance(app(q, w, a, c), 4), (x, app(w, (d, K(a)), (x, K(c)))))
        self.assertEqual(normal((d, K(a))), K((x, a)))

    def test_swapped_words(self):
        for i in (386, 387):
            f = parse(self.pilot[i])[1]
            x, y = -1, -2

            def B(x, i=i):
                return (((0, K(K(x))), 0),) if i == 386 else (((x, K(K(2))), 0),)

            if i == 386:
                self.assertEqual(advance((B(x), B(y)), 4), (x, B(y)))
            else:
                self.assertEqual(normal(B(B(K(K(f))))), normal(f))

    def test_identity_and_score(self):
        f = parse(self.pilot[145])[1]
        self.assertEqual(families.verify_identity(f), 31)
        l = f, K(f)
        x = app(l, l, K(K(-1)))
        self.assertEqual(advance(x, 27)[0][0][0][0], K(K(K(K(-1)))))
        self.assertEqual(
            nf_powers.rank(encode((families.TRIPLE, nf_powers.H))), "champion"
        )
        for f, base, a, b in [(nf_powers.H, 2, 22, 18), (nf_powers.J, 3, 13, 9)]:
            x = 0
            for k in range(5):
                self.assertEqual(normal_size.trees((x,)).bits, a * base**k - b)
                x = f, x

    def test_numerals(self):
        l = families.family(r"\x.\z.x (\y.x z y)")

        def expanded(n):
            def layer(n, d):
                if n == 1:
                    return d + 1, d
                return d + 1, ((layer(n - 1, d + 1), 0),)

            return ((layer(n, 0),),)

        self.assertEqual(l, expanded(2))
        for n, m in [(2, 2), (3, 2), (2, 3)]:
            self.assertEqual(normal((expanded(m), expanded(n))), expanded(n**m))
