"""Note 85–86 regression tests. Run the scripts for the separate call proofs."""

import unittest

from tromp_relay import Limit
from tromp_shield import Shield, check, replay
from tromp_wrapper import Compressed, Symbolic, census, row, theorem, wrapper


class ShieldTests(unittest.TestCase):
    def test_guard_and_necessary_arguments(self):
        for mode, rigid_q, rigid_u, k, fires in (
            ("wide", True, True, 0, True),
            ("wide", True, True, 3, True),
            ("wide", False, True, 1, False),
            ("wide", True, False, 1, False),
            ("narrow", True, True, 0, False),
            ("narrow", True, True, 1, True),
        ):
            m = Shield(mode)
            q = m.chain(m.x, m.c) if rigid_q else m.c
            u = m.x if rigid_u else m.c
            end = m.word(((u, k),))
            relay = m.relay((m.p, q))
            expected = m.chain(m.x, end)
            m.pending.clear()
            result = m.chain(m.x, relay, end)
            self.assertEqual(result == expected, fires)
            self.assertEqual(m.cuts, int(fires))
            if fires:
                self.assertEqual(m.pending[:2], [m.p, q])
            else:
                self.assertFalse(m.pending)

    def test_no_cycles(self):
        m = Shield()
        m.edges[m.x] = (m.b,)
        m.edges[m.b] = (m.x,)
        with self.assertRaises(Limit):
            check(m, m.x)
        with self.assertRaises(Limit):
            check(m, m.root, budget=0)

    def test_opaque(self):
        self.assertEqual(theorem(), [55, 210, 210, 211, 250])
        m = Symbolic()
        with self.assertRaises(AssertionError):
            m.act(m.q)

    def test_census(self):
        self.assertEqual(census(28295), (16, 17))
        self.assertEqual(census(52235), (16, 20))

    def test_iterated(self):
        m = Compressed()
        p = m.x
        for _ in range(10):
            f = wrapper(m, p)
            for pair in row(m, f):
                self.assertEqual(m.expand(pair), row(m, p))
            p = f
        self.assertEqual(m.hits, 40)
        self.assertGreater(check(m, pair)[1], 10)

    def test_direct(self):
        self.assertEqual(replay(), (187338, 8926))
