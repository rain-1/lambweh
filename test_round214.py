"""Regressions for symbolic grades and word summaries."""
import unittest
import blc
import parametric_grade as g
import word28 as w
from normal_size import trees


class GradeTests(unittest.TestCase):
    def test_examples(self):
        delta = ((0, 0),)
        omega = (delta, delta)
        self.assertTrue(g.verdict(omega, weak=True))
        self.assertTrue(g.verdict((omega,)))
        self.assertFalse(g.verdict((omega,), weak=True))
        ident = (0,)
        self.assertFalse(g.verdict(((ident,), omega)))
        self.assertFalse(g.verdict(((0, omega),)))
        self.assertFalse(g.verdict(omega, budget=0))
        for p in (0, -1, 0.5):
            with self.assertRaises(ValueError):
                g.verdict(omega, p)

    def test_normalizing(self):
        for size in range(4, 17):
            for term in blc.generate("size", size):
                self.assertGreater(trees(term).bits, 0)
                for p, q in [(1, 1), (2, 1), (1, 3)]:
                    self.assertFalse(g.verdict(term, p, q))

    def test_conditional_zero(self):
        src = "0100011010000110000001010111100111100011101010"
        self.assertTrue(g.verdict(blc.parse(src)))
        self.assertFalse(g.verdict(blc.parse(src), weak=True))

    def test_regeneration(self):
        w.controls()
        self.assertGreater(w.lower(50)[2], 50)
        self.assertEqual(w.small("", w.PREFIX + ["X", "Y"], 90),
                         ("X", ["HX", "KKX", "KKKX", "Y"]))


if __name__ == "__main__":
    unittest.main()
