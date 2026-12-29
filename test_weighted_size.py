"""Independent small-step checks for the exact shared occurrence counter."""
import unittest

from blc import encode, generate, parse
from normal_size import Limit, Size, trees
from weighted_size import weighted


def shift(t, delta, cutoff=0):
    if type(t) is int:
        return t + delta if t >= cutoff else t
    return tuple(shift(a, delta, cutoff+(len(t) == 1)) for a in t)


def subst(t, a, i=0):
    if type(t) is int:
        return shift(a, i) if t == i else t - (t > i)
    return tuple(subst(y, a, i+(len(t) == 1)) for y in t)


def step(t):
    if type(t) is int:
        return None
    if len(t) == 2 and isinstance(t[0], tuple) and len(t[0]) == 1:
        return subst(t[0][0], t[1])
    for i, x in enumerate(t):
        y = step(x)
        if y is not None:
            return t[:i]+(y,)+t[i+1:]
    return None


class WeightedSize(unittest.TestCase):
    def test_literal_normal_order(self):
        hits = 0
        for n in range(4, 23):
            for t in generate("bits", n):
                u = t
                for k in range(80):
                    v = step(u)
                    if v is None:
                        self.assertEqual(weighted(t), Size(len(encode(u)), k), encode(t))
                        hits += 1
                        break
                    u = v
        self.assertEqual(hits, 6060)

    def test_outer_costs(self):
        # The same rigid shape appears under two different binders.
        for term in [(((1, 0),),), (((((2, 1), 0),),),), ((((1, 0),), 0),),
                     (((((1, 0),), (1, 0)),),)]:
            self.assertEqual(weighted(term), trees(term))

    def test_erasure(self):
        d = ((0, 0),)
        self.assertEqual(weighted((((0,),), (d, d))), Size(4, 1))
        with self.assertRaises(Limit):
            weighted((d, d), limit=50)
        with self.assertRaises(ValueError):
            weighted((1,))

    def test_repeated_head_cost(self):
        t = parse("01000101100000010110011100110110001101000011010")
        self.assertEqual(weighted(t), Size(10, 268041805961091197))
