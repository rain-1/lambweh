import hashlib
import unittest

import rigid_copies as rc
from blc import parse
from test_box_cycle import FORWARD, REVERSE


class RigidCopies(unittest.TestCase):
    def test_tiny(self):
        # F Y reduces to Y (Y (lambda b. Y (lambda z w. b (z w)))).
        code = (("@", rc.F, rc.Y),)
        self.assertEqual(rc.multiplier(code)[:3], (3, 0, 3))
        twice = code + (("@", rc.K, 4), ("@", 5, 4))
        self.assertEqual(rc.multiplier(twice)[:3], (6, 1, 6))
        with self.assertRaises(OverflowError):
            rc.multiplier(twice, 2)
        with self.assertRaises(ValueError):
            rc.multiplier((("@", rc.X, 4),))

    def test_family(self):
        f = rc.DUPLICATOR
        self.assertEqual(rc.family((f, f)), 0)
        self.assertEqual(rc.family(parse(FORWARD)), 1)
        self.assertIsNone(rc.family(parse(REVERSE)))
        self.assertIsNone(rc.family(((((f, f),),), f)))
        with self.assertRaises(ValueError):
            rc.inspect((f, f), -1)

    def test_inferred_context(self):
        stats, code = rc.inspect(parse(FORWARD), 1001)
        self.assertEqual(stats, dict(heads=1001, path_beta=1035965, first=81,
                                     arity=8, child=6, matches=354, before_beta=354,
                                     coverage=2, bypassed=0, hits_at_bypass=[]))
        # Rebuild the expression in the report independently of node numbers.
        def box(x):
            return ("B", x)

        def delay(x):
            return ("H", x)

        def app(x, y):
            return ("@", x, y)

        def d(x):
            return box(box(x))

        def j(x):
            return app(x, delay(x))

        def two(x):
            return app(app(x, rc.X), rc.X)

        w = app(d(rc.K), rc.Y)
        r = box(delay(delay(rc.F)))
        p, q = d(app(j(r), w)), d(app(delay(r), w))
        u = app(app(j(q), two(j(p))), rc.X)
        expected = app(u, two(j(d(app(box(w), u)))))
        decoded = list(range(4))
        for tag, *args in code:
            decoded.append((tag, *(decoded[i] for i in args)))
        self.assertEqual(decoded[-1], expected)
        plain, fixed, copies, goals, depth = rc.multiplier(code)
        self.assertEqual((goals, depth), (312502, 312498))
        self.assertEqual(fixed, copies)
        self.assertEqual((plain.bit_length(), copies.bit_length()), (39556, 39552))
        self.assertEqual(hashlib.sha256(format(copies, "x").encode()).hexdigest(),
                         "12bf65561a8cd7e5d67fb761c275244ef96617bb4ced6a3266df53fe441ad3ca")
