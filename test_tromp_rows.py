"""Regression and failure tests for the two-row replay."""

import unittest

from tromp_binary import Binary
from tromp_observe import HOLE, IMAGE, Observer
from tromp_observe import replay as observe
from tromp_rows import family, replay


class RowTests(unittest.TestCase):
    def test_families(self):
        self.assertEqual(
            replay(),
            [
                {0: 564},
                {0: 1, 154: 22, 231: 541},
                {0: 1, 77: 563},
            ],
        )

    def test_cycle(self):
        m = Binary()
        key = (m.x, m.x)
        m.memo[m.x] = frozenset({key})
        with self.assertRaisesRegex(ValueError, "circular"):
            family(m, {key})

    def test_change_of_operator(self):
        m = Binary()
        m.memo[m.x] = frozenset({(m.b, m.x)})
        with self.assertRaisesRegex(ValueError, "different"):
            family(m, {(m.x, m.x)})

    def test_observation(self):
        self.assertEqual(observe(), ((5, 8, 1), (6, 15482)))

    def test_unsafe_probe(self):
        m = Observer()
        with self.assertRaises(ValueError):
            m.feed((HOLE,), m.b)
        with self.assertRaises(ValueError):
            m.feed((IMAGE,), m.box(m.hole))
        with self.assertRaises(ValueError):
            m.verify(m.chain(m.hole, m.b))
