import unittest

import blc
import turn_trees as trees

LEFT = "01000110100001011000011100000011110011011010"
RIGHT = "01000110100001100110000111000000111100110110"


class TreeMachine(unittest.TestCase):
    def test_laws(self):
        for bits, kind in [(LEFT, "left"), (RIGHT, "right")]:
            t = blc.parse(bits)
            self.assertEqual(trees.family(t), (kind, [1, 1, 1]))
            f = t[1]
            self.assertEqual(trees.family((f, f)), (kind, [0, 1, 1]))
        other = "01000110100001100110000111000000111100111010"
        self.assertIsNone(trees.family(blc.parse(other)))

    def test_seed(self):
        for kind in ("left", "right"):
            m = trees.Machine(kind)
            n = m.enter()
            a = m.a
            def d(x):
                return m.node("D", x)
            def e(x):
                return m.node("E", x)
            def s(x, y):
                return m.node("S", x, y)
            def j(x):
                return s(d(x), e(d(x)))
            def u(x):
                return s(x, j(x))
            p = s(a, e(a))
            if kind == "left":
                t = s(d(p), d(d(e(j(p)))))
                for _ in range(2):
                    t = s(p, t)
                q = u(u(s(a, d(d(t)))))
                z = e(d(q))
                self.assertEqual((n, m.mass()), (40, 693))
                self.assertEqual((m.x, m.y, m.pending), (s(q, s(q, s(z, z))), j(q), [q]))
            else:
                p = s(a, p)
                r = s(p, e(p))
                q = s(p, r)
                self.assertEqual((n, m.mass()), (13, 27))
                self.assertEqual((m.x, m.y, m.pending), (q, d(r), [q, p]))

    def test_weight_and_mass(self):
        for kind in ("left", "right"):
            m = trees.Machine(kind)
            m.enter()
            weights = []
            def weight():
                while len(weights) < len(m.nodes):
                    c, a, b = m.nodes[len(weights)]
                    weights.append(dict(S=1, D=2, E=4).get(c, 0) +
                                   sum(weights[k] for k in (a, b) if k is not None))
                return weights[m.x] + weights[m.y] + sum(weights[k] for k in m.pending)
            for _ in range(1000):
                before, mass = weight(), m.mass()
                copies = m.leaves[m.y] if m.x == m.a else 0
                m.step()
                self.assertEqual(m.mass(), mass + 2 * copies - bool(copies))
                if not copies:
                    self.assertEqual(weight(), before - 1)
