"""Regression checks for the 43-bit frontier and the infinite families behind it."""

import csv
import unittest
from collections import Counter
from pathlib import Path

import block_halt
import credit
import doubling
import finite_actions
import iteration
import normal_size
import orbit
import shared
import survey
import tactics
from blc import encode, parse, run
from indexed import fill
from refine import beta

ROOT = Path(__file__).parent / "results"
I = (0,)
SELF = ((0, 0),)
OMEGA = SELF, SELF


def rows(mode):
    with (ROOT / (mode + "43-progress.csv")).open() as file:
        return list(csv.DictReader(file))


def church(n):
    x = 0
    for _ in range(n):
        x = 1, x
    return ((x,),)


def push(d, n):
    v = 0
    for _ in range(n):
        v = v, d
    return (v,)


def reduce_once(t):
    """Leftmost beta step independent of the proof search, for small identities."""
    if type(t) == int:
        return
    if len(t) == 2 and type(t[0]) == tuple and len(t[0]) == 1:
        return beta(t[0][0], t[1])
    for j, x in enumerate(t):
        v = reduce_once(x)
        if v is not None:
            return t[:j] + (v,) + t[j + 1 :]


def normal(t):
    for _ in range(3000):
        v = reduce_once(t)
        if v is None:
            return t
        t = v
    raise ValueError("small identity did not normalize")


