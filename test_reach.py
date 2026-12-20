"""Small executable witnesses for notes 87 and 88."""

import unittest
from itertools import combinations

import blc
import flow
import probe_order
import single_probe
from reach_analysis import cover, report


def separated(n):
    identity = (0,)
    dup = ((0, 0),)
    h = dup
    for _ in range(n):
        h = ((h, (identity, 0)),)
    return (((((0, identity), (0, dup)), (0, dup)),), h)


class Reach(unittest.TestCase):
    def test_histories(self):
        for n in range(7):
            t = separated(n)
            self.assertEqual(len(blc.encode(t)), 48 + 12 * n)
            self.assertEqual(
                probe_order.value(t, probe_order.SHORTLIST[2], full=True), 0
            )
            self.assertIsNone(single_probe.prove(t))
            for mode in (0, 1):
                for k in range(n + 1):
                    info = {}
                    self.assertIsNone(flow.analyze(t, k, 60000, mode, diagnostic=info))
                    self.assertEqual(info["status"], "possible")
                self.assertTrue(flow.analyze(t, n + 1, 60000, mode))

    def test_converse(self):
        t = blc.parse("0100011000110000101101010")
        self.assertTrue(flow.analyze(t, 0))
        self.assertIsNone(single_probe.prove(t))

    def test_pump_and_cycle(self):
        t = blc.parse("01000110100001010110001010011010")
        self.assertEqual(blc.run(t, 32, 1000).status, "pump")
        self.assertNotEqual(blc.run(t, 32, 1000, allow_growth=False).status, "loop")

    def test_cover(self):
        self.assertEqual(cover([frozenset()]), [])
        sets = [frozenset(p) for p in ("ab", "bc", "ad", "acd", "bc", "cd")]
        self.assertEqual(cover(sets), ["a", "c"])
        for n in range(1, len(sets) + 1):
            xs = sets[:n]
            expected = next(
                list(c)
                for size in range(5)
                for c in combinations("abcd", size)
                if all(q.intersection(c) for q in xs)
            )
            self.assertEqual(cover(xs), expected)

    def test_witness(self):
        rows = {
            b: {"truth": "yes", "A": "1", "B": v}
            for b, v in [("00", "?"), ("0101", "0"), ("101", "0"), ("11", "1")]
        }
        stats, pairs, _ = report(rows, ["A", "B"])
        self.assertEqual(pairs[0], ("A", "B", 1, 3, 0, 1, "101"))
        self.assertEqual(stats["methods"]["B"]["proper_subset_of"], ["A"])


if __name__ == "__main__":
    unittest.main()
