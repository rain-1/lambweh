"""Audit the new 46-bit rows and test the treatment of unused operands."""

import json
import unittest

import blc
import optional_returns as o
from composition_rounds import source
from lookup import Index


class OptionalTests(unittest.TestCase):
    def test_ledger(self):
        ledger = json.loads((o.DATA / "proofs.json").read_text())
        self.assertEqual([p["row"] for p in ledger], [23, 31, 39, 46, 48, 49, 53])
        inputs = o.read(o.ROOT / "arguments/remaining46.csv")
        with Index(church=None) as db:
            for p in ledger:
                bits = p["input"]
                self.assertEqual(bits, inputs[p["row"] - 1]["input"])
                t = blc.parse(bits)
                if p["rule"] == "optional":
                    proof = o.analyze(
                        getattr(o, p["compiler"])(t),
                        p["depth"],
                        p["mode"] == "head",
                        p["budget"],
                    )
                    self.assertGreater(proof["skipped"], 0)
                else:
                    proof = o.prove(t)
                self.assertLessEqual(proof.items(), p.items())
                ans = db.lookup(bits)
                self.assertEqual(ans["head"], "diverge" if p["row"] == 31 else "halt")
                self.assertEqual(ans["full"], "diverge")
            for name, size in [("remaining46", 38), ("head46", 13)]:
                rows = o.read(o.DATA / (name + ".csv"))
                self.assertEqual(len(rows), size)
                for r in rows:
                    ans = db.lookup(r["input"])
                    self.assertEqual((r["head"], r["full"]), (ans["head"], ans["full"]))

    def test_ignore(self):
        delta = ((0, 0),)
        loop = (delta, delta)
        identity = (0,)
        ignored = ((identity,), loop)
        delayed = (loop,)
        for comp in (o.lift, o.hoist):
            for head in (True, False):
                self.assertIsNone(o.analyze(comp(ignored), 2, head, 5000))
                self.assertIsNotNone(o.analyze(comp(loop), 2, head, 5000))
                self.assertEqual(o.analyze(comp(delayed), 2, head, 5000) is None, head)
                self.assertIsNone(o.analyze(comp(loop), 2, head, 0))

    def test_fault(self):
        bits = o.read(o.ROOT / "arguments/remaining46.csv")[30]["input"]
        program = o.lift(blc.parse(bits))
        a, c = o.discover(program, 2, True, 100000)
        o.verify(program, 2, True, a, c)
        for out in c.values():
            if out:
                out.clear()
                break
        with self.assertRaises((ValueError, KeyError)):
            o.verify(program, 2, True, a, c)

    def test_family(self):
        for k in range(2, 9):
            term = source((0,) * k + (1,), 1)
            proof = o.prove(term)
            self.assertEqual(proof["verdict"], "diverge")
            if k <= 4:
                self.assertEqual((proof["peels"], proof["gain"]), (k * k, k + 1))
        self.assertIsNone(o.pump(1))

    def test_small(self):
        with Index(church=None) as db:
            for n in range(4, 23):
                for t in blc.generate("bits", n):
                    if len(t) != 2:
                        continue
                    for head in (True, False):
                        proof = o.analyze(o.lift(t), 1, head, 500)
                        if proof:
                            self.assertEqual(
                                db.lookup(blc.encode(t))[proof["mode"]], "diverge"
                            )
