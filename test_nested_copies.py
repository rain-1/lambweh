import unittest

import nested_copies as nc
import rigid_copies as rc
from blc import parse
from test_box_cycle import FORWARD, REVERSE


class NestedCopies(unittest.TestCase):
    def test_y_depth(self):
        # A long branch without Y must not contribute to the Y depth.
        code = (("@", rc.X, rc.X), ("@", rc.X, 4), ("@", rc.Y, 5))
        self.assertEqual(rc.statistics(code)[-2:], (4, 1))
        self.assertEqual(rc.statistics(code[:-1])[-1], 0)
        self.assertEqual(rc.statistics((("@", rc.X, rc.Y),))[-1], 2)

    def test_cuts(self):
        self.assertIsNone(nc.inspect(parse(REVERSE), 1))
        self.assertIsNone(nc.inspect(parse(FORWARD), 1, power=10))
        with self.assertRaises(ValueError):
            nc.inspect(parse(FORWARD), 0)

    def test_outer(self):
        term = parse(FORWARD)
        stats, code = nc.inspect(term, 1000)
        self.assertEqual(code, rc.inspect(term, 1000)[1])
        self.assertEqual(stats, dict(first=81, coverage=5, goals=6988056, calls=2654648,
                                     gain=2654647, heads=1000, trials=211, matches=209,
                                     before_beta=209))
        bounds = nc.lift(stats, code)
        self.assertEqual(bounds["size_exponent"], 39551 * 2654647 * 209)
        self.assertEqual(bounds["beta_exponent"], bounds["size_exponent"])
        self.assertEqual(bounds["inner_goals"], 312502)
        self.assertEqual(bounds["inner_y_depth"], 312490)
        self.assertEqual(bounds["head_path"], 173376638796703)
