"""Regression and independent checks for notes 91–93."""

import unittest
from itertools import product

import blc
import learn_exact
import learn_flow as lf
import learn_publish
import lookup
import pump_flow
import survey

BITS = "0100011001100110100001100000011110011100111010"
THREE = ([[2, 0, 2], [0, 0, 0], [2, 0, 2]], [1, 1, 1])


def family(h, n):
    x = z = 0
    for _ in range(h):
        x = 0, x
    for _ in range(n):
        z = 1, z
    return (x,), ((0, (((2, z),),)),)


class Learned(unittest.TestCase):
    def test_synthesis(self):
        t = blc.parse(BITS)
        trace = []
        p = lf.refine(t, False, 1, 1, 16000, history=trace)
        self.assertEqual((p["app"], p["lam"]), THREE)
        self.assertEqual([x[0] for x in trace], [1, 3])
        self.assertEqual(survey.check("head", BITS, p), "diverge")
        for change in (
            {"lam": [0, 0, 0]},
            {"app": [[False]]},
            {"app": [[3] * 3] * 3},
            {"states": 2},
            {"mode": True},
            {"k": -1},
        ):
            with self.assertRaises(ValueError):
                survey.check("head", BITS, dict(p, **change))
        pumped = pump_flow.generalize(t, p)
        self.assertEqual(pumped["states"], 1592)
        self.assertEqual(
            survey.check("head", blc.encode(family(7, 11)), pumped), "diverge"
        )
        self.assertFalse(pump_flow.validate(t, dict(pumped, app=[])))
        learn_publish.lower_bound(("head", BITS), 3)

    def test_projection(self):
        t = blc.parse(BITS)
        table = ([[0]], [0])
        _, st, d = lf.run(t, False, table, 1, 1, 16000, True)
        self.assertEqual(st, "possible")
        for _ in range(2):
            a, l = table
            b, h = d.split(table)
            n = len(l)

            def projects(old, n=n, a=a, b=b, l=l, h=h):
                q = [*range(n), old]
                return all(q[h[x]] == l[q[x]] for x in range(n + 1)) and all(
                    q[b[x][y]] == a[q[x]][q[y]]
                    for x, y in product(range(n + 1), repeat=2)
                )

            self.assertTrue(any(map(projects, range(n))))
            table = b, h
        self.assertFalse(d.preserves(table))
        self.assertEqual(table, THREE)

    def test_mask(self):
        t = family(3, 2)
        for n in (1, 2, 3):
            s = learn_exact.space(n)
            _, st, d = lf.run(t, False, s.decode(0), 0, 1, 7000, True)
            self.assertEqual(st, "possible")
            mask = s.covered(d, 0, st)
            for i in range(0, s.size, 1 if n < 3 else 1229):
                self.assertEqual(bool(mask >> i & 1), d.preserves(s.decode(i)))
        learner = lf.Learner(t, False, 1, 1)
        learner.attempt(THREE, 1)
        self.assertEqual(learner.stats(), [1, 0, 1])
        self.assertEqual(learner.blocks, [])
        self.assertIsNotNone(learner.attempt(THREE, 16000))

    def test_family(self):
        t = family(3, 2)
        self.assertEqual(blc.encode(t), BITS)
        core, jumps = pump_flow.compress(t, [3, 1])
        self.assertEqual(core, family(3, 1))
        self.assertEqual(jumps, {4: 2, 18: 16})
        p = pump_flow.search(t)
        self.assertEqual(p["lengths"], [3, 1])
        for h, n in [(3, 2), (4, 7), (47, 81)]:
            self.assertEqual(
                survey.check("head", blc.encode(family(h, n)), p), "diverge"
            )
        for lengths in [[2, 1], [4, 1], [True, 1], [3], [3, 1, 2], None]:
            self.assertFalse(pump_flow.validate(t, dict(p, lengths=lengths)))
        for h in range(7):
            for n in range(5):
                if n and h >= 3:
                    continue
                u = family(h, n)
                r = blc.run(u)
                self.assertEqual(r.status, "halt")
                self.assertEqual(
                    r.steps, (1, 4, 10)[h] if n else (2 ** (h + 1) if h else 1)
                )
                self.assertFalse(pump_flow.validate(u, p))

    def test_controls(self):
        for size in range(4, 17):
            for t in blc.generate("bits", size):
                self.assertEqual(blc.run(t).status, "halt")
                for full in (False, True):
                    self.assertIsNone(lf.run(t, full, THREE, 1, 1, 7000)[0])
                self.assertIsNone(pump_flow.search(t))
        with self.assertRaises(ValueError):
            lf.search(0)
        with self.assertRaises(ValueError):
            lf.split_search(1, True)
        omega = (((0, 0),),) * 2
        for t in [(omega,), (0, omega)]:
            p = lf.search(t, True)
            self.assertEqual(survey.check("full", blc.encode(t), p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", blc.encode((omega,)), p)
        self.assertIsNone(lf.search((((0,),), omega), True))

    def test_archive(self):
        proofs = learn_publish.publish()
        with lookup.Index(church=None) as db:
            for r in proofs:
                answer = db.lookup(r["input"])
                self.assertEqual(answer[r["mode"]], "diverge")
                self.assertEqual(
                    answer["evidence"][r["mode"]], "learn_flow/proofs.json"
                )


if __name__ == "__main__":
    unittest.main()
