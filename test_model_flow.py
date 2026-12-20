"""Small separation, allocation and replay checks for notes 89–90."""

import unittest
from itertools import combinations_with_replacement
from unittest.mock import patch

import blc
import flow
import model_flow as mf
import probe_order
import survey
from algebra import free

I = (0,)
D = ((0, 0),)
C = (((0, (1,)), 0),)


def family(n):
    h = D
    for _ in range(n):
        h = ((h, (I, 0)),)
    return ((((0, I), (0, C)),), h)


class ModelFlow(unittest.TestCase):
    def test_separation(self):
        for n in range(7):
            t = family(n)
            self.assertEqual(len(blc.encode(t)), 41 + 12 * n)
            self.assertEqual(blc.run(t).status, "loop")
            for mode in (0, 1):
                for k in range(n + 1):
                    info = {}
                    self.assertIsNone(flow.analyze(t, k, 60000, mode, diagnostic=info))
                    self.assertEqual(info["status"], "possible")
                proof = mf.analyze(t, mode=mode)
                self.assertEqual(proof["states"], 28 + 12 * n)
                self.assertTrue(mf.validate(t, proof))

    def test_minimum(self):
        t = family(0)
        # All monotone chains with two or three labels, including those
        # that could never give a zero. Do not use the old table pruning.
        for n in (2, 3):
            rows = combinations_with_replacement(range(n), n) if n == 3 else [None]
            for row in rows:
                T = ((0,) * n,) + ((row,) if row else ()) + ((n - 1,) * n,)
                with patch.object(mf, "MODELS", (T,)):
                    info = {}
                    self.assertIsNone(mf.analyze(t, (0,), diagnostic=info))
                    self.assertEqual(info["status"], "possible")
        self.assertEqual(
            [probe_order.value(u, mf.SUCCESSOR, True) for u in (I, C, (C,))], [1, 2, 3]
        )
        self.assertTrue(mf.analyze(t))

    def test_ledger_minimum(self):
        t = D, C
        info = {}
        self.assertIsNone(flow.analyze(t, 0, diagnostic=info))
        self.assertEqual(info["status"], "possible")
        self.assertTrue(mf.analyze(t))

    def test_no_false_positive(self):
        for n in range(4, 17):
            for t in blc.generate("bits", n):
                self.assertEqual(blc.run(t).status, "halt")
                self.assertIsNone(mf.analyze(t, mf.ALL))
                self.assertIsNone(mf.analyze(t, full=True))

    def test_limits(self):
        info = {}
        self.assertIsNone(mf.analyze(family(1), budget=1, diagnostic=info))
        self.assertEqual(info["status"], "budget")
        with (
            self.assertRaises(OverflowError),
            probe_order.interpreter(mf.SUCCESSOR, limit=1) as visit,
        ):
            visit(family(0), ())
        with self.assertRaises(ValueError):
            mf.analyze(0)
        with self.assertRaises(ValueError):
            mf.analyze(1, full=True)
        for ids in ((-1,), (), (True,), (2, 2)):
            with self.assertRaises(ValueError):
                mf.analyze(I, ids)

    def test_two_coordinates(self):
        # The smallest labelled portfolios for this fixed history and allocation.
        b = "0100010110101000000111001011010000101100010110"
        t = blc.parse(b)
        for i in mf.ALL:
            info = {}
            self.assertIsNone(
                mf.analyze(t, (i,), 0, 60000, 1, full=True, diagnostic=info)
            )
            self.assertEqual(info["status"], "possible")
        for i in (0, 1, 2, 4, 5):
            p = mf.analyze(t, (i, 6), 0, 60000, 1, full=True)
            self.assertEqual(survey.check("full", b, p), "diverge")

    def test_archive(self):
        import lookup
        import model_frontier

        proofs = model_frontier.publish(False)
        with lookup.Index(church=None) as db:
            for r in proofs:
                self.assertEqual(db.lookup(r["input"])[r["mode"]], "diverge")
                self.assertEqual(
                    survey.check(r["mode"], r["goal"], r["proof"]), "diverge"
                )

    def test_replay(self):
        t = family(0)
        b = blc.encode(t)
        p = mf.search(t)
        for mode in ("full", "head"):
            self.assertEqual(survey.check(mode, b, p), "diverge")
            for mutation in (
                {"models": [-1]},
                {"states": 0},
                {"mode": 5},
                {"k": 100},
                {"work": 1},
            ):
                with self.assertRaises(ValueError):
                    survey.check(mode, b, {**p, **mutation})
        self.assertIsNone(mf.analyze((t,)))
        for u in [(t,), (0, t)]:
            if not free(u):
                self.assertEqual(blc.run(u).status, "halt")
            for mode in (0, 1):
                proof = mf.analyze(u, mf.ALL, k=1, mode=mode, full=True)
                self.assertEqual(survey.check("full", blc.encode(u), proof), "diverge")
                self.assertFalse(mf.validate(u, dict(proof, quotes=0)))
        self.assertIsNone(mf.analyze(((I,), t), full=True))
        self.assertIsNone(mf.analyze((0, I), full=True))
        with self.assertRaises(ValueError):
            survey.check("head", b, mf.analyze(t, full=True))


if __name__ == "__main__":
    unittest.main()
