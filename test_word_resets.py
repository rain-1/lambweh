import json
from pathlib import Path
import tempfile
import unittest

import word_cover as wc
from algebra import free
from fragile import A, F, K, X, Y, box, call, graph
from hidden_call import ordered
from nonerasing import nonerasing
from refine import simplify
import word_resets as wr


class WordResets(unittest.TestCase):
    def test_replay(self):
        results = Path(__file__).parent / "results"
        part = json.loads((results / "split44.json").read_text())
        answer = wr.audit(part)
        self.assertEqual(answer, json.loads((results / "resets44.json").read_text()))
        self.assertTrue(all(answer["implications"]))
        self.assertTrue(all(answer["relays"]))
        self.assertTrue(all(answer["counterexamples"]))
        self.assertTrue(all(n is not None for n in answer["templates"].values()))
        self.assertGreater(answer["middle"]["free_bits"] - 1, 10**891)
        self.assertGreater(answer["middle"]["marked_height"], 2**2961)

    def test_witnesses(self):
        for k in (0, 1):
            operator = wr.expand(wr.blues(wr.BASE, k))
            path, n, t = wr.refute_preservation(operator)
            self.assertEqual((path, n), (wr.branch(k), k + 1))
            self.assertFalse(free(t))
            self.assertTrue(ordered(t))
            for operand in (t, wr.probe(k)):
                self.assertTrue(nonerasing(operand))
                self.assertEqual(simplify(operand), operand)
            self.assertFalse(wr.omega_below(wr.probe(k), ()))
        self.assertFalse(wr.omega_below(((wr.DOUBLE,), (wr.DOUBLE, wr.DOUBLE)), ()))
        self.assertIsNone(wr.refute_preservation((0,)))  # identity
        self.assertIsNone(wr.refute_preservation((1,)))  # erasing
        # lambda x. x (lambda a b. a b) exposes the pattern at the root.
        example = ((0, (((1, 0),),)),)
        self.assertEqual(wr.refute_preservation(example), ((), 0, wr.ordered_probe(0)))

    def test_opacity(self):
        with tempfile.TemporaryDirectory() as tmp:
            exe = wc.build(tmp)
            # Neutral arguments are safe for arbitrary SN inputs. A second
            # arbitrary SN input is not, even after one sound application.
            for good in (call(K, X), call(Y, K), call(call(Y, K), X),
                         call(K, wr.chain(X, Y)), call(K, wr.chain(X, box(X))),
                         call(K, wr.chain(X, box(wr.chain(K, X))))):
                self.assertIsNotNone(wr.uniform(exe, good))
            fail = call(K, K)  # the two copies can both be lambda x.x x
            for bad in (fail, call(call(K, X), K), call(call(Y, K), K),
                        call(K, wr.chain(X, K)), call(K, box(X)),
                        wr.chain(X, box(wr.chain(fail, X))),
                        wr.chain(X, fail, X)):
                self.assertIsNone(wr.uniform(exe, bad))
            self.assertIsNone(wc.run(exe, "implies", [graph(box(X)), graph(call(F, F))]))

    def test_concrete_costs(self):
        with tempfile.TemporaryDirectory() as tmp:
            exe = wc.build(tmp)
            g = wr.g(wr.z(1))
            for t, n in [(g, 442419), (wr.chain(g, A), 450330),
                         (wr.j(wr.blues(wr.z(1))), 158115)]:
                self.assertEqual(wc.run(exe, "large", [graph(t)]), (n,))
