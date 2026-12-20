"""Regression tests for the argument-order and relay proofs."""

import unittest
from itertools import product

from blc import encode, parse
from normal_size import trees
from tromp_order import Y, route
from tromp_order import replay as witness
from tromp_relay import Limit, Machine, replay
from tromp_words import prove


class RelayTests(unittest.TestCase):
    def test_witness(self):
        z = witness()
        self.assertEqual(len(encode(z)), 52)
        self.assertEqual(trees(z).steps, 0)
        self.assertEqual(parse(encode(z)), z)
        self.assertIsNone(route(Y, prefix=8))
        self.assertIsNone(route(Y, inside=17))
        with self.assertRaises(ValueError):
            route((1,))

    def test_expansion(self):
        # The previous machine treats U X as an ordinary word. Check
        # that the relay's literal expansion is its compiled result.
        m = Machine()
        u = m.act(m.s)
        self.assertEqual(m.act(u), m.d2)
        self.assertFalse(m.calls)
        side = m.pending[:]
        m.pending.clear()
        m.prove([u, *side])
        self.assertGreater(prove(mode="left"), 0)

    def test_partial(self):
        # Every split position, on small independent normal operands.
        m = Machine()
        for args in product([m.x, m.b, m.c], repeat=4):
            for op in (m.t, m.d2):
                out = op
                for arg in args:
                    out = m.act(out, arg)
                side = list(m.pending) + list(m.calls)
                m.pending.clear()
                m.calls.clear()
                m.prove([out, *side])

    def test_no_assumption_leakage(self):
        m = Machine()
        self.assertEqual(m.prove([m.root], {m.root}, budget=0), 0)
        with self.assertRaises(Limit):
            m.prove([m.root], budget=0)
        m.edges[m.root] = (m.root,)
        with self.assertRaises(Limit):
            m.prove([m.root])
        with self.assertRaises(Limit):
            m.fringe(m.root)

    def test_short(self):
        m, rows = replay()
        self.assertEqual(len(rows), 14)
        # Recheck the winning pair without any discovery history.
        m = Machine()
        _, calls = m.fringe(m.short)
        selected = [
            (p, v)
            for p, v in calls
            if m.volume(p) in (28295, 52235) and v == m.fourth(p)
        ]
        self.assertEqual(len(selected), 2)
        assumptions = set().union(*(m.consequences(k) for k in selected))
        self.assertEqual(m.prove([m.short], assumptions), 141)
