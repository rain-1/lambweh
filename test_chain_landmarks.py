"""Regression cases for notes 85 and 86."""

import importlib.util
import json
import unittest

import blc
import chain_fragment
import chain_landmarks
import chain_ledger
import probe_order

Z3 = importlib.util.find_spec("z3") is not None
D = chain_landmarks.D
I = chain_landmarks.I


def step(t):
    a, b = t
    return (step(a), b) if len(a) == 2 else blc.subst(a[0], b)


def advance(t, n):
    for _ in range(n):
        t = step(t)
    return t


class Landmarks(unittest.TestCase):
    def test_examples(self):
        rows = json.loads(chain_ledger.SUMMARY.read_text())["final"]
        a, b, c, e, j = [blc.parse(r["bits"]) for r in rows]
        # Check the recurrent shapes with the original de Bruijn syntax.
        self.assertEqual(advance(a, 4)[0], step(a))
        self.assertEqual(advance(b, 8), ((D, D), D))
        self.assertEqual(advance(c, 10), (advance(c, 3), c[1]))
        self.assertEqual(advance(e, 9), step(e))
        x, f = advance(j, 4)
        self.assertEqual(advance(j, 7), ((x, x[1]), f))

    def test_open(self):
        with self.assertRaises(ValueError):
            chain_landmarks.refutation(0)

    @unittest.skipUnless(Z3, "needs z3-solver")
    def test_final(self):
        self.assertEqual(
            chain_ledger.complete(), json.loads(chain_ledger.SUMMARY.read_text())
        )

    @unittest.skipUnless(Z3, "needs z3-solver")
    def test_winners(self):
        # Both plans must remain consistent with a concrete zero.
        for body in (1, (0, 1)):
            t = ((((body,),), (D, D)), I)
            self.assertIsNotNone(probe_order.synthesize(t, 3))
            self.assertIsNone(chain_landmarks.refutation(t))


class OperatorCutoff(unittest.TestCase):
    def test_positions(self):
        for u in [((1,),), ((0, (1,)),), (((1,),),)]:
            self.assertIsNone(chain_fragment.probe_bound(u))
        # Two captures inside an applied lambda, itself inside another call.
        t = ((((((1, 2),), 0),), 0),)
        self.assertIsNone(chain_fragment.bound(t))
        self.assertEqual(chain_fragment.probe_bound(t), 3)

    @unittest.skipUnless(Z3, "needs z3-solver")
    def test_new_fragment(self):
        yes = blc.parse("01000100010111000101001101000011010")
        no = blc.parse("010001100100110001000011010")
        for t in (yes, no):
            self.assertIsNone(chain_fragment.bound(t))
            self.assertIsNotNone(chain_fragment.probe_bound(t))
        self.assertTrue(probe_order.validate(yes, chain_fragment.decide(yes)))
        self.assertIsNone(chain_fragment.decide(no))
