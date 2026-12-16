"""Regression and independent finite-prefix checks for notes 35–37."""

import unittest
from pathlib import Path

import check_ctl
import ctl
import normal_size
import packing
import pair_stack
import survey
from blc import encode, generate, parse
from demand import contract
from induction import apply, split

I = (0,)
D = ((0, 0),)
OMEGA = D, D
CASES = (Path(__file__).parent / "results/joint43-open.txt").read_text().split()


class ClosureTests(unittest.TestCase):
    def test_modes_and_budget(self):
        for forward in (False, True):
            for full in (False, True):
                p = ctl.search(OMEGA, full, forward=forward)
                self.assertTrue(check_ctl.validate(OMEGA, full, p))
                self.assertFalse(check_ctl.validate(OMEGA, not full, p))
                self.assertIsNone(ctl.search(((I,), OMEGA), full, forward=forward))
                self.assertIsNone(ctl.search(OMEGA, full, limit=1, forward=forward))
            self.assertIsNone(ctl.search((OMEGA,), False, forward=forward))
            for t in [(OMEGA,), (0, OMEGA), ((0, OMEGA), I), ((0, I), OMEGA)]:
                p = ctl.search(t, True, stack=2, forward=forward)
                self.assertEqual(survey.check("full", encode(t), p), "diverge")

    def test_corruption(self):
        t = parse(CASES[1])
        p = ctl.discover(t, True)
        self.assertEqual(len(p["states"]), 4156)
        self.assertEqual(survey.check("full", CASES[1], p), "diverge")
        for change in (
            {"states": p["states"][1:]},
            {"states": p["states"][:-1]},
            {"envs": p["envs"][:-1]},
            {"full": False},
            {"forward": False},
            {"depth": 1},
            {"stack": 0},
            {"term": "0010"},
        ):
            self.assertFalse(check_ctl.validate(t, True, dict(p, **change)))
        for full in (True, False):
            proof = ctl.search(OMEGA, full)
            states = proof["states"]
            for i in range(len(states)):
                self.assertFalse(
                    check_ctl.validate(
                        OMEGA, full, dict(proof, states=states[:i] + states[i + 1 :])
                    )
                )

    def test_small_normalizing(self):
        for n in range(4, 17):
            for t in generate("bits", n):
                normal_size.stack(t)
                for full in (True, False):
                    for forward in (True, False):
                        self.assertIsNone(ctl.search(t, full, depth=1, forward=forward))


class StackTests(unittest.TestCase):
    def test_discovery(self):
        for i, rule, cut in [(0, pair_stack, 91), (2, packing, 1)]:
            b = CASES[i]
            p = rule.search(parse(b))
            self.assertEqual(p["cut"], cut)
            self.assertEqual(survey.check("full", b, p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", b, p)
            with self.assertRaises(ValueError):
                survey.check("full", b, dict(p, n=p["n"] + 1))
            self.assertIsNone(rule.search(parse(CASES[2 - i])))

    def test_packing_rounds(self):
        # Give each tail slot a distinct symbol and check the stated pack count.
        f = parse(CASES[2])[1]
        h, outer, pack = packing.laws(f)
        self.assertEqual((outer, pack), (1, 13))
        v = f
        for n in range(5):
            self.assertEqual(packing.search((f, v))["n"], n)
            tail = list(range(-2, -50, -1))
            u = apply(v, [-1] + tail)
            for _ in range(pack * (2**n - 1)):
                u = contract(u)
            a, args = split(u)
            self.assertEqual((a, args[0]), (f, -1))
            if n:
                first, more = split(args[1])
                self.assertEqual((first, more[0]), (-2, -3))
            v = ((v, h), v)

    def test_pair_rounds(self):
        f = parse(CASES[0])[1]
        h, _, _ = pair_stack.laws(f)
        v = f
        for n in range(1, 6):
            v = ((h, v), h)
            for m in (n, n + 2):
                u = apply(f, [v] + [h, I] * m + [0, OMEGA])
                self.assertEqual(pair_stack.match(f, split(u)[1])["n"], n)
                for step in range(1000):
                    a, xs = split(u)
                    if step and a == f and xs[0] == ((h, v), h):
                        self.assertEqual(xs[1 : 2 * (m + n) + 1 : 2], [h] * (m + n))
                        self.assertEqual(xs[2 * (m + n) + 1], 0)
                        break
                    u = xs[0] if type(a) is int else contract(u)
                else:
                    self.fail("no return")
            self.assertIsNone(pair_stack.match(f, [v] + [h, I] * (n - 1) + [0]))
            self.assertIsNone(pair_stack.match(f, [v] + [h, I] * n + [I]))


if __name__ == "__main__":
    unittest.main()
