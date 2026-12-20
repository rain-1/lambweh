import csv
import unittest

import blc
import ordinal as o


class Records(unittest.TestCase):
    def test_sizes_and_paths(self):
        for n, k in o.FINITE.items():
            t = o.record(n)
            self.assertEqual(len(blc.encode(t)), n)
            self.assertEqual(o.observe(t, []), k)
        for n, j in o.OMEGA.items():
            t = o.record(n)
            self.assertEqual(len(blc.encode(t)), n)
            self.assertEqual(o.observe(t, []), "limit")
            self.assertEqual(o.observe(t, [o.ZERO]), j)
            self.assertEqual(o.observe(t, [o.TWO]), 2 + j)
            self.assertIsNone(o.bounded(t, n))
            self.assertEqual(o.bounded(t, n + 1), "finite-branches")

    def test_counterexamples(self):
        self.assertIsNone(o.observe(o.I, []))
        # L (λn. n S S) fails at the very first branch.
        bad = ((((2, (((0, 2), 2),)),),),)
        self.assertIsNone(o.observe(bad, [o.ZERO]))
        self.assertEqual(o.observe(bad, []), "limit")
        with self.assertRaises(o.Budget):
            o.observe(o.record(27), [o.TWO], steps=1)

    def test_ledger(self):
        with open("results/ordinals.csv") as f:
            rows = list(csv.DictReader(f))
        self.assertEqual([int(row["bits"]) for row in rows], list(range(4, 39)))
        for row in rows:
            n = int(row["bits"])
            self.assertEqual(int(row["total"]), blc.count("bits", n))
            self.assertEqual(
                sum(int(x) for x in list(row.values())[2:]), int(row["total"])
            )
            self.assertEqual(int(row["record"]), int(o.record(n) is not None))
            self.assertEqual(int(row["open"]), 0)
