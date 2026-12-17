import unittest

import blc
import restart
import survey
from suffix_orbit import B, BITS, Machine, prefix


class Restart(unittest.TestCase):
    def test_occurrences(self):
        f = blc.parse(BITS)[1]
        p = restart.search(blc.parse(BITS))
        self.assertEqual(p["actions"], 32)
        self.assertEqual(survey.check("full", BITS, p), "diverge")
        with self.assertRaises(ValueError):
            survey.check("head", BITS, p)
        with self.assertRaises(ValueError):
            survey.check("full", BITS, dict(p, cut=0))
        for i in range(4):
            wrapped = ((0, (f, f)),)
            q = restart.search(wrapped)
            self.assertEqual(q["laws"], [i + 1, 1])
            self.assertEqual(survey.check("full", blc.encode(wrapped), q), "diverge")
            f = (((0,), f[0]),)

    def test_guards(self):
        f = blc.parse(BITS)[1]
        self.assertIsNone(restart.search((((0,),), (f, f))))
        flip = (((0, ((1, (((2, (0, 1)),),)),)), 0),)
        self.assertIsNone(restart.search((flip, flip)))
        self.assertIsNone(restart.search(f))

    def test_reset(self):
        m = Machine()

        def p(i, h):
            return m.intern(((i, h),))

        seed = m.project(prefix()[1])
        self.assertEqual(seed, (0, p(1, m.identity)))
        for h in (m.identity, m.intern((B,)), seed[1], m.intern((B, B, B))):
            g = p(1, h)
            self.assertEqual(m.step((1, g)), (0, p(1, g)))
            for a in (m.identity, g):
                d = m.intern((B, (0, a), B))
                x = (0, p(1, a))
                for _ in range(3):
                    x = m.step(x)
                self.assertEqual(x, (1, p(0, m.append(d, (1, d)))))
                for j in (0, 1):
                    y = m.action(d, (j, h))
                    self.assertEqual(y, (1, p(j, h)))
