"""Regression and soundness probes for the positive-iterate prover."""

import unittest

import advance_iterates
import blc
import iterate_classes as ic
import survey
import tactics


def numeral(n):
    v = 0
    for _ in range(n):
        v = (1, v)
    return ((v,),)


U = ((0, 0),)
OMEGA = U, U
K = ((1,),)


class Iterates(unittest.TestCase):
    def test_positive_family(self):
        for m in (1, 2, 3, 10, 40):
            h = (((0, numeral(m)), 0),)
            # H^k K enters the positive numerals after one step.
            for n in (1, 2, 9):
                t = (numeral(n), h), K
                p = ic.search(t)
                self.assertGreater(p["invariants"], 0)
                for mode in ("full", "head"):
                    self.assertEqual(survey.check(mode, blc.encode(t), p), "halt")
                self.assertFalse(ic.validate(t, dict(p, judgments=p["judgments"] + 1)))

    def test_unknown(self):
        for t in [OMEGA, (OMEGA,), ((0, OMEGA),), ((numeral(2), U), U)]:
            for policy in ic.POLICIES:
                self.assertIsNone(ic.attempt(t, policy, 3000))
        self.assertIsNone(ic.search((U, numeral(2)), limit=0))

    def test_weakening(self):
        h = (((0, numeral(2)), 0),)
        t = (((0, 0), ((2,),)),), h
        p = ic.search(t)
        self.assertTrue(ic.validate(t, p))
        self.assertGreater(p["invariants"], 0)

    def test_early_capture(self):
        # λx.λy.y (x y) must keep x bound to the original argument.
        # Substituting U for both x and y leaves a required copy of Ω.
        t = (((((0, (1, 0)),),), U), U)
        self.assertIsNone(ic.attempt(t, "early", 3000))
        self.assertIsNotNone(ic.attempt((t[0], (0,)), "early", 3000))

    def test_frontiers(self):
        for n, total, weak in [(45, 11, 2), (46, 42, 27)]:
            rows, left = advance_iterates.advance(n)
            self.assertEqual(len(rows), total)
            self.assertEqual(sum(r["previous_head"] == "unknown" for r in rows), weak)
            self.assertEqual(len(rows) + len(left), len(advance_iterates.inventory(n)))
            g = next(r["input"] for r in rows if r["previous_head"] == "unknown")
            for mode in ("head", "full"):
                p = tactics.discover(mode, g)
                self.assertEqual(survey.check(mode, g, p), "halt")


if __name__ == "__main__":
    unittest.main()
