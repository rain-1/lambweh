"""Replay the three-key, eight-core and common-input reductions."""

import unittest

import tromp_absorb
import tromp_common
import tromp_eight
import tromp_nine


class NineTests(unittest.TestCase):
    def test_three(self):
        m, keys = tromp_nine.replay()
        self.assertEqual(len(keys), 3)
        self.assertEqual([m.volume(k[2]) for k in keys], [132] * 3)
        with self.assertRaises(TypeError):
            m.expand(keys[0])

    def test_eight(self):
        m, keys = tromp_eight.replay()
        self.assertEqual(len(m.completed), 8)
        self.assertEqual([len(m.completed[p][1]) for p, _, _ in keys], [5, 0, 0])
        m.completed.clear()
        m.active.add(keys[0][0])
        with self.assertRaises(ValueError):
            m.reduce_key(keys[0])

    def test_opaque(self):
        m = tromp_absorb.Absorption()
        for z in [m.probe, m.param]:
            with self.assertRaises(AssertionError):
                m.act(z)
        with self.assertRaises(AssertionError):
            m.check_parameter(m.box(m.relay((tromp_nine.NINE, m.probe))))

    def test_absorption(self):
        counts, words = tromp_absorb.replay(boundary=True)
        self.assertEqual(counts, {3: 384, 9: 188})
        self.assertEqual(words, 22145)

    def test_separation(self):
        self.assertEqual(tromp_common.patterns(), [1, 3, 5, 13, 19, 27])
        self.assertEqual(tromp_common.fixed(), 17456)
        self.assertEqual(tromp_common.replay(), {12147: [55, 55]})
