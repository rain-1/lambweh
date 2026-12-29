"""Replay the finite 45-A basis and check nearby negative controls."""
import unittest

from blc import parse, subst
from reachable import search, validate


M = parse("010001100110100001100000011110000101110101110")
F = M[1]
CERT = {"rule": "reachable", "steps": [[194, 4], [110, 7], [84, 8]]}


def trees(size):
    if size == 1:
        yield 0
    for i in range(1, size):
        for x in trees(i):
            for y in trees(size - i):
                yield x, y


def basis():
    # Seven nonsurviving products of the three survivors F, FF and (FF)F,
    # plus the two other four-leaf trees containing F(FF).
    yield 0, (0, 0)
    yield from trees(4)
    pair = 0, 0
    triple = pair, 0
    yield pair, triple
    yield triple, pair
    yield triple, triple


class Reachable(unittest.TestCase):
    def test_basis(self):
        self.assertEqual(len(set(basis())), 9)
        for body in basis():
            with self.subTest(body=body):
                term = (body,), F
                proof = search(term)
                self.assertTrue(validate(term, proof))
                # The macro-free expansion skips the wrapper's first step.
                expanded = subst(body, F)
                direct = search(expanded)
                self.assertTrue(validate(expanded, direct))
                self.assertEqual(direct["steps"][0][0] + 1, proof["steps"][0][0])
                self.assertEqual(direct["steps"][1:], proof["steps"][1:])
                if body == (((0, 0), 0), 0):
                    self.assertTrue(proof.get("capture"))
                    wrong = dict(rule="reachable", steps=proof["steps"])
                    self.assertFalse(validate(term, wrong))

    def test_nearby_normalizers(self):
        for t in (F, (F, F), ((F, F), F), (M[0], (0,)), (((0,),), M)):
            self.assertIsNone(search(t))
            self.assertFalse(validate(t, CERT))

    def test_returns_under_a_binder(self):
        for t in ((M,), ((0, M),), ((0,), M)):
            self.assertTrue(validate(t, search(t)))
        self.assertFalse(validate(0, CERT))

    def test_shorter_grammar(self):
        # Q y = y (λa b. y (b ⋆ a) y) y, seed a b = Q (b ⋆ a).
        append = (((1, 0), 2),)
        k = ((((2, append), 2),),)
        q = (((0, k), 0),)
        t = q, (((q, append),),)
        proof = search(t)
        self.assertTrue(validate(t, proof))
        self.assertEqual(proof["steps"], [[0, 2], [1, 2]])

    def test_bad_positions_and_limits(self):
        self.assertEqual(search(M), CERT)
        self.assertIsNone(search(M, budget=20))
        self.assertFalse(validate(M, CERT, budget=20))
        for steps in ([], CERT["steps"][:-1], CERT["steps"] * 2, [[1, True]]):
            self.assertFalse(validate(M, dict(CERT, steps=steps)))
        for row in range(3):
            for col in range(2):
                steps = [s.copy() for s in CERT["steps"]]
                steps[row][col] -= 1
                self.assertFalse(validate(M, dict(CERT, steps=steps)))


if __name__ == "__main__":
    unittest.main()
