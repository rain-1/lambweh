import unittest

from suffix_orbit import B, F, Machine, Parametric, direct, prefix


class SuffixOrbit(unittest.TestCase):
    def test_projection(self):
        steps, w = prefix()
        self.assertEqual(steps, 32)
        m = Machine()
        x = m.project(w)
        self.assertEqual(x, (0, m.intern(((1, m.identity),))))
        for _ in range(23):
            self.assertEqual(m.project(w), x)
            w = direct(w)
            x = m.step(x)
        with self.assertRaises(ValueError):
            m.step((2, m.identity))
        with self.assertRaises(ValueError):
            m.project((B,))

    def test_product(self):
        m = Machine()
        words = [(F,), (F, B), ((F,),), (B, F, ((F,),)), (((F,),),)]
        for w in words:
            for v in words:
                self.assertEqual(m.project(w + v), m.product(m.project(w), m.project(v)))

    def test_first_use(self):
        for k, expected in enumerate((2, 7, 37, 161914), start=1):
            m = Parametric()
            self.assertEqual(m.first_use(k, expected), expected)
            self.check_boundaries(m)
        self.assertIsNone(Parametric().first_use(5, 1000))

    def check_boundaries(self, m):
        # The graph is interned children first. Include intermediate products.
        right = {m.q: -1}
        for h, ops in enumerate(m.terms):
            if h in (m.identity, m.q):
                continue
            if ops[0] == "Q":
                self.assertEqual(len(ops), 2)
                self.assertEqual(ops[1][0], 0)
                level = -1
            else:
                self.assertEqual(ops[0][0], 0)
                level = 1 + right[ops[0][1]]
                self.assertGreaterEqual(level, 0)
            for c in ops:
                if c == B:
                    level -= 1
                elif c != "Q":
                    self.assertEqual(level, c[0] + 1 + right[c[1]])
            self.assertGreaterEqual(level, -2)
            right[h] = level
