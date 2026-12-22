import json
import unittest
from math import isqrt
from pathlib import Path

from blc import encode, parse
from head_normal import expose
from intersection_check import check
from intersection_width import check_layer, discover, verify
from rank_types import rank
from width_projection import projection


class Width(unittest.TestCase):
    def test_examples(self):
        for b, p in json.loads(
            Path("results/width/induction.json").read_text()
        ).items():
            self.assertEqual(discover(b), p)
            self.assertTrue(verify(b, p))
            for mutation in (
                {"gain": 1},
                {"calls": []},
                {"padding": [0, 0]},
                {"arity": 0},
                {"edge": 9},
            ):
                self.assertFalse(verify(b, p | mutation))
            t = (parse(b), ())
            outer = 0
            gaps = []
            for _ in range(80):
                h, args = expose(t, 1000, outer)
                outer += h.binders
                self.assertEqual(h.variable, 1 + (len(b) == 50))
                if len(args) == 2 and outer > h.binders:
                    gaps.append(h.binders)
                t = args[-1]
            self.assertEqual(gaps, list(range(len(gaps))))
            self.assertGreaterEqual(len(gaps), 39)

    def test_layers(self):
        # L X z = X z z adds one operand, leaving the first one intact.
        self.assertTrue(check_layer((((1, 0), 0),), [[1, 1, 1]], 1))
        # L X z = X (K z) z grows arity and gap at the same rate.
        self.assertIsNone(check_layer((((1, (1,)), 0),), [[1, 1, 1]], 1))
        # Reject a loop whose selected argument is discarded.
        self.assertIsNone(check_layer(((1, (0,)),), [[1, 1, 1]], 1))
        d = parse("00011010")
        for extra in range(4):
            layer = ((1, 0),)
            for _ in range(extra + 1):
                layer = ((layer[0], 0),)
            f = (((0, ((1, 1), layer)),),)
            b = encode((d, f))
            self.assertTrue(verify(b, discover(b)))
            self.assertIsNone(discover(encode(((d,), parse(b)))))

    def test_projection(self):
        for n in range(1, 17):
            b, p = projection(n)
            self.assertEqual(check(b, p), "strong")
            self.assertEqual(rank(p), 2)
            w = max(len(d) for d, _ in p[0])
            self.assertLessEqual(n, w * w)
            self.assertLessEqual(w, 2 * (1 + isqrt(n - 1)) + 1)
