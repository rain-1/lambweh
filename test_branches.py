"""Source replay, negative controls and independent arithmetic checks."""

import unittest
import json
from itertools import islice

import blc
import branch_frontier
import branch_words as words
import call_table
import deep47
import fixed_iterate
import head_normal
import lookup
import normal_size
import survey

PAD = "0100011010000001011101001110000001110011111010"
SKIP = "000100011010000110000101011100011001110101110"
DEEP = "01000110100001100110000001110011110011001100010"
I = (0,)
D = ((0, 0),)
OMEGA = D, D


class Branches(unittest.TestCase):
    def test_words(self):
        v = (blc.parse(PAD), ())
        w = (0, 0)
        for i, n in enumerate(islice(words.arities(), 27)):
            j, w = words.step(w)
            h, args = head_normal.expose(v, 50000, i)
            self.assertEqual((h.binders, h.arguments, j), (1, n, n))
            v = args[0]

    def test_families(self):
        f = blc.parse(PAD)[1]
        g = blc.parse(SKIP)[0][1]
        for x in (f, (((f[0][0], 0),),)):
            self.assertEqual(words.search((x, (x, x)))["lemma"], "padovan")
        self.assertIsNone(words.search(((f, f), I)))
        self.assertEqual(words.search((((g, g), I), OMEGA))["lemma"], "skips")
        # Replace the rigid pad by the bound parameter.
        body = g[0][1][0]
        bad = ((0, ((body[0], 0),)),)
        self.assertIsNone(words.search((bad, bad)))

    def test_cyclic(self):
        for head, rule in [(True, "bottom_calls"), (False, "cyclic_calls")]:
            p = call_table.search(OMEGA, head)
            self.assertEqual(p["rule"], rule)
            self.assertFalse(call_table.validate(OMEGA, dict(p, work=p["work"] - 1)))
            self.assertIsNone(call_table.search(((I,), OMEGA), head))
        self.assertIsNone(call_table.search((OMEGA,), True))
        self.assertEqual(call_table.search(((0, OMEGA),))["rule"], "cyclic_calls")
        self.assertEqual(call_table.search(((I,), D))["rule"], "finite_calls")
        self.assertIsNone(call_table.search(D, True, 1))
        self.assertIsNone(call_table.search(0, True))

    def test_panel(self):
        with lookup.Index(church=None) as db:
            rows = branch_frontier.run()
            self.assertEqual(len(rows), 11)
            for r in rows:
                m, p = r["mode"], r["proof"]
                self.assertEqual(db.lookup(r["input"])[m], r["verdict"])
                if p["rule"] != "bottom_calls":
                    with self.assertRaises(ValueError):
                        survey.check("head", r["goal"], p)
                with self.assertRaises(ValueError):
                    survey.check(m, r["goal"], dict(p, corrupted=True))
            self.assertEqual(db.lookup(DEEP)["full"], "halt")

    def test_costs(self):
        t = blc.parse(DEEP)
        r = normal_size.stack(t, profile=True)
        self.assertEqual(
            (r["weak"], r["binders"], r["variable"], r["arguments"]), (9, 2, 1, 2)
        )
        self.assertEqual(
            (len(str(r["head"])), r["bits"], r["total"] - 4 * r["head"]),
            (148, 151, -38),
        )
        size, nf = normal_size.trees(t, witness_bits=151)
        self.assertEqual(size, (r["bits"], r["total"]))

        def p(x):
            return x, (x, I)

        def q(x):
            return p(x), (p(x), I)

        tail = (((1, (q(2), p(0))),),)
        self.assertEqual(nf, (((p(1), (q(0), (q(0), tail))),),))
        self.assertEqual(len(blc.encode(nf)), 151)
        for n in range(4, 17):
            for t in blc.generate("bits", n):
                r = normal_size.stack(t, profile=True)
                self.assertEqual(tuple(r.values())[:5], head_normal.signature(t))

    def test_fixed_iterates(self):
        rows = json.loads(deep47.ALGEBRA.read_text())
        self.assertEqual(len(rows), 6)
        for row in rows:
            s, p = row["input"], row["proof"]
            self.assertEqual(survey.check("full", s, p), "halt")
            with self.assertRaises(ValueError):
                survey.check("full", s, dict(p, m=4))
            a = blc.parse(s)[1][0][1][1]
            body = 0
            for n in range(1, 9):
                body = a, body
                direct = normal_size.trees((body,)).bits
                self.assertEqual(fixed_iterate.size(dict(p, r=1, m=n)), (n, direct))
            small = D, ((0, a),)
            self.assertEqual(
                normal_size.trees(small).bits,
                fixed_iterate.size(fixed_iterate.search(small))[1],
            )
            if row["iterations"] == 256:
                self.assertEqual(
                    row["bits"], (282 * 3**255 if p["applied"] == 2 else 8 * 3**256 + 3)
                )
        self.assertIsNone(fixed_iterate.search((D, ((0, (((0, 1),),)),))))


if __name__ == "__main__":
    unittest.main()
