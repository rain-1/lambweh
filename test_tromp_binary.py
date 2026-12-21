"""Replay the opaque argument and binary application tests."""

import unittest

from blc import encode, parse
from normal_size import trees
from tromp_binary import INPUT, Binary, inside, replay, witness
from tromp_twelve import replay as specialized


class BinaryTests(unittest.TestCase):
    def test_witness(self):
        bits = witness()
        self.assertEqual(len(bits), 38)
        self.assertEqual(encode(parse(bits)), bits)
        self.assertEqual(trees(parse(bits)).steps, 0)

    def test_opaque(self):
        m = Binary()
        with self.assertRaises(ValueError):
            m.act(m.result)
        with self.assertRaises(ValueError):
            m.act(m.act(m.q, m.box(m.result)), m.x)
        with self.assertRaises(ValueError):
            m.clean(m.relay((INPUT, m.box(m.result))))

    def test_cycle(self):
        m = Binary()
        key = (m.x, m.x)
        m.memo[m.x] = frozenset({key})
        with self.assertRaises(ValueError):
            m.minimize({key})

    def test_subterms(self):
        self.assertEqual(inside(), ((16674, 1145), (23543, 1149)))

    def test_lists(self):
        self.assertEqual(replay(), (12, 36))

    def test_beta(self):
        self.assertEqual(specialized(), (1314, 234))

    def test_six_formulas(self):
        from tromp_common import Absorption, six
        from tromp_nine import NINE

        m = Absorption()
        f, box, lift, x, b = m.chain, m.box, m.L, m.x, m.b
        h = f(x, m.relay((NINE, x, m.beta)))
        r = f(h, box(x), b)
        d = f(h, box(f(x, box(r))), b)
        s = f(h, box(d), b)
        v = f(h, box(f(x, box(s))), b)
        formulas = [
            x,
            f(box(x), b),
            r,
            f(box(d), b),
            f(box(f(h, lift(h), lift(f(h, lift(h), lift(x))))), b),
            f(box(f(h, box(v), b)), b),
        ]
        self.assertEqual(set(formulas), six(m, x))
        self.assertEqual(list(map(m.volume, formulas)), [1, 3, 5, 13, 19, 27])
