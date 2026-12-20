"""Induction, arithmetic and safety checks for note 107."""

import json
import unittest
import fan_induction as fi
import return_fan as rf
from lookup import Index


class Induction(unittest.TestCase):
    def test_from_bits(self):
        plan = json.loads(fi.PLAN.read_text())
        data = fi.prove(plan)
        self.assertEqual(
            json.loads(json.dumps(data)),
            json.loads((fi.DATA / "clock.json").read_text()),
        )
        g0, g1, a, b, c = fi.recurrence(data)
        self.assertEqual((a, b, c), (54012294055455, 27006147027727, 14901445656576))
        self.assertEqual(
            data["seed"] + g0, 66705836466779629778177097141018891589787362080
        )
        self.assertEqual(
            data["seed"] + g0 + g1,
            3602935254458828110973553913084712770944549374912542151655072,
        )
        data["matrix"][6] = fi.Linear.basis(6)
        with self.assertRaises(ValueError):
            fi.recurrence(data)

    def test_ledger(self):
        with Index(church=None) as db:
            row = db.lookup(rf.BITS)
            self.assertEqual((row["head"], row["full"]), ("halt", "diverge"))
            self.assertEqual(row["evidence"]["full"], "fans/proofs.json")
        old = (rf.DATA / "remaining45.csv").read_text().splitlines()
        new = (fi.DATA / "remaining45.csv").read_text().splitlines()
        self.assertEqual(new, [line for line in old if line.split(",")[0] != rf.BITS])
        self.assertEqual(len(new) - 1, 32)

    def test_bad_premises(self):
        plan = json.loads(fi.PLAN.read_text())
        with self.assertRaises(ValueError):
            fi.prove(plan, "0010")
        plan["prefix"] = plan["old"][0]
        with self.assertRaisesRegex(ValueError, "first wrap"):
            fi.skeleton(plan)
        g = fi.Graph()
        for u in [fi.F, fi.X, fi.ANY, g.app(fi.WRAP, fi.F)]:
            with self.assertRaises(ValueError):
                fi.run(g, {}, u, [])
        with self.assertRaises(ValueError):
            fi.run(g, {fi.T: fi.Effect(2, (), 1)}, fi.T, [fi.F])

    def test_tail_and_wildcards(self):
        g = fi.Graph()
        a = fi.ARGS[0]
        for cost in [0, 1]:
            e = fi.Effect(1, (g.app(fi.H, a),), cost)
            _, stack, n, _ = fi.run(g, {fi.T: e}, fi.T, [a, fi.B])
            self.assertEqual(n, cost)
            self.assertEqual(stack, [g.app(fi.H, a)] + ([] if cost else [fi.B]))
        # A context is not an ordinary application even if its second field agrees.
        x = {fi.T: fi.Effect(1, (g.app(fi.WRAP, a),), 1)}
        y = {fi.T: fi.Effect(1, (g.app(fi.ANY, a),), 1)}
        with self.assertRaises(ValueError):
            fi.includes(g, y, x)
        self.assertEqual(fi.widen(g, x, y)[fi.T].outputs, (fi.ANY,))
        self.assertFalse(g.exact(g.compose(fi.F, fi.ANY)))
