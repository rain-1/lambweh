import importlib.util
import json
import unittest

import blc
import chain_fragment
import chain_saturate
import probe_order
from three_probes import DATA

D = ((0, 0),)
I = (0,)
Z3 = importlib.util.find_spec("z3") is not None


class CutoffTests(unittest.TestCase):
    def test_fragment(self):
        self.assertEqual(chain_fragment.bound((D, D)), 3)
        eta = (((1, 0),),)
        self.assertEqual(chain_fragment.bound((eta, eta)), 4)
        self.assertIsNone(chain_fragment.bound(((1,),)))
        with self.assertRaises(ValueError):
            chain_fragment.decide(((1,),))
        with self.assertRaises(ValueError):
            chain_fragment.bound(0)

    @unittest.skipUnless(Z3, "needs z3-solver")
    def test_decide(self):
        self.assertIsNone(chain_fragment.decide((I, I)))
        self.assertTrue(probe_order.validate((D, D), chain_fragment.decide((D, D))))
        term = blc.parse("0100010010010110101000000101101010")
        self.assertIsNone(chain_fragment.decide(term))


class ClosureTests(unittest.TestCase):
    def test_transitivity(self):
        o = chain_saturate.Order()
        for _ in range(5):
            o.fresh()
        o.add(0, 1)
        o.add(1, 0)
        o.add(2, 3, True)
        o.add(4, 0)
        o.add(1, 2)
        self.assertTrue(o.lt[4] >> 3 & 1)
        self.assertFalse(o.lt[0] >> 1 & 1)
        with self.assertRaises(chain_saturate.Conflict):
            o.add(3, 4)

    def test_family(self):
        for n in range(6):

            def lift(j, depth):
                return depth if not j else ((0, lift(j - 1, depth + 1)),)

            delayed = (lift(n, 1),)
            t = (((0, (0, delayed)),), D)
            self.assertTrue(
                chain_saturate.excludes(t, chain_saturate.PLANS["diagonal"], audit=Z3)
            )

    def test_shortest(self):
        b = "01000110100001100001011100011010"
        self.assertTrue(
            chain_saturate.excludes(
                blc.parse(b), chain_saturate.PLANS["boundary"], audit=Z3
            )
        )
        with self.assertRaises(ValueError):
            chain_saturate.classify(0)

    def test_controls(self):
        samples = {}
        for line in DATA.read_text().splitlines():
            r = json.loads(line)
            if "proof" in r:
                samples.setdefault(r["status"], blc.parse(r["bits"]))
        self.assertEqual(set(samples), {"three", "four"})
        for t in [(D, D), *samples.values()]:
            self.assertEqual(chain_saturate.classify(t), "open")
