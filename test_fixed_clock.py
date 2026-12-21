import unittest

import affine
import blc
import call_table
import digits
import fixed_clock as fc
import survey
import tactics


class FixedClock(unittest.TestCase):
    def test_examples(self):
        for p in (1, 2, 3, 4):
            for inside in (False, True):
                t = fc.family(p, inside)
                b = blc.encode(t)
                self.assertEqual(len(b), 34 + 5 * p)
                self.assertEqual(call_table.search(t)["rule"], "finite_calls")
                for mode in ("head", "full"):
                    proof = tactics.discover(mode, b)
                    self.assertEqual(proof, {"rule": "fixed_clock", "p": p, "bits": 6})
                    self.assertEqual(survey.check(mode, b, proof), "halt")
                    with self.assertRaises(ValueError):
                        survey.check(mode, b, dict(proof, p=p + 1))
                if p <= 2:
                    self.assertEqual(fc.clock(p), affine.evaluate(t)["steps"])
                if p == 3:
                    d = digits.certify(t)
                    self.assertEqual(
                        fc.certify(p), (d["digits"], str(d["lower"])[:20], d["last20"])
                    )
        self.assertIsNone(fc.search((fc.DELTA, fc.DELTA)))
        self.assertIsNone(fc.search((fc.family(3)[0], fc.I)))

    def test_large(self):
        self.assertEqual(
            fc.certify(3),
            (2295533577842, "26282349293404890787", "27960429197813426402"),
        )
        d = fc.certify(4)
        self.assertEqual(len(str(d[0])), 154)
        old = digits.Window.precision
        try:
            digits.Window.precision = 360
            self.assertEqual(fc.certify(4), d)
        finally:
            digits.Window.precision = old
