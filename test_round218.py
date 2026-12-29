"""Cross-checks for the three 46-bit proofs, including finite-state transitions."""
from itertools import product
import unittest

import blc
import eleven46
import six46
import word28
import word_counters as c
import word_family as family
import word_pump as w


class WordProof(unittest.TestCase):
    def test_exact_input(self):
        word28.controls()
        p = w.decide(word28.SOURCE)
        self.assertEqual(p["head_steps"], 1)
        self.assertEqual(p["rebase"], (13, "RRIHH", 90, "H"))
        self.assertEqual(p["entries"], 12589)
        self.assertEqual((p["base"], p["n"]), ("HHIIHHIIHIHIHIHIHH", 1))
        self.assertEqual(p["profile"], family.j_list(5))
        self.assertEqual(p["cycle"], (5, 12))
        self.assertIsNone(w.enter("H", budget=10))

    def test_counter_certificate(self):
        j = family.j_list(5)
        first, period, pairs = c.prove(j)
        self.assertEqual((first, period), (5, 12))
        self.assertEqual(pairs, ((0, 0), (1, 0), (0, 0), (1, 2))*4)
        self.assertEqual(c.state(j, 5), c.state(j, 17))
        expected = [[1, 0, 3, 0], [0]*4, [3, 0, 1, 0], [0]*4]
        for n in range(1, 17):
            self.assertEqual(c.grades(j, n, 0)[1:5], expected[n % 4])
            self.assertEqual(c.grades(j, n, 1)[1:3], [0, 0])
            self.assertEqual(c.grades(j, n, 2)[0], 0)
        self.assertIsNone(c.prove((2, 2)))
        self.assertIsNone(c.profile("HH"))
        with self.assertRaises(ValueError):
            c.prove((1, 3))

    def test_window_transition(self):
        for j in ((2, 3), (3, 2, 2), family.j_list(5)):
            for n in range(1, 45):
                r, cap, window = c.state(j, n)
                nxt = tuple(((-(r+2) % (1+row[-1])),) + row[:-1] for row in window)
                self.assertEqual(((r+1) % 12, min(cap+1, 3), nxt), c.state(j, n+1))

    def test_short_profiles(self):
        for length in range(2, 7):
            for j in product((2, 3), repeat=length):
                self.assertEqual(bool(c.prove(j)), all(
                    family.stream_index(reversed(j), n) is not None for n in range(1, 17)))

    def test_other_sources(self):
        for b in ("HHIIHH", "HHIIHHII"+"HI"*4+"HH", "HHIIHHII"+"HI"*10+"HH"):
            for n in (1, 2, 4):
                t = (w.DIRECT, w.word("I"+"HI"*n+b, w.DIRECT))
                hit = w.decide(blc.encode(t))
                self.assertEqual((hit["base"], hit["n"]), (b, n))
        for t in ((w.F, (0,)), w.F, w.DIRECT, ((0,), w.F)):
            self.assertIsNone(w.decide(blc.encode(t)))


class Controls(unittest.TestCase):
    def test_all_three(self):
        self.assertEqual(six46.decide(six46.SOURCE), "diverge")
        self.assertEqual(eleven46.decide(eleven46.SOURCE), "full")
        self.assertIsNotNone(w.decide(word28.SOURCE))
        for src in (six46.SOURCE, eleven46.SOURCE, word28.SOURCE):
            # A divergent operand can be thrown away.
            erasing = blc.encode((((0,),), blc.parse(src)))
            self.assertEqual(six46.decide(erasing), "unknown")
            self.assertIsNone(eleven46.decide(erasing))
            self.assertIsNone(w.decide(erasing))

    def test_small_normalizers(self):
        from normal_size import trees
        for size in range(4, 17):
            for t in blc.generate("size", size):
                self.assertGreater(trees(t).bits, 0)
                bits = blc.encode(t)
                self.assertIsNone(eleven46.decide(bits))
                self.assertIsNone(w.decide(bits))
                self.assertEqual(six46.decide(bits), "unknown")


if __name__ == "__main__":
    unittest.main()
