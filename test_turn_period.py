import unittest

import blc
import survey
import turn_period
from test_turn_trees import LEFT, RIGHT


class TreePeriods(unittest.TestCase):
    def test_periods(self):
        for bits, expected in [
            (LEFT, (3201696, 223984, 47314, 6034, 154)),
            (RIGHT, (72686509, 32297348, 4850840, 1420697, 240)),
        ]:
            t = blc.parse(bits)
            p = turn_period.search(t)
            keys = ("start", "period", "growth", "copies", "nodes")
            self.assertEqual(tuple(p[k] for k in keys), expected)
            self.assertEqual(survey.check("full", bits, p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", bits, p)
            # The very same return proof also applies without the initial redex.
            f = t[1]
            self.assertTrue(turn_period.validate((f, f), dict(p, laws=[0, 1, 1])))

    def test_fail_closed(self):
        t = blc.parse(LEFT)
        p = turn_period.search(t)
        self.assertIsNone(turn_period.search(t, (1000,)))
        self.assertIsNone(turn_period.search(blc.parse(RIGHT[:-4] + "1010")))
        for change in (dict(start=-1), dict(start=p["start"] - 1), dict(period=0),
                       dict(period=p["period"] - 1), dict(period=True), dict(kind="right"),
                       dict(growth=0), dict(laws=[0, 1, 1]), dict(nodes=1), dict(copies=0)):
            with self.assertRaises(ValueError):
                survey.check("full", LEFT, dict(p, **change))
