"""Regression tests for the shared full evaluator and symbolic replay."""

import json
import tempfile
import unittest
from pathlib import Path

import blc
import normal_size
from graph_families import search, verify
from graph_library import Bank
from graph_profile import HOLDOUT, SWAP, profile
from graph_returns import equal_prefix, instantiate, learn, verify_rules
from growth_graph import Cycle, Graph, Limit, Refuted

I = "0010"
OMEGA = "010001101000011010"
FIRST = "010001011000110100001011010000101100010110"
SECOND = "010001100110001100001011010000101100010110"
BIG = "010001011010100000010110010110001110110110"


class GraphTests(unittest.TestCase):
    def test_small(self):
        for size in range(4, 21):
            for term in blc.generate("bits", size):
                bits = blc.encode(term)
                m = Graph(500)
                proof = search(bits, budget=24, attempts=16)
                try:
                    ref = normal_size.trees(term, 500)
                except (normal_size.Limit, RecursionError):
                    continue
                self.assertIsNone(proof, bits)
                self.assertEqual(m.run(m.root(bits))[2], ref.steps, bits)

    def test_sharing(self):
        # Seven uses of the same argument. It is an application with a beta step.
        t = 0
        for _ in range(6):
            t = (t, 0)
        m = Graph()
        lam = m.root(blc.encode((t,)))
        arg = m.root("01" + I + I)
        i = m.enter(lam, arg)
        for _ in range(6):
            i, y = m.nodes[i][1]
            self.assertEqual(y, arg)
        self.assertEqual(i, arg)

    def test_erased(self):
        m = Graph()
        self.assertEqual(m.run(m.root("0100" + I + OMEGA)), (2, 2, 1))
        v = m.root("00" + OMEGA)
        self.assertEqual(m.run(v, False), (v, 0))
        with self.assertRaises(Cycle):
            m.run(v)

    def test_infinite_binders(self):
        # (lambda x y. x x) applied to itself
        f = (((1, 1),),)
        m = Graph()
        root = m.root(blc.encode((f, f)))
        with self.assertRaises(Cycle):
            m.expose(root)
        self.assertEqual(Graph.restore(m.snapshot()).known, m.known)

    def test_cache(self):
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / "bank.json"
            bank = Bank()
            self.assertEqual(bank.query(BIG)["steps"], 24888722867)
            self.assertEqual(bank.query(FIRST)["rule"], "induction")
            bank.save(path)
            b = Bank.load(path)
            self.assertEqual(b.query(BIG)["performed"], 0)
            wrapped = b.query("01" + I + BIG)
            self.assertEqual((wrapped["steps"], wrapped["performed"]), (24888722868, 1))
            self.assertEqual(b.query(FIRST)["uses"], FIRST)
            with self.assertRaises(Refuted):
                b.graph.run(b.graph.root(SECOND))
            snap = json.loads(path.read_text())
            snap[0][2][-1][2][-1] += 1
            path.write_text(json.dumps(snap))
            with self.assertRaises(ValueError):
                Bank.load(path)

    def test_certificates(self):
        for bits in (FIRST, SECOND):
            rule, cert = search(bits)
            self.assertEqual(rule, "induction")
            self.assertEqual(verify(bits, cert), rule)
            self.assertIsNone(verify(bits, cert[:-1] + [1]))
            self.assertIsNone(verify(I, cert))
        self.assertEqual(search(OMEGA)[0], "loop")
        self.assertEqual(search("0100011010000101101010")[0], "pump")
        self.assertIsNone(verify(OMEGA, [0, 0, -1, 0, 3, 0]))
        self.assertIsNone(search("0100" + I + OMEGA))
        self.assertIsNone(search(HOLDOUT))

    def test_family(self):
        # F x y -> x x (y y). The changing argument is not inspected.
        f = ((((1, 1), (0, 0)),),)
        bits = blc.encode(((f, f), (0,)))
        rule, cert = search(bits)
        self.assertEqual(rule, "family")
        self.assertEqual(verify(bits, cert), rule)

    def test_saved_patterns(self):
        path = Path(__file__).parent / "results" / "graph-profile.json"
        rules = json.loads(path.read_text())[-1]["returns"]["rules"]
        self.assertTrue(verify_rules(rules))
        rules[-1]["beta"] += 1
        with self.assertRaises(ValueError):
            verify_rules(rules)

    def test_return(self):
        m = Graph()
        seed = m.root("00" + "01" + "10" + "01" + "10" + I)
        pat, trace, _ = learn(m, seed, 2)
        p, w, _ = equal_prefix(m, pat, trace)
        self.assertIsNotNone(instantiate(m, p, seed, w))
        self.assertIsNone(instantiate(m, p, m.root(I), w))
        with self.assertRaises(ValueError):
            equal_prefix(m, 0, [(1, 0, (-1, 0)), (1, 0, (m.node(None, (-1, 0)), 0))])

    def test_limits_and_profile(self):
        m = Graph(8)
        with self.assertRaises(Limit):
            m.run(m.root(HOLDOUT))
        self.assertEqual(Bank(8).query(HOLDOUT)["status"], "unknown")
        last = profile(SWAP, compress=True)[-1]
        self.assertEqual((last["beta"], last["binders"], last["stack"]), (117, 7, 3))
        self.assertEqual(last["grammar"]["records"], last["live"])
        raw = profile(checkpoints=(16, 100, 1000), gc=100)
        self.assertEqual(raw[-1]["syntax"], 5396241978866753795272315526)
        self.assertEqual(raw[0]["syntax"], 998)