class Frontier(unittest.TestCase):
    def test_finite_actions(self):
        for k in range(1, 9):
            h = (1, 0)
            for _ in range(k):
                h = (0, h)
            f = ((0, ((h,),)),)
            t = (((f, f), f), f)
            q = finite_actions.search(t)
            self.assertEqual(q["k"], k)
            self.assertEqual(survey.check("full", encode(t), q), "halt")
            self.assertIsNone(finite_actions.search((t, OMEGA)))
            g = ((0, ((1, (0, church(k))),)),)
            p = finite_actions.search((g, g))
            self.assertEqual(p["lemma"], "numerals")
            self.assertEqual(survey.check("head", encode((g, g)), p), "halt")
            if k == 1:
                self.assertEqual(normal_size.stack(t), normal_size.closures(t))
                self.assertEqual(normal((g, g)), church(1))
        b = "0100010101101010100001100000011001100111010"
        self.assertEqual(normal_size.stack(parse(b)), (262155, 131083))
        with self.assertRaises(normal_size.Limit):
            normal_size.stack(OMEGA)
        with self.assertRaises(normal_size.Limit):
            normal_size.stack(parse(b), 16)

    def test_stack_readback(self):
        from blc import generate

        for n in range(4, 17):
            for t in generate("bits", n):
                self.assertEqual(normal_size.stack(t), normal_size.trees(t))
        # Check the stack-only fallback and reject altered costs.
        b = encode(((I, I), I))
        p = tactics.deep_stack(parse(b))
        self.assertEqual(survey.check("full", b, p), "halt")
        with self.assertRaises(ValueError):
            survey.check("full", b, dict(p, steps=p["steps"] + 1))

    def test_orbit(self):
        for k in (1, 2, 3, 4, 5, 6):
            probe = I
            for _ in range(k):
                probe = (probe,)
            b = ((1, ((0, probe), 0)),)
            f = ((0, b),)
            term = (f, f)
            p = orbit.search(term)
            if k in (4, 6):
                self.assertIsNone(p)
                continue
            self.assertEqual(survey.check("head", encode(term), p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", encode(term), dict(p, orbit=[0]))
            self.assertIsNone(orbit.search((term,)))
            self.assertEqual(
                survey.check("full", encode((term,)), orbit.search((term,), True)),
                "diverge",
            )
            # Independent beta checks of the finite cancellation at level two.
            b0 = beta(f[0], f)[1]
            b1 = beta(f[0], b0)[1]
            self.assertEqual(normal(((b1, probe), -1)), -1)
        # An arbitrary tail is allowed on the diverging prefix.
        self.assertIsNotNone(
            orbit.search(((SELF, parse(rows("full")[0]["goal"])[1]), OMEGA))
        )

    def test_frontier(self):
        for mode, counts in [
            ("head", Counter(halt=2, diverge=33)),
            ("full", Counter(halt=13, diverge=43, unknown=24)),
        ]:
            before = survey.load(ROOT / (mode + "43-initial.json.gz"))
            after = survey.load(ROOT / (mode + "43.json.gz"))
            self.assertEqual(before.keys(), after.keys())
            self.assertEqual(
                {b for b, p in before.items() if not p}, {r["goal"] for r in rows(mode)}
            )
            self.assertTrue(all(after[b] == p for b, p in before.items() if p))
            outcomes = Counter()
            for row in rows(mode):
                b = row["goal"]
                self.assertEqual(survey.goals(row["input"], mode), [b])
                p = after[b]
                self.assertEqual(survey.check(mode, b, p), row["outcome"])
                outcomes[row["outcome"]] += 1
                if not p:
                    continue
                self.assertEqual(row["rule"], p["rule"])
                key = next(k for k, v in p.items() if type(v) == int)
                with self.assertRaises(ValueError):
                    survey.check(mode, b, dict(p, **{key: p[key] + 1}))
                if mode == "head":
                    t = parse(b)
                    self.assertEqual(next(q for q in tactics.frontier(mode, t) if q), p)
            self.assertEqual(outcomes, counts)

    def test_credit(self):
        # Every bracketing built from F using at least three leaves.
        f = parse(rows("head")[2]["input"])[1]
        self.assertEqual(run((f, f)).status, "halt")
        self.assertIsNone(credit.search((f, f)))
        levels = [[], [f]]
        for n in range(2, 7):
            levels.append(
                [(x, y) for j in range(1, n) for x in levels[j] for y in levels[n - j]]
            )
            if n >= 3:
                for v in levels[n]:
                    self.assertIsNotNone(credit.search(v))

    def test_demand_only(self):
        for policy in shared.POLICIES:
            for term, full, expected in [
                (OMEGA, False, True),
                ((OMEGA,), False, False),
                ((OMEGA,), True, True),
                (((I,), OMEGA), True, False),
                (((0, OMEGA),), True, True),
            ]:
                p = shared.search(term, full, policy)
                self.assertEqual(bool(p["cycle"]), expected)
                with self.assertRaises(ValueError):
                    survey.check("head" if full else "full", encode(term), p)
        self.assertIsNone(shared.run(OMEGA, limit=2))

    def test_parity(self):
        d = church(2)
        post = parse(rows("head")[12]["input"])[1]
        self.assertEqual(normal((post, d)), push(d, 4))
        self.assertIsNone(block_halt.search(((post, post), I)))
        for k in range(1, 10):
            d = church(k)
            pre = ((0, (((0, d), 1),)),)
            self.assertEqual(normal((pre, d)), push(d, 2 * k))
            p = block_halt.search((pre, pre))
            self.assertEqual(bool(p), k % 2 == 0)
            if p:
                self.assertEqual(survey.check("full", encode((pre, pre)), p), "halt")
        pre = parse(rows("head")[22]["input"])[1]
        expected = 0
        for _ in range(3):
            expected = ((expected, church(2)), church(3))
        self.assertEqual(normal((pre, church(3))), (expected,))

    def test_doubling(self):
        self.assertGreater(doubling.swap_entry(), 0)
        for n in [28, 31]:
            f = parse(rows("head")[n]["input"])[1]
            delayed = (((I, f), 0),)
            p = doubling.search(((delayed, delayed), OMEGA))
            self.assertEqual(p["lemma"], "square" if n == 31 else "swap")
            self.assertGreater(p["outer"], 1)
        w = f
        b = beta(f[0], -1)[1][1]
        for _ in range(2):
            v = (f, fill(b, w))
            self.assertEqual(normal((v, -2)), normal((w, (w, -2))))
            w = v

    def test_map(self):
        self.assertFalse(iteration.safe(((0,), I)))
        self.assertFalse(iteration.safe((0, 0)))
        self.assertTrue(iteration.safe((1, 0)))
        b = next(r["goal"] for r in rows("full") if r["rule"] == "iteration")
        with self.assertRaises(ValueError):
            survey.check("head", b, iteration.search(parse(b)))


if __name__ == "__main__":
    unittest.main()
