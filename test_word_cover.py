import json
import tempfile
import unittest
from pathlib import Path

import fragile
from blc import parse, encode
from head_normal import signature
from hidden_call import ordered, witness
from nonerasing import COMP, nonerasing
from refine import simplify
from rigid_copies import DUPLICATOR
from test_box_cycle import FORWARD, REVERSE
import word_cover as wc


class WordCover(unittest.TestCase):
    def test_case(self):
        stats, core = wc.reduce_case(parse(FORWARD), discover=True)
        self.assertEqual(stats, dict(first=(107564, 2, 1, 0),
                                     siblings=(153, 290, 337, 380, 380, 1, 1, 0),
                                     fifth=(40, 3, 21, 102369),
                                     controls=[(59,), (5,)]))
        self.assertEqual(len(core["code"]), 37)
        t = wc.compact(core)
        path = Path(__file__).parent / "results" / "core44.blc"
        self.assertEqual(encode(t), path.read_text().strip())
        self.assertTrue(nonerasing(t))
        self.assertEqual(signature(t), (0, 9, 5, 2, 1))
        self.assertIsNone(wc.reduce_case(parse(REVERSE)))

    def test_fail_closed(self):
        with self.assertRaises(ValueError):
            wc.serialize(dict(root=4, code=[("@", 4, 0)]))
        with tempfile.TemporaryDirectory() as tmp:
            exe = wc.build(tmp)
            # A disconnected copy cannot serve as a sufficient subterm.
            part = dict(root=5, code=[("B", 0), ("@", 1, 1)])
            self.assertIsNone(wc.run(exe, "factor", [part], 4))
            self.assertEqual(wc.run(exe, "prove", [dict(root=4, code=[("H", 0)])]), (0,))

    def test_order(self):
        # D_s = lambda x y. x (lambda a b. x a (s (y b)))
        def d(i):
            inner = ((3, 1), (i, (2, 0)))
            return (((1, ((inner,),)),),)
        t = (((d(5), d(4)),),)
        self.assertTrue(nonerasing(t))
        self.assertTrue(ordered(t))
        self.assertEqual(parse(encode(t)), t)
        self.assertEqual(witness(t), (0, 0))
        self.assertFalse(ordered(((0, 0),)))
        self.assertIsNone(witness(parse(FORWARD)))
        self.assertIsNone(witness((((0,),), t)))  # erasing context
        # A = lambda x y z. x (x (lambda w. x (y (z w))))
        a = fragile.A_BODY
        self.assertTrue(ordered(a))
        self.assertTrue(nonerasing(a))
        original = ((DUPLICATOR, (COMP, (COMP, 0))),)
        for _ in range(10):
            original = simplify(original)
        self.assertEqual(original, a)

    def test_fragile(self):
        path = Path(__file__).parent / "results"
        part = json.loads((path / "split44.json").read_text())
        goal = fragile.source(wc.extract(part, 40))
        t = fragile.program(goal)
        self.assertTrue(nonerasing(t))
        self.assertEqual(encode(t), (path / "fragile44.blc").read_text().strip())
        self.assertEqual(signature(t), (0, 15, 6, 1, 1))
        report = fragile.audit(goal)
        self.assertEqual(report["factors"], [1, 69])
        cuts = report["projections"]
        self.assertEqual(len(cuts), 47)
        self.assertTrue(all(n is not None for _, _, n in cuts))
        self.assertEqual(max(n for _, _, n in cuts), 293)
        self.assertEqual([n for _, f, n in cuts if f], [71, 71, 70, 24, 32, 60, 112, 214])
        part["code"][0] = ["B", 1]
        with self.assertRaises(ValueError):
            fragile.source(part)
