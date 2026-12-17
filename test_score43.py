"""Small independent reductions for the BBλ(43) comparison."""

import unittest
from itertools import product

import normal_size
import score43 as score
from blc import encode, parse
from refine import lift


def word(n, mask):
    w = 0
    for i in range(n + 1):
        if i:
            w = (1, w)
        if mask & (1 << i):
            w = ((lift(w, 1), 0),)
    return ((w,),)


class Comparison(unittest.TestCase):
    def test_length(self):
        u = 0
        f = score.WINNER[1]
        for i in range(15):
            self.assertEqual(normal_size.stack((u,)).bits, score.final_bits(i))
            self.assertEqual(normal_size.trees((u,)).bits, score.final_bits(i))
            u = f, u

    def test_ornaments(self):
        for n, m in product(range(1, 4), repeat=2):
            for a, b in product(range(2 << n), range(2 << m)):
                first, second = word(n, a), word(m, b)
                self.assertEqual(score.decorated(first), (n, not a))
                t = first, second
                self.assertEqual(score.numeral(t), (m**n, not (a or b)))
                self.assertLessEqual(normal_size.stack(t).bits, score.iteration_bound(t))
        # The final binder captures the head, so this is not a fresh wrapper.
        self.assertIsNone(score.decorated((((((0, 1), 0),),),)))

    def test_actions(self):
        for i in range(1, 21):
            t = word(i, 0), score.K
            self.assertEqual(normal_size.stack(t).bits, score.iteration_bound(t))
        self.assertEqual(normal_size.stack(score.SPINE, 1000000).bits, 262155)
        for t in (score.SPINE, score.NUMERALS, score.PUSHER, score.WINNER):
            self.assertEqual(len(encode(t)), 43)
            self.assertEqual(parse(encode(t)), t)

    def test_one_pair(self):
        # F² D has a numeral spine too large to read back. Test the
        # append operation and the initial c=4 separately on small data.
        d = score.D
        f = score.WINNER[1]
        for i in range(1, 4):
            z = 0
            for _ in range(i):
                z = (z, d), word(i, 0)
            actual = f, word(i, 0)
            self.assertEqual(normal_size.stack(actual).bits,
                             normal_size.stack((z,)).bits)
        self.assertEqual(normal_size.stack((d, d)).bits, 5 * 4 + 6)


if __name__ == "__main__":
    unittest.main()
