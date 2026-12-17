import unittest
from unittest.mock import patch

import blc
import survey
import unary_pump as up

BITS = "01000101101010000001011000011100111000110110"


class Pump(unittest.TestCase):
    def test_discover_and_replay(self):
        t = blc.parse(BITS)
        p = up.search(t)
        self.assertEqual(p["block"], "PKPP" + "K" * 8)
        self.assertEqual(p["seed"], "PKPP" + "K" * 15 + "i")
        self.assertEqual(p["facts"], [[["?"], "i"], [["?", "P"+"K"*8+"?"], "KKKKKKi"]])
        with patch.object(up, "discover", side_effect=AssertionError):
            for mode in ("head", "full"):
                self.assertEqual(survey.check(mode, BITS, p), "diverge")
            for altered in (dict(p, block=p["block"][:-1]), dict(p, facts=p["facts"][:1]),
                            dict(p, seed="K?"), dict(p, period=p["period"] - 1)):
                self.assertFalse(up.validate(t, altered))

    def test_cut_and_laws(self):
        f = blc.parse(BITS)[1]
        slow = (((0,), f[0]),)
        t = (((slow, slow), slow), (0,))
        p = up.search(t)
        self.assertEqual(p["laws"], [3, 1])
        self.assertTrue(up.validate(t, p))
        self.assertIsNone(up.search((slow, slow)))
        self.assertIsNone(up.law(((0, 0),)))

    def test_instances(self):
        w = "PKPP" + "K" * 8
        t = "PKPP" + "K" * 15 + "i"
        for _ in range(8):
            self.assertEqual(up.evaluate((t,))[0], "i")
            self.assertEqual(up.evaluate((t, "P" + "K"*8 + t))[0], "K"*6 + "i")
            self.assertIsNone(up.evaluate(("P"+t,), stop=("P"+w+t,))[0])
            t = w + t
