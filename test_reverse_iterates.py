import unittest

import affine
import blc
import closures
import dag
import reverse_iterates as ri
import survey
import tactics


class Reversed(unittest.TestCase):
    def test_band(self):
        for p in range(3, 31):
            act = ri.layers(p)
            for i in range(1, 3 * p):
                for j in range(1, 3 * p):
                    if p % 2:
                        if i >= 2 and -p <= j - i < p:
                            self.assertEqual(act(i, j), 0, (p, i, j))
                    elif min(i, j) >= 3 and -p - 1 <= j - i <= p:
                        v = (
                            2
                            if i in (3, 4) and j == p + 3
                            else (0 if (i + j) % 2 else j - 1)
                        )
                        self.assertEqual(act(i, j), v, (p, i, j))

    def test_output(self):
        for p in range(1, 41):
            t = ri.family(p)
            self.assertEqual(len(blc.encode(t)), 31 + 4 * p)
            proof = ri.search(t)
            act = ri.layers(p)
            x = 2 * p - 1
            for _ in range(p - 1):
                x = act(p, x)
            self.assertEqual(proof["index"], x)
            nf = ri.I
            for _ in range(x):
                nf = (ri.power(0, p, nf),)
            # Deep unary chains can exceed the recursive encoder's depth.
            nodes = [nf]
            size = 0
            while nodes:
                v = nodes.pop()
                size += 2
                if type(v) is tuple:
                    nodes.extend(v)
                else:
                    size += v
            self.assertEqual(proof["bits"], size)
            self.assertEqual(proof["power"], p)
        self.assertIsNone(ri.search((ri.G, ((1,),))))
        self.assertIsNone(ri.search((ri.G, ((ri.power(0, 4, 0),),))))
        self.assertIsNone(ri.search((ri.I, ri.family(4)[1])))

    def test_cost(self):
        t = ri.family(4)
        b = blc.encode(t)
        self.assertEqual(b, "01000101101001011000101000000110011001100110110")
        proof = dag.certificate(b)
        self.assertTrue(dag.validate(b, proof))
        self.assertEqual(len(proof["rows"]), 3918)
        n = proof["steps"]
        self.assertEqual(len(str(n)), 249)
        self.assertEqual(closures.count_steps(t, 12000), (n, 3920))
        result = affine.evaluate(t)
        self.assertEqual((result["steps"], result["maps"]), (n, 52))
        self.assertEqual(ri.search(t)["bits"], 4)
        for mode in ("head", "full"):
            p = tactics.discover(mode, b)
            self.assertEqual(p, ri.search(t))
            self.assertEqual(survey.check(mode, b, p), "halt")
            with self.assertRaises(ValueError):
                survey.check(mode, b, dict(p, bits=3))
