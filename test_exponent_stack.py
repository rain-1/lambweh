import itertools
import unittest

import blc
import closures
import exponent_stack as e
import survey
from induction import apply
from refine import beta

BITS = "01000110100001100110000001100001011110101110"


def normal(t):
    if type(t) == int:
        return t
    if len(t) == 1:
        return (normal(t[0]),)
    f, x = map(normal, t)
    if type(f) == tuple and len(f) == 1:
        return normal(beta(f[0], x))
    return f, x


class Stack(unittest.TestCase):
    def test_holdout(self):
        p = e.search(blc.parse(BITS))
        self.assertEqual(p["cut"], 7)
        self.assertEqual(p["offset"], 1587)
        self.assertEqual(p["powers"], [513, [1, 513]])
        self.assertEqual(p["final"], ["P", ["A", [1, [1, 513]]]])
        for mode in ("full", "head"):
            self.assertEqual(survey.check(mode, BITS, p), "halt")
            with self.assertRaises(ValueError):
                survey.check(mode, BITS, dict(p, offset=1586))

    def test_small_costs(self):
        letters = (e.D, e.turn(e.D), (e.D, e.D), e.turn((e.D, e.D)))
        checks = 0
        for n in (1, 2, 3, 4):
            for h, *args in itertools.product(letters, repeat=n):
                t = apply(h, args)
                p = e.search(t)
                if not p or p["powers"] or p["offset"] > 10000:
                    continue
                cost, _ = closures.count_steps(t, limit=60000)
                self.assertEqual(cost, p["offset"])
                checks += 1
        self.assertGreater(checks, 150)

    def test_readback(self):
        a = e.D
        for i in range(4):
            k = 2**i
            self.assertEqual(len(blc.encode(normal(((0, a),)))), (k + 17) * 2**(k - 1) + 12)
            a = e.turn(a)
        self.assertIsNone(e.search((e.D, (0,))))
