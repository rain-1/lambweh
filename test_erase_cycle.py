import unittest

import blc
import erase_cycle as e
import survey
from test_forcing_chain import F, FLIPPED


class EraseCycle(unittest.TestCase):
    def test_laws(self):
        f = FLIPPED
        for j in range(2):
            t = ((f, (f, f)), (0,))
            p = e.search(t)
            self.assertEqual(p["laws"], [1 + j, 2])
            self.assertEqual(p["end"] - p["start"], 16)
            for mode in ("head", "full"):
                self.assertEqual(survey.check(mode, blc.encode(t), p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", blc.encode(t), dict(p, prefix=64))
            f = (((0,), f[0]),)
        self.assertIsNone(e.search((F, (F, F))))
        self.assertIsNone(e.search(((FLIPPED, FLIPPED), FLIPPED)))

    def test_demand(self):
        w = e.context(e.spine())
        first = e.spine(w[65:67])
        second = e.spine(w[65:68])
        self.assertIsNone(e.probe(e.context(first[:6])))
        self.assertTrue(e.probe(e.context(second[:6])))
        self.assertEqual(second[6], second[22])
        loop = e.context(second[6:22])
        self.assertEqual(len(loop), 28)
        self.assertIsNone(e.probe(loop, limit=100))
        self.assertTrue(e.probe(loop))
        self.assertIsNone(e.probe((e.k(e.ATOM),)))
        self.assertIsNone(e.probe((e.h(e.ATOM),)))
        self.assertTrue(e.probe((e.b(e.ATOM),)))
