import unittest

import blc
import chain
import single_probe
import survey
import tactics


def witness(b, mask):
    body = 0
    for _ in range(b):
        body = body, 0
    j = (body,)
    body = 0
    for i in range(1, b + 1):
        operand = j
        if not (mask >> (i - 1)) & 1:
            for _ in range(i):
                operand = (operand,)
        body = body, operand
    return (body,), j


class SingleProbe(unittest.TestCase):
    def compare(self, t, mask, n):
        self.assertEqual(single_probe.spectrum(t), mask)
        sizes = [single_probe._replay(t, d) for d in range(1, n + 1)]
        self.assertEqual(
            single_probe.minimum_labels(t), min(filter(None, sizes), default=None)
        )
        for d in range(1, n + 1):
            self.assertEqual(
                single_probe.validate(t, {"d": d}), bool(mask & (1 << (d - 1)))
            )

    def test_all_subsets(self):
        for mask in range(256):
            self.compare(witness(8, mask), mask, 10)

    def test_small(self):
        for n in range(4, 23):
            for t in blc.generate("bits", n):
                mask = single_probe.spectrum(t)
                self.compare(t, mask, 10)
                if chain.pair(t) == 0:
                    self.assertTrue(mask & 1)
                if mask:
                    self.assertNotEqual(blc.run(t).status, "halt")

    def test_replay(self):
        t = witness(4, 10)
        bits = blc.encode(t)
        self.assertNotEqual(chain.pair(t), 0)
        proof = next(tactics.portfolio("head", bits, False))
        self.assertEqual(proof, {"rule": "single_probe", "d": 2})
        for mode in ("full", "head"):
            self.assertEqual(survey.check(mode, bits, proof), "diverge")
            with self.assertRaises(ValueError):
                survey.check(mode, bits, dict(proof, d=3))
        self.assertIsNone(single_probe.prove((0, 0)))
        self.assertFalse(single_probe.validate((0, 0), {"d": 1}))
        self.assertFalse(single_probe.validate(t, {"d": True}))
        self.assertIsNone(single_probe.prove((0,)))
