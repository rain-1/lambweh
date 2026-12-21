import json
import unittest
from pathlib import Path

import affine
import blc
import call_table
import closures
import dag
import digits
import normal_size
import survey
import tactics
from identity_layers import H, I, constructor, infer, search


class Layers(unittest.TestCase):
    def test_transferred(self):
        constructors = [
            (((((0, I), 0), 0),), 5100, 40, 62556),
            ((((0, (0, I)), 0),), 480, 25, 4986),
        ]
        for h, length, maps, rows in constructors:
            t = h, constructor(4)
            self.assertEqual(infer(t), "I")
            b = blc.encode(t)
            self.assertEqual(len(b), 48)
            proof = dag.certificate(b)
            self.assertTrue(dag.validate(b, proof))
            self.assertEqual(len(proof["rows"]), rows)
            n = proof["steps"]
            self.assertTrue(10 ** (length - 1) <= n < 10**length)
            self.assertEqual(n, closures.count_steps(t, 200000)[0])
            self.assertEqual(n, affine.evaluate(t)["steps"])
            window = digits.certify(t)
            self.assertEqual((window["digits"], window["maps"]), (length, maps))
            self.assertEqual(window["last20"], str(n % 10**20).zfill(20))

    def test_examples(self):
        for p in range(1, 21):
            t = H, constructor(p)
            self.assertEqual(len(blc.encode(t)), 36 + 4 * p)
            self.assertEqual(search(t)["bits"], 4)
            self.assertEqual(call_table.search(t)["rule"], "finite_calls")
        self.assertEqual(normal_size.trees((H, constructor(1)), witness_bits=4)[1], I)

    def test_mixed_words(self):
        words = [I]
        for p in (1, 7, 4, 2):
            words.append((constructor(p), words[-1]))
        for x in words[1:]:
            for y in words:
                self.assertEqual(infer((x, y)), "I")
                self.assertEqual(call_table.search((x, y))["rule"], "finite_calls")
        self.assertEqual(infer(((I, constructor(4)), I)), "S+")
        self.assertEqual(infer((words[1], constructor(2))), "S+")
        self.assertEqual(infer((words[2], constructor(2))), "I")
        self.assertEqual(infer(((((1, 0),),), I)), None)
        self.assertIsNone(search((H, (((1, (0, 0)),),))))
        self.assertIsNone(search((H, (((1, 1),),))))
        self.assertIsNone(search((H, ((0, 0),))))
        self.assertIsNone(search((constructor(1), I)))
        self.assertIsNone(search((words[1], constructor(2))))
        self.assertIsNone(search((0, I)))

    def test_sweep(self):
        b = blc.encode((H, constructor(3)))
        row = json.loads(
            (Path(__file__).parent / "results/sweep/times48.json").read_text()
        )["top"][0]
        self.assertEqual(b, row["bits"])
        t = blc.parse(b)
        proof = dag.certificate(b)
        self.assertTrue(dag.validate(b, proof))
        self.assertEqual(len(proof["rows"]), 3700)
        n = proof["steps"]
        self.assertEqual(str(n), row["steps"])
        self.assertEqual(len(str(n)), 259)
        self.assertEqual(closures.count_steps(t, 12000), (n, 3702))
        cost = affine.evaluate(t)
        self.assertEqual((cost["steps"], cost["maps"]), (n, 35))
        self.assertEqual(call_table.search(t)["calls"], 37)
        for mode in ("head", "full"):
            p = tactics.discover(mode, b)
            self.assertEqual(p, search(t))
            self.assertEqual(survey.check(mode, b, p), "halt")
            with self.assertRaises(ValueError):
                survey.check(mode, b, dict(p, bits=8))
