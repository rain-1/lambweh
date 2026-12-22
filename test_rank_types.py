import json
import sys
import unittest

import beta_types
import blc
from intersection_check import check
from intersection_paths import focused_loop, verify
from rank_bench import OUT
from rank_compose import compose, seeds
from rank_types import attempt, ladder, rank

D = "00011010"
I = "0010"
NEW = "010001011010011000000101111010110000001100110110"


class Ranks(unittest.TestCase):
    def test_examples(self):
        # R_{i+1} = lambda y.y R_i
        r = D
        for i in range(1, 6):
            for prefix, k in (
                ("", 2 * i),
                ("01" + I, 2 * i + 1),
                ("0101" + I + I, 2 * i + 2),
            ):
                b = prefix + r
                self.assertEqual(attempt(b, k - 1)[0], "no")
                v, _, p = attempt(b, k)
                self.assertEqual(v, "yes")
                self.assertEqual(rank(p), k)
            r = "000110" + r

    def test_budgets_and_erasure(self):
        self.assertEqual(attempt(D, 1)[0], "no")
        self.assertEqual(attempt(D, 2, 2)[0], "unknown")
        erased = "0100" + I
        self.assertEqual(attempt(erased + D, 2)[0], "no")
        self.assertEqual(attempt(erased + D, 3)[0], "yes")
        self.assertEqual(attempt(erased + "01" + D + D, 6)[0], "no")

    def test_small(self):
        for n in range(4, 19):
            for t in blc.generate("bits", n):
                b = blc.encode(t)
                simple = beta_types.typable(t)
                self.assertEqual(attempt(b, 0)[0] == "yes", simple, b)
                k, status, _, p = list(ladder(b, 10))[-1]
                if b == "01" + D + D:
                    self.assertEqual(status, "no")
                else:
                    self.assertEqual(status, "yes", b)
                    self.assertEqual(rank(p), k)
                    self.assertEqual(check(b, p), "strong")

    def test_difficulty(self):
        x = I
        for n in range(1, 10):
            b = "01" + x + D
            v, c, p = attempt(b, n + 2)
            self.assertEqual((v, c, rank(p)), ("yes", 3 * n + 4, n + 2))
            self.assertEqual(attempt(b, n + 1)[0], "no")
            x = "01" + x + I
        lib = {blc.parse(I): attempt(I, 0)[2]}
        for n in range(1, 9):
            b = ("01" + D) * n + I
            _, c, p = attempt(b, 2)
            self.assertEqual(c, 7 * 2**n - 5)
            self.assertEqual(rank(compose(b, lib)), 2)
            self.assertEqual(rank(p), 2)

    def test_new(self):
        self.addCleanup(sys.setrecursionlimit, sys.getrecursionlimit())
        sys.setrecursionlimit(8000)
        k, v, c, p = list(ladder(NEW, 7, 30000))[-1]
        self.assertEqual((k, v, c, rank(p)), (7, "yes", 17871, 7))
        self.assertEqual(attempt(NEW, 6)[0], "no")
        lib = {blc.parse(NEW): p}
        b = "01" + NEW + ("01" + D) * 4 + NEW
        self.assertEqual(rank(compose(b, lib)), 7)

    def test_contexts(self):
        for b, p in json.loads((OUT / "paths.json").read_text()).items():
            self.assertEqual(verify(b, p), "no")
            self.assertEqual(verify(b, focused_loop(blc.parse(b))), "no")
            with self.assertRaises(ValueError):
                verify(b, {**p, "path": p["path"][:-1]})

    def test_entire_library(self):
        lib = seeds()
        terms = list(lib)
        self.assertEqual(len(terms), 168)
        while len(terms) > 1:
            pairs = list(zip(terms[::2], terms[1::2]))
            terms = pairs + (terms[-1:] if len(terms) % 2 else [])
        b = blc.encode(terms[0])
        proof = compose(b, lib)
        self.assertEqual(len(b), 8304)
        self.assertEqual(rank(proof), max(map(rank, lib.values())))
