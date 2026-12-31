"""Regression tests for the handwritten guarded feedback proof in note 280."""
import csv
import unittest
from itertools import product

import blc
import guard280 as g


def terms(p, s):
    def B(x):
        t = 0
        for c in reversed(p):
            t = (x if c == "x" else 1, t)
        return ((t,),)
    t = B(2)
    for _ in range(s):
        t = (0, t)
    return (t,), B


class Feedback(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        with g.INPUT.open() as f:
            cls.src = {(int(r["bits"]), int(r["row"])): blc.parse(r["input"])
                       for r in csv.DictReader(f) if r["row"].isdigit()}

    def test_beta(self):
        # Only substitute closed arguments, as required by blc.subst.
        x, y, z = (0,), ((0, 0),), ((1,),)
        for n in range(2, 6):
            for letters in product("xy", repeat=n):
                p = "".join(letters)
                for s in (1, 2, 3):
                    h, B = terms(p, s)
                    expected = (p, s) if "x" in p and p.endswith("y") else None
                    self.assertEqual(g.rule(h), expected)
                    rhs = B(x)
                    for _ in range(s):
                        rhs = x, rhs
                    self.assertEqual(blc.subst(h[0], x), rhs)
                    rhs = z
                    for c in reversed(p):
                        rhs = (x if c == "x" else y, rhs)
                    self.assertEqual(blc.subst(blc.subst(B(x)[0], y)[0], z), rhs)

    def test_two_traps(self):
        self.assertEqual(g.obstruction((0, (), (0,))), "guard")
        self.assertEqual(g.obstruction((0, (), 0)), "double")
        self.assertIsNone(g.obstruction(((0,), 0)))
        self.assertIsNone(g.obstruction((0, ((0,),))))
        self.assertIsNone(g.obstruction((0, 0, lambda v: v)))

    def test_examples(self):
        h, _ = terms("yxy", 2)
        self.assertEqual(self.src[48, 375], ((((0, 0), (0,)),), h))
        self.assertEqual(g.proof(self.src[48, 375])[:3], ("head", "yxy", 2))
        h, _ = terms("yxxy", 1)
        self.assertEqual(self.src[48, 656], (((0, (0, 0)),), h))
        self.assertEqual(g.proof(self.src[48, 656])[:3], ("full", "yxxy", 1))
        self.assertEqual(g.proof(self.src[48, 259])[:3], ("head", "xyy", 1))
        self.assertEqual(g.proof(self.src[50, 1872])[:3], ("head", "xy", 1))

    def test_enough_operands(self):
        for key in [(48, 966), (48, 1112), (50, 2692)]:
            t = self.src[key]
            self.assertEqual(blc.run(t).status, "halt")
            self.assertEqual(g.proof(t)[0], "full")

    def test_erasure(self):
        t = (((0,),), self.src[48, 375])
        self.assertIsNone(g.proof(t))
        self.assertFalse(g.nonerasing(t))

    def test_remaining(self):
        self.assertEqual(g.remaining(g.OUTPUT.read_bytes()), g.REMAINING.read_bytes())
        with g.REMAINING.open() as f:
            rows = list(csv.DictReader(f))
        self.assertEqual(len(rows), 5152)
        self.assertEqual(sum(not r["padded_from"] for r in rows), 4284)
        self.assertEqual(sum(r["head"] == "unknown" for r in rows), 2069)

    def test_ledger(self):
        self.assertEqual(g.replay(), g.OUTPUT.read_bytes())
        with g.OUTPUT.open() as f:
            rows = list(csv.DictReader(f))
        self.assertEqual(len(rows), 103)
        for row in rows:
            status = blc.run(blc.parse(row["input"])).status
            if row["head"] == "halt":
                self.assertEqual(status, "halt")
            else:
                self.assertIn(status, ("limit", "size"))


if __name__ == "__main__":
    unittest.main()
