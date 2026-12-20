"""Check the closed corpus, dense Church ranks, inference and local evidence."""

import json
import tempfile
import unittest
from pathlib import Path

import blc
import chain
import head42
import lookup
import refine
import survey
from lookup import Index, position

D = "00011010"
OMEGA = "01" + D + D
I = "0010"
OPEN = "01000110100001100110000111000000111100111010"


class Queries(unittest.TestCase):
    def test_padding(self):
        with Index(church=None) as db:
            for n in range(14):
                r = db.lookup("00" * n + OMEGA)
                self.assertEqual(r["full"], "diverge")
                self.assertEqual(r["head"], "halt" if n else "diverge")
            self.assertEqual(db.derive("00" * 14 + OMEGA)["full"], "diverge")
            self.assertEqual(db.lookup(OPEN)["full"], "unknown")
            self.assertEqual(db.lookup(OPEN)["head"], "halt")
            self.assertEqual(db.lookup(I)["always"], "unknown")
            self.assertEqual(db.lookup(OMEGA)["always"], "no")
            for bad in ["", "10", I + "0", " 0010", "0001"]:
                with self.assertRaises(ValueError):
                    db.lookup(bad)

    def test_small(self):
        with Index(church=None) as db:
            for n in range(4, 21):
                for i, t in enumerate(blc.generate("bits", n)):
                    self.assertEqual(position(t), (n, i))
                    s = blc.run(t).status
                    if s in ("halt", "pump", "loop"):
                        self.assertEqual(
                            db.lookup(blc.encode(t))["head"],
                            "halt" if s == "halt" else "diverge",
                        )

    @unittest.skipUnless(lookup.CHURCH.exists(), "build the optional Church companion")
    def test_functions(self):
        with Index() as db:
            r = db.lookup(I)
            self.assertEqual(
                (r["always"], r["domain"], r["record"]), ("yes", "total", 18)
            )
            self.assertEqual(db.lookup("000010")["always"], "no")
            f = "0100011001101000000101011011001101010"
            self.assertEqual(db.lookup(f)["record"], 4886)
            self.assertEqual(db.derive("01" + f + "000010")["full"], "halt")
            self.assertEqual(
                db.lookup("00010100010110110100110000001011011011010")["rank"],
                208367658,
            )
            self.assertEqual(
                db.lookup("00010001011010011001101000000101101110110")["always"],
                "unknown",
            )
            self.assertEqual(
                db.lookup("00010110000110100001110011000011100111000110")["rule"],
                "closed-full",
            )

    def test_updates(self):
        t = "01" + OMEGA + "00" * 12 + I
        u = "01" + I + "00" * 19 + I
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / "db"
            with Index(church=None, overlay=path) as db:
                self.assertEqual(db.derive(t)["head"], "diverge")
                with self.assertRaises(ValueError):
                    db.add(t, "head", "halt", "bad")
                self.assertEqual(db.lookup(t)["head"], "unknown")
                with self.assertRaises(ValueError):
                    db.add(I, "full", "diverge", "bad")
                db.add(u, "full", "halt", "reduces to a closed normal form")
                with self.assertRaises(ValueError):
                    db.add(u, "head", "diverge", "bad")
            with Index(church=None, overlay=path) as db:
                self.assertEqual(db.lookup(u)["head"], "halt")
                self.assertEqual(
                    db.lookup(u)["evidence"]["full"], "reduces to a closed normal form"
                )

    def test_promoted(self):
        proofs = survey.load(head42.DATA)
        with Index(church=None) as db:
            for b, p in proofs.items():
                if p["rule"] in ("head_stack42", "algebra"):
                    self.assertEqual(survey.check("head", b, p), "diverge")
                    self.assertEqual(db.lookup(b)["head"], "diverge")
            self.assertFalse(
                head42.promote(I, {"rule": "stack", "lemma": "parity", "start": 0})
            )


class Models(unittest.TestCase):
    def test_pair(self):
        model = chain.Chain(1)
        for n in range(4, 21):
            for t in blc.generate("bits", n):
                self.assertEqual(model.value(t), chain.pair(t))
                if len(t) == 2 and all(map(refine.productive, t)):
                    self.assertEqual(chain.pair(t), 0)
        t = blc.parse("01" + D + "01" + OMEGA + I)
        self.assertFalse(all(map(refine.productive, t)))
        self.assertEqual(chain.pair(t), 0)
        self.assertFalse(chain.prove(0))
        self.assertEqual(
            survey.check("head", OMEGA, chain.prove(blc.parse(OMEGA))), "diverge"
        )
        with self.assertRaises(ValueError):
            survey.check("head", I, {"rule": "chain", "height": 1})

    def test_examples(self):
        for row in json.loads(
            (lookup.ROOT / "results/cross-bench.json").read_text()
        ).values():
            for b in row["example"]:
                t = blc.parse(b)
                self.assertEqual(
                    survey.check("head", b, chain.reduced(t) or chain.prove(t)),
                    "diverge",
                )

    def test_orbit(self):
        for k in (1, 2, 3):
            model = chain.Chain(k, identity=True)
            out, j = model.numeral_orbit()
            f = blc.parse(OMEGA)
            self.assertTrue(all(chain.Chain(k).church(f)[0]))
            x = 0
            for n in range(14):
                i = n if n < len(out) else j + (n - j) % (len(out) - j)
                self.assertEqual(model.value(((x,),)), out[i])
                x = 1, x

    def test_tail(self):
        d = blc.parse(D)
        f = (((0, d), d),)
        for k in (1, 2, 3):
            self.assertEqual(chain.church_tail(f, k), [False] + [True] * (k + 1))
            self.assertFalse(any(chain.church_tail((0,), k)))
            self.assertFalse(any(chain.church_tail((((0, (0,)), (0,)),), k)))
