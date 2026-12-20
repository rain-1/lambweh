"""Cross-check notes 77–81 against literal de Bruijn evaluation."""

import sys
import unittest
from hashlib import sha256
from itertools import product

import blc
import normal_size
import tromp as t
import tromp_size as s
import tromp_words as w
from word_counts import count_trees


def literal(word):
    def letter(z):
        return (t.B, literal(z)) if isinstance(z, tuple) else {"C": t.C, "B": t.B}[z]

    out = letter(word[-1])
    for z in reversed(word[:-1]):
        out = ((t.B, letter(z)), out)
    return out


class Tromp(unittest.TestCase):
    def test_sizes(self):
        for n in (1, 2):
            for word in product(("B", "C", s.B, s.C, (s.C,)), repeat=n):
                self.assertEqual(
                    s.size(word), normal_size.trees(literal(word)).bits, word
                )
        for word, expected in [
            (s.B, 19),
            (s.C, 40),
            ((s.C,), 64),
            (s.U, 64),
            (s.C + s.U, 5738050),
        ]:
            self.assertEqual(s.size(word), expected)
        for bad in ((), (3,), ("F",), ((),)):
            with self.assertRaises(ValueError):
                s.size(bad)

    def test_decimal(self):
        n = s.size(s.S)
        self.assertEqual(n.bit_length(), 39571)
        d = s.decimal(n)
        self.assertEqual(len(d), 11912)
        self.assertEqual(d + "\n", (t.DATA / "tromp-s.txt").read_text())
        self.assertEqual(
            sha256(d.encode()).hexdigest(),
            "8bcaab2f8f6e9e57d6cb91ba97837e1c0807b4025288a0d538e2b39c7bead82f",
        )

    def test_delayed(self):
        delta = ((0, 0),)

        def W(m, k):
            a = m - 1
            for i in reversed(range(m - 1)):
                a = a, i
            for _ in range(k):
                a = a, delta
            for _ in range(m):
                a = (a,)
            return a

        for n in range(1, 7):
            u = W(n, 2)
            orbit = ((0, u),)
            for i in range(n):
                self.assertEqual(blc.run(orbit).status, "halt")
                normal_size.trees(orbit)
                orbit = ((t.T, t.A), orbit)
                if i + 1 < n:
                    v = W(n - i - 1, 2 ** (i + 2))
                    self.assertEqual(normal_size.trees((u, u)).bits, len(blc.encode(v)))
                    u = v
            self.assertEqual(blc.run((u, u)).status, "loop")
            self.assertEqual(blc.run(orbit).status, "halt")

    def test_observer(self):
        for options in (
            {},
            {"bound_weight": 0, "up": True},
            {"bound_weight": 0, "paths": True},
        ):
            with self.assertRaises(ValueError):
                count_trees([], observe_free=lambda m, e: None, **options)
        with self.assertRaises(w.Limit):
            w.prove(limit=10)

    def test_replay(self):
        before = sys.getrecursionlimit()
        try:
            sys.setrecursionlimit(5000)
            t.replay()
        finally:
            sys.setrecursionlimit(before)
