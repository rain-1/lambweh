"""Probe lower bounds, order synthesis, and independent table replay."""

import importlib.util
import json
import unittest
from pathlib import Path

import blc
import probe_order as order
import single_probe
import survey
from chain import Chain

D = ((0, 0),)
OMEGA = D, D
LAST = "01000110010110000000011001110101000011010"
PENULT = "010001100101100000000110101000011010"


def hierarchy(k):
    seed = D
    for _ in range(k - 1):
        seed = (seed,)
    for _ in range(k):
        seed = 0, seed
    return (seed,), D


def tradeoff(n):
    arg = D
    for _ in range(n):
        arg = (arg,)
    for _ in range(n):
        arg = arg, D
    return ((((1,),), OMEGA), OMEGA), arg


class Probes(unittest.TestCase):
    def test_strict(self):
        for k in range(1, 9):
            t = hierarchy(k)
            table = Chain(k).app
            self.assertEqual(order.endpoints(table), tuple(range(1, k + 1)))
            self.assertTrue(order.validate(t, order.certificate(table)))
            self.assertEqual(order.value(t, table, full=True), 0)

    def test_tradeoff(self):
        a = order.expand((0, 1), ((0, 0, 1, 3), (0, 0, 2, 3)))
        for n in (2, 3, 7, 10, 40):
            t = tradeoff(n)
            self.assertEqual(single_probe.minimum_labels(t), n + 3)
            self.assertEqual(order.value(t, a), 0)

    def test_corruption(self):
        proof = order.certificate(Chain(3).app)
        for mode in ("full", "head"):
            self.assertEqual(survey.check(mode, LAST, proof), "diverge")
            with self.assertRaises(ValueError):
                survey.check(mode, LAST, dict(proof, probes=[1, 3, 2]))
        t = blc.parse(LAST)
        self.assertFalse(order.validate(t, {}))
        self.assertFalse(order.validate(t, dict(proof, columns=[[0, 1]])))
        self.assertFalse(order.validate(t, dict(proof, probes=[0, 1, 2])))
        self.assertFalse(order.validate(0, proof))
        self.assertIsNone(order.quick(0))
        proof["columns"][0][2] = 4
        self.assertFalse(order.validate(t, proof))

    def test_batch(self):
        sample = [
            OMEGA,
            (0,),
            (D, (0,)),
            hierarchy(2),
            tradeoff(3),
            blc.parse(PENULT),
            blc.parse(LAST),
        ]
        for n, count in ((3, 3), (4, 132), (5, 2850)):
            batch = order.PairBatch(n)
            self.assertEqual(len(batch.tables), count)
            for t in sample:
                m = batch.mask(t)
                for i, a in enumerate(batch.tables):
                    self.assertEqual(
                        bool((m >> i) & 1), order.value(t, a, full=True) == 0
                    )

    def test_policy(self):
        data = json.loads(
            (Path(__file__).parent / "results/probes/bench.json").read_text()
        )
        self.assertEqual(
            [order.certificate(a) for a in order.SHORTLIST], data["policy"]
        )


@unittest.skipUnless(importlib.util.find_spec("z3"), "optional z3-solver missing")
class Orders(unittest.TestCase):
    def test_lower_bounds(self):
        for k in range(1, 6):
            t = hierarchy(k)
            if k > 1:
                self.assertIsNone(order.synthesize(t, k - 1))
            p = order.minimum(t, k)
            self.assertEqual((len(p["probes"]), len(p["columns"][0])), (k, k + 2))
        for bits, k in ((PENULT, 2), (LAST, 3)):
            t = blc.parse(bits)
            self.assertIsNone(order.synthesize(t, k - 1))
            self.assertIsNone(order.synthesize(t, 4, 4))
            self.assertTrue(order.validate(t, order.synthesize(t, k, 5)))

    def test_reference(self):
        for t in (OMEGA, (0,), (D, (0,)), hierarchy(2), tradeoff(3), blc.parse(LAST)):
            p = order.minimum(t, 1)
            self.assertEqual(
                len(p["columns"][0]) if p else None, single_probe.minimum_labels(t)
            )
        with self.assertRaises(ValueError):
            order.synthesize(0)
