"""Domain replay and rejection of unsound shortcuts."""

import unittest

from tromp_domain import Unary, replay


class DomainTests(unittest.TestCase):
    def test_domain(self):
        self.assertEqual(replay(), 561)

    def test_opaque_escape(self):
        m = Unary()
        with self.assertRaises(ValueError):
            m.act(m.act(m.q, m.x))
        with self.assertRaises(ValueError):
            m.act(m.q, m.box(m.result))

    def test_unknown_argument(self):
        m = Unary()
        with self.assertRaisesRegex(ValueError, "unproved"):
            m.inert(m.chain(m.x, m.q), {(m.q, m.x)})
        with self.assertRaisesRegex(ValueError, "rigid"):
            m.inert(m.w, set())

    def test_no_cycle(self):
        m = Unary()
        key = (m.q, m.x)
        m.memo[m.x] = frozenset({key})
        with self.assertRaisesRegex(ValueError, "circular"):
            m.discharge({key}, set())

    def test_probe_independence(self):
        m = Unary()
        with self.assertRaises(AssertionError):
            m.discharge({(m.q, m.x)}, {m.box(m.q)})

    def test_nested(self):
        from tromp_domain import nested

        m = Unary()
        for index, volume, maximum, cuts in [
            (2, 19421, 82177314709, [19690]),
            (3, 2118, 9881227989, [1, 2387]),
        ]:
            v, args, side = nested(m, index)
            self.assertEqual(m.volume(v), volume)
            self.assertEqual(len(set(args)), 24)
            self.assertEqual(max(map(m.volume, args)), maximum)
            self.assertEqual(sorted(map(m.volume, side)), cuts)
            self.assertFalse(m.pending or m.calls)
