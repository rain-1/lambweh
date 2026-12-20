"""Sharp length check, counterexamples and solver regressions for notes 81–82."""

import importlib.util
import unittest

import blc
import chain_barrier
import probe_order
import tiny_chains as tiny
from three_probes import DATA, frontier


class Minimum(unittest.TestCase):
    def test_census(self):
        rows = tiny.check()
        self.assertEqual(rows[-1], [25, 14334, 14315, 14, 5])
        self.assertEqual(sum(r[3] for r in rows), 35)
        for n, count, *_ in rows:
            self.assertEqual(blc.count("bits", n), count)
        for t in tiny.FIVE:
            self.assertEqual(blc.parse(tiny.bits(t)), t)
        self.assertEqual(frontier()[0], tiny.bits((tiny.D, tiny.C)))
        self.assertEqual(len(DATA.read_text().splitlines()), 4002)

    def test_growing_round(self):
        x = tiny.B
        for n in range(7):
            u = tiny.B, x
            x = x, (x,)
            # X_n takes 2*(2^n-1) steps to expose B.
            for _ in range(2 ** (n + 1) - 1):
                u = tiny.step(u)
            self.assertEqual(u, (tiny.B, x))

    def test_open(self):
        with self.assertRaises(ValueError):
            list(chain_barrier.constraints(0))


@unittest.skipUnless(importlib.util.find_spec("z3"), "optional z3-solver missing")
class Barrier(unittest.TestCase):
    def test_five(self):
        for t in tiny.FIVE:
            self.assertFalse(chain_barrier.excludes(t, induction=False))
            self.assertTrue(chain_barrier.excludes(t))
            self.assertTrue(chain_barrier.excludes(t, deepen=True))
        for t in ((tiny.A, tiny.E), (tiny.B, tiny.D), (tiny.C, tiny.D)):
            self.assertFalse(chain_barrier.excludes(tiny.step(t), deepen=True))

    def test_covered(self):
        for n in range(18, 26):
            for t in tiny.trees(n):
                if blc.run(t, 32, 500).status == "halt" or t in tiny.FIVE:
                    continue
                self.assertFalse(chain_barrier.excludes(t, deepen=True))

    def test_head_cycle_and_inner_reduction(self):
        t = blc.parse("010001100100110001000011010")
        u = tiny.step(t)
        self.assertEqual(tiny.step(tiny.step(u)), u)
        for term in (t, u, tiny.step(u)):
            self.assertTrue(chain_barrier.excludes(term, deepen=True))
        self.assertTrue(chain_barrier.excludes(t, induction=False))
        # Contract the argument instead of taking a head step.
        inner = u[0], tiny.step(u[1])
        self.assertEqual(inner, (tiny.D, tiny.D))
        self.assertEqual(tiny.value(inner, tiny.PAIR), 0)

    def test_first_winners(self):
        for k, b in (
            (3, "0100010110000100101001101000011010"),
            (4, "01000100011000100001100111011000011010"),
        ):
            t = blc.parse(b)
            self.assertIsNone(probe_order.synthesize(t, k - 1))
            self.assertFalse(chain_barrier.excludes(t, deepen=True))
            self.assertTrue(probe_order.validate(t, probe_order.synthesize(t, k)))
