import json
import unittest

import beta_types
import blc
from intersection_check import check
from intersection_paths import loop, verify
from intersections import STRATEGIES, search

D = "00011010"
I = "0010"
OMEGA = "01" + D + D
RETURN = "01000101100001100001100110110100000011100111010"
TOWER = "0100010110001010000001010111000000111001110101010"
MYSTERY = "01000110100001100110000111000000111100111010"


class Inference(unittest.TestCase):
    def test_infinite_path(self):
        b = "01000110100001100101100011001100000011100111010"
        p = loop(blc.parse(b))
        self.assertEqual(verify(b, p), "no")
        with self.assertRaises(ValueError):
            verify(b, {**p, "path": p["path"][:-1]})

    def test_self_application(self):
        self.assertFalse(beta_types.typable(blc.parse(D)))
        for b in (D, "01" + D + I):
            verdict, _, p = search(b, "strong")
            self.assertEqual(verdict, "strong")
            self.assertEqual(max(len(d) for d, _ in p[0]), 2)
            self.assertEqual(check(b, json.loads(json.dumps(p))), "strong")

    def test_erasure(self):
        erased = "0100" + I + OMEGA
        self.assertIsNone(search(erased, "strong"))
        self.assertEqual(search(erased, "spine")[0], "full")
        for b in (OMEGA, "00" + OMEGA, MYSTERY):
            for method in STRATEGIES:
                self.assertIsNone(search(b, method))

    def test_bad_proofs(self):
        # The assumption fails to cover one of the two uses of x.
        _, _, p = search(D, "strong")
        table, nodes, root = json.loads(json.dumps(p))
        table[nodes[root][1] - 1][0].pop()
        with self.assertRaises(ValueError):
            check(D, (table, nodes, root))
        # A dirty conclusion, a missing premise, a cycle and a changed source.
        for b, cert in [
            ("00" + I, [[([0], 0), ([], 1)], [[0, 0], [1, 1, 0], [1, 2, 1]], 2]),
            (D, [[([0], 0)], [[0, 1], [2, 0, 0], [1, 1, 1]], 2]),
            (I, [[([1], 0)], [[0, 0], [1, 1, 0]], 1]),
            (OMEGA, search("01" + D + I, "strong")[2]),
        ]:
            with self.assertRaises(ValueError):
                check(b, cert)

    def test_discoveries(self):
        for b, s in ((RETURN, "split"), (TOWER, "spine")):
            self.assertIsNone(beta_types.search(blc.parse(b)))
            v, _, (arrows, nodes, root) = search(b, s)
            self.assertEqual(v, "strong")
            if b == TOWER:
                domain, result = arrows[nodes[root][1] - 1]
                self.assertEqual(result, 0)
                self.assertEqual(domain[0], 0)
                self.assertEqual(arrows[domain[1] - 1], ((0,), 0))

    def test_numeral_trees(self):
        # Evaluate higher-order applications. Intern C_a C_b as the symbolic
        # numeral b^a so even a tower of tens of thousands of bits stays tiny.
        class Numeral:
            def __init__(self, n=None):
                self.n = n
                self.powers = {}

            def __call__(self, f):
                if isinstance(f, Numeral):
                    if f not in self.powers:
                        self.powers[f] = Numeral()
                    return self.powers[f]

                def power(x):
                    for _ in range(self.n):
                        x = f(x)
                    return x

                return power

        def layer(x):
            return x(lambda z: z(z(x)))

        for m in range(1, 5):
            n = Numeral(m)
            x = n
            for _ in range(2 * m**3 + 3 * m - 2):
                x = x(x(n))
            self.assertIs(layer(layer(n)), x)
            if m == 2:
                self.assertIs(n(layer)(n), x)

                # The 48-bit program in note 152 after its flip reduces to two.
                def r(a):
                    return lambda b: b(b(a))

                z = n
                for _ in range(9):
                    z = z(z(n))
                self.assertIs(r(r)(r(n)), z)

                def f(z, n=n):
                    return lambda a: z(n)(a)(a)

                y = n
                for _ in range(4):
                    y = y(n)
                self.assertIs(f(f)(n), y)
