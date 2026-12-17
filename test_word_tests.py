import json
from pathlib import Path
import tempfile
import unittest

from algebra import free
from fragile import F, K, X, Y, box, call, graph
from hidden_call import ordered
from nonerasing import nonerasing
import word_cover as wc
import word_tests as wt


class WordTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(cls.tmp.cleanup)
        cls.exe = wc.build(cls.tmp.name)

    def test_replay(self):
        record = json.loads((Path(__file__).parent / "results/tests44.json").read_text())
        proofs = record["delta"].pop("proofs")  # optional longer independent runs
        self.assertEqual(sum(n is not None for pair in proofs for n in pair), 50)
        result = wt.audit(self.exe)
        self.assertEqual(result, record)
        self.assertEqual([op["tests"] for op in result["operators"][1:]],
                         [["D", "D2"], ["C", "D"], ["C"], []])
        self.assertEqual(result["delta"]["reduction"]["keep"],
                         [22, 23, 26, 27, 32, 33, 42, 43, 46, 47, 52, 53])

    def test_selectors(self):
        for i in range(2, 10):
            t = wt.selector(i)
            self.assertTrue(ordered(t))
            self.assertFalse(free(t))
            self.assertTrue(nonerasing(t))
            self.assertFalse(any(isinstance(f, tuple) and len(f) == 1
                                 for f, _, _ in wt.calls(t)))
            for j in range(2, 10):
                self.assertEqual(wt.decide_small((t, wt.relay(j))),
                                 "diverges" if i == j else "normalizes")

    def test_conditions(self):
        def extract(t):
            return wt.demands(self.exe, graph(t))

        self.assertEqual(extract(call(Y, X))[1], [])
        self.assertEqual(extract(call(Y, Y))[1], ["Q"])
        self.assertEqual(extract(call(Y, box(F)))[1], ["[F]"])
        # Calls through a previous result, or tests *containing* one,
        # cannot be exported as conditions on the original argument.
        for t in (call(call(Y, X), F), call(Y, box(call(Y, F))),
                  call(Y, K), box(F)):
            self.assertIsNone(extract(t))
        dead = dict(root=5, code=[("@", Y, F), ("B", Y)])
        self.assertIsNone(wt.demands(self.exe, dead))
        with self.assertRaises(ValueError):
            wt.read_word("X[F", wt.W)

    def test_batch(self):
        # The batch interface rejects placeholders and out-of-range hypotheses.
        rows = [graph(box(X)), graph(box(Y))]
        self.assertIsNone(wc.run(self.exe, "replay", rows, 2, 0))
        self.assertIsNone(wc.run(self.exe, "replay", [graph(box(X))], 1, 1))
        self.assertEqual(wc.run(self.exe, "replay", [graph(box(X))], 1), (0,))

    def test_cuts(self):
        self.assertTrue(wt.weaken("F[[XQ[F]B]]BB", "F[[X]]BB"))
        self.assertTrue(wt.weaken("FQ[F]B", "X[F]B"))
        self.assertFalse(wt.weaken("FQ[F]B", "XQ[F]XB"))
        self.assertFalse(wt.weaken("F[Q]B", "F[X]F"))
        self.assertFalse(wt.weaken("[F]Q", "[FX]"))
        with self.assertRaises(ValueError):
            wt.letters("[X]]")
