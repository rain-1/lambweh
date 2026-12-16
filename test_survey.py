"""Search from bits, replay, and wrong-mode and corrupted-proof checks."""

import unittest
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory

import affine
import closures
import dag
import demand
import gain
import indexed
import survey
import tactics
import tower_halt
from blc import encode, parse, run
from induction import apply

PILOT = "010001101000011000000111100111001111000110"
HALT = "0100010110100110001000000110011001100110110"
GAIN = "0100010110101000011000000111100101111011010"
I = (0,)
D = ((0, 0),)
OMEGA = (D, D)


class Search(unittest.TestCase):
    def test_fresh(self):
        for term, head, full in [
            (I, "halt", "halt"),
            ((I, OMEGA), "diverge", "diverge"),
            ((OMEGA,), "halt", "diverge"),
            (((I,), OMEGA), "halt", "halt"),
            ((((0, I), OMEGA),), "halt", "diverge"),
        ]:
            for mode, desired in (("head", head), ("full", full)):
                vs = survey.goals(encode(term), mode)
                ps = survey.batch(mode, dict.fromkeys(vs), 1, True)
                self.assertEqual(survey.combine(vs, ps), desired)
        self.assertEqual(
            survey.combine(["a", "b"], {"a": None, "b": {"rule": "lambda"}}), "unknown"
        )
        with self.assertRaises(ValueError):
            survey.check("head", encode(I), {"rule": "timeout"})

    def test_no_case_list(self):
        t = parse(PILOT)
        self.assertEqual(run(t).steps, 4)
        self.assertIsNone(demand.discover(t, 2))
        p = demand.discover(t)
        self.assertEqual((p["width"], p["require"]), (3, [0, 1, 2]))
        self.assertEqual(survey.check("full", PILOT, p), "diverge")
        with self.assertRaises(ValueError):
            survey.check("head", PILOT, p)
        for key, value in (
            ("width", 2),
            ("require", [0, 1]),
            ("advance", []),
            ("closure", [[]] * 3),
        ):
            with self.assertRaises(ValueError):
                survey.check("full", PILOT, dict(p, **{key: value}))
        bad = deepcopy(p)
        bad["base"][0][0] = 10
        with self.assertRaises(ValueError):
            survey.check("full", PILOT, bad)
        # New inputs with additional contractions or binders in the initial path.
        for _ in range(3):
            t = ((I, t),)
            self.assertTrue(demand.validate(t, demand.discover(t)))

    def test_indexed(self):
        for lemma, b in [
            ("unit", "0101000101101010000110000111001110001100010"),
            ("relay", "0100010110100010000110000101110001100111010"),
            ("double", "0100010110100010000110000111001011100011010"),
            ("sync", "0100010110001010000001010111010000110110110"),
        ]:
            t = parse(b)
            p = indexed.search(t)
            self.assertEqual(p["lemma"], lemma)
            self.assertEqual(survey.check("head", b, p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", b, dict(p, initial=p["initial"] + 1))
            self.assertIsNone(indexed.search((t,)))
            self.assertTrue(indexed.search((t,), True))
            # Adjoin an unrelated unevaluated tail.
            self.assertEqual(indexed.search((t, OMEGA))["lemma"], lemma)

    def test_gain(self):
        f = parse(GAIN)[1]
        p = gain.search(parse(GAIN))
        self.assertEqual((p["sides"], p["g0"], p["g1"]), ([0, 1], 1, 2))
        self.assertEqual(survey.check("head", GAIN, p), "diverge")
        with self.assertRaises(ValueError):
            survey.check("head", GAIN, dict(p, g1=3))
        # F F alone stops at a lambda, but the body cannot normalize.
        t = (f, f)
        self.assertEqual(run(t).status, "halt")
        self.assertIsNone(gain.search(t))
        q = gain.search(t, True)
        self.assertEqual(q["padding"], 1)
        self.assertEqual(survey.check("full", encode(t), q), "diverge")
        with self.assertRaises(ValueError):
            survey.check("head", encode(t), q)
        # New higher arities and arbitrary side lists, no lookup.
        for r in range(1, 5):
            x = r + 1
            u = apply(x, [r, *range(r)])
            for _ in range(r):
                u = x, u
            for _ in range(r + 1):
                u = (u,)
            g = ((0, u),)
            t = apply((g, g), [I] * r)
            self.assertEqual(gain.search(t)["g1"], r + 1)
            self.assertIsNone(gain.search(t[0]))
            self.assertEqual(run(t[0]).status, "halt")

    def test_cost(self):
        t = parse(HALT)
        steps = 460877163079792223224867324764577733953
        self.assertEqual(closures.count_steps(t), (steps, 372))
        p = dag.certificate(HALT)
        self.assertEqual((p["steps"], len(p["rows"])), (steps, 371))
        self.assertTrue(dag.validate(HALT, p))
        self.assertEqual(affine.evaluate(t)["steps"], steps)
        q = tactics.cost(t, 20000)
        self.assertEqual(survey.check("head", HALT, q), "halt")
        with self.assertRaises(ValueError):
            survey.check("full", HALT, q)
        with self.assertRaises(ValueError):
            survey.check("head", HALT, dict(q, steps=steps - 1))

    def test_tower_halt(self):
        g = parse(HALT)[0]
        for k in (1, 2, 3, 4, 5, 8, 16, 32, 64):
            v = 1
            for _ in range(k):
                v = 0, v
            f = ((v,),)
            t = (g, f)
            if k == 4:
                self.assertEqual(encode(t), HALT)
            p = tower_halt.search(t, True)
            self.assertEqual(p["cut"], 1)
            for mode in ("head", "full"):
                self.assertEqual(survey.check(mode, encode(t), p), "halt")
            with self.assertRaises(ValueError):
                survey.check("head", encode(t), dict(p, label="Z"))
        self.assertIsNone(tower_halt.search(OMEGA))
        self.assertFalse(tower_halt.guarded((tower_halt.Y, tower_halt.Y)))
        # General guarded body x x is allowed for head closure. Full
        # acceptance also asks that replacing X preserve normality.
        op = (((1, 1),),)
        self.assertIsNotNone(tower_halt.search((op, I)))
        self.assertIsNone(tower_halt.search((op, I), True))

    def test_shards(self):
        data = {
            encode(I): {"rule": "lambda"},
            encode(OMEGA): None,
            GAIN: gain.search(parse(GAIN)),
        }
        with TemporaryDirectory() as d:
            files = [Path(d) / str(i) for i in range(4)]
            for i, path in enumerate(files):
                survey.save(path, survey.partition(data, f"{i}/4"))
            self.assertEqual(survey.join(files[::-1]), data)
            with self.assertRaises(ValueError):
                survey.join(files * 2)
        with self.assertRaises(ValueError):
            survey.stats({"x": [GAIN]}, {})
        with self.assertRaises(ValueError):
            survey.partition(data, "4/4")

    def test_guard(self):
        two = (((1, (1, 0)),),)
        self.assertTrue(tactics.guarded_powers((two, two)))
        # Finite expansion budget gives no certificate.
        self.assertIsNone(tactics.cost(OMEGA, 10))
        with self.assertRaises(ValueError):
            survey.check("head", encode((OMEGA,)), {"rule": "nf_flow"})


if __name__ == "__main__":
    unittest.main()
