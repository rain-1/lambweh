"""Cross-check notes 104–105 against the ordinary de Bruijn machine."""

import itertools
import unittest

import blc
import fixed_iterate
import head_normal
import normal_size
import rigid_factor
import return_fan as rf
import survey
from demand import contract


class Runtime(unittest.TestCase):
    def test_church_comparison(self):
        bits = "01000100011101010000110011001100000011100111010"
        d, f = blc.parse(bits)
        self.assertEqual(len(bits), 47)
        self.assertEqual(normal_size.copy_bound((d, f)), (9, 3))
        self.assertLess(9 * 3**8, 2**16)
        self.assertEqual(contract(contract((d, f))), (f, f))
        p = fixed_iterate.search((d, f))
        self.assertEqual(survey.check("full", bits, p), "halt")
        self.assertEqual(
            (p["r"], p["m"], p["copies"], p["applied"], p["identities"]),
            (3, 2, 2, 2, 0),
        )
        self.assertIsNone(fixed_iterate.size(p))
        two = blc.parse("0000011100111010")
        self.assertEqual(f, ((0, (0, (0, two))),))
        self.assertEqual(3 * 2 ** (3 * 2**3), 50331648)
        for r in (1, 2):
            term = (d, (f[0][1] if r == 2 else (0, two),))
            n, b = fixed_iterate.size(fixed_iterate.search(term))
            self.assertEqual(b, 5 * 2**n + 6)
            if r == 1:
                self.assertEqual(normal_size.stack(term), (26, 10))


class Factor(unittest.TestCase):
    def test_substitution_counts(self):
        # L b = (λw.w ... w) b has one internal contraction. Check the
        # formula of note 104 starting just after the source's 24-step prefix.
        _, f = blc.parse(rf.BITS)

        def count(t, depth=0):
            if type(t) == int:
                return int(t == depth)
            return sum(count(u, depth + (len(t) == 1)) for u in t)

        body = 0
        for m in range(1, 10):
            factor = (((body,), 0),)
            residual = ((f, ((factor, (1, 0)),)),)
            size, nf = normal_size.trees(residual, witness_bits=100000)
            self.assertEqual(size.steps, (m + 2) * 3)
            self.assertEqual(count(nf[0]), m * (m + 2))
            body = body, 0

    def test_equivalence(self):
        t = blc.parse(rf.BITS)
        data = rigid_factor.search(t)
        self.assertEqual((data["cut"], data["calls"], data["bare"]), (24, 3, 0))
        self.assertEqual(data["head"], [0, 2537, 1, 1, 259])
        l = blc.parse(data["factor"])
        f = t[1]
        for _ in range(24):
            t = contract(t)
        self.assertEqual(t, ((f, ((l, (1, 0)),)),))
        rows = rf.profile()
        self.assertEqual(len(rows), 261)
        self.assertEqual(len({row[3:6] for row in rows}), 257)
        self.assertEqual([r[0] for r in rows if not r[-1]], [1, 261])

    def test_guards(self):
        q = rigid_factor.ATOM
        with self.assertRaises(ValueError):
            rigid_factor.skeleton((q, (0,)))
        with self.assertRaises(ValueError):
            rigid_factor.skeleton((q, q))
        self.assertEqual(rigid_factor.skeleton(((q, (0, q)),))["calls"], 1)
        self.assertIsNone(rigid_factor.signature(((1,),)))
        self.assertIsNone(rigid_factor.search(blc.parse("010001101000011010")))


class Fan(unittest.TestCase):
    def test_every_path(self):
        idx, u, paths = rf.infer(rf.source())
        self.assertEqual(idx, 3)
        half = [
            s + (3,) for k in range(5) for s in itertools.combinations((7, 6, 5, 4), k)
        ]
        self.assertEqual(set(paths), {(p + q, 2) for p in half for q in half})
        # The next head sees two extra operands. No abbreviation is used here.
        t = blc.parse(rf.BITS)
        sig, xs = head_normal.expose((t, ()), 3000)
        self.assertEqual(tuple(sig), (24, 2564, 1, 1, 261))
        for path, _ in paths:
            arg = xs[idx]
            depth = 1
            for j in path:
                h, children = head_normal.expose(arg, 1000, depth)
                depth += h.binders
                arg = children[j]
            h, _ = head_normal.expose(arg, 3000, depth)
            self.assertEqual((h.binders, h.arguments, h.head_steps), (0, 261, 2536))

    def test_learn(self):
        sample = rf.execute(22)
        self.assertEqual(sample, rf.execute(22, sample["plan"]))
        n = sample["stats"]["rounds"]
        self.assertGreater(n, 200)
        # Compare with a run without any macro steps.
        t = rf.source()
        i, p, _ = rf.infer(t)
        cost = 1
        for j in range(n):
            t, k = rf.advance(t, p, i, set(), first=(j == 0))
            cost += k
        self.assertEqual(cost, sample["stats"]["wide_beta"])
        with self.assertRaises(ValueError):
            rf.execute(1, [[0]])
        with self.assertRaises(ValueError):
            rf.execute(1, [[]])

    def test_safety(self):
        with self.assertRaises(ValueError):
            rf.source("010001101000011010")
        with self.assertRaises(ValueError):
            rf.head(rf.App(rf.H, rf.F), set(), False)
        p = rf.App(rf.F, rf.X)
        v = rf.App(p, p)
        r = rf.Rule(v, rf.App(p, rf.X), {v}, 1, 1)
        different = rf.App(rf.F, rf.X)
        self.assertIsNone(r.apply(rf.App(p, different), set()))
        self.assertIs(r.apply(rf.App(different, different), set()).f, different)


if __name__ == "__main__":
    unittest.main()
