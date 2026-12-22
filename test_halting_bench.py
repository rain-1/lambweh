import unittest
from itertools import combinations
from random import Random

import lazy_halt
from blc import generate, parse
from halting_bench import plain
from halting_cover import best, minimum, union
from halting_portfolio import select


class Halting(unittest.TestCase):
    def test_erasure(self):
        d = parse("00011010")
        omega = d, d
        identity = (0,)
        for cut in (False, True):
            self.assertIsNone(lazy_halt.search(omega, cut=cut))
            self.assertIsNone(lazy_halt.search(((0, omega),), cut=cut))
            self.assertTrue(lazy_halt.search(((identity,), omega), cut=cut))
            self.assertTrue(lazy_halt.search(d, cut=cut))
            self.assertIsNone(lazy_halt.search(d, cut=cut, limit=1))

    def test_small(self):
        for n in range(4, 21):
            for t in generate("bits", n):
                yes = bool(lazy_halt.search(t, cut=False))
                self.assertEqual(yes, bool(lazy_halt.search(t, cut=True)))
                if yes:
                    self.assertTrue(plain(t))

    def test_minimum(self):
        rng = Random(163)
        for _ in range(50):
            masks = {j: rng.randrange(1024) for j in range(8)}
            goal = union(masks, masks)
            k = next(
                n
                for n in range(9)
                if any(union(masks, c) == goal for c in combinations(masks, n))
            )
            self.assertEqual(len(minimum(masks)), k)
            self.assertEqual(best(masks, k)[0], goal.bit_count())

    def test_select(self):
        data = {"a": {"x": 20001, "y": 1}, "b": {"x": -5, "y": 1}}
        # Never choose using the held-out row, even to break a tie.
        self.assertEqual(select(data, {"a"}, {"b"}, ("x", "y"), 1)["test"], "0")
        self.assertEqual(select(data, {"a"}, {"b"}, ("x", "y"), 2)["total"], "2")
