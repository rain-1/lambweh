import json
import unittest
from pathlib import Path

from blc import encode, parse
from compressed_rank import decide
from head_normal import expose
from rank_siblings import cover, obstruction
from unbounded_rank import discover, verify


class Unbounded(unittest.TestCase):
    def test_rounds(self):
        for b, p in json.loads(
            Path("results/unbounded/induction.json").read_text()
        ).items():
            self.assertEqual(discover(b), p)
            self.assertTrue(verify(b, p))
            for mutation in (
                {"arity": 0},
                {"stack": p["stack"][:1]},
                {"transform": "0010"},
                {"prefix": 0},
                {"steps": []},
            ):
                self.assertFalse(verify(b, p | mutation))
            # Independent closure machine, no symbolic identities.
            t, count, steps = (parse(b), ()), 0, 0
            for m in range(1, 21):
                for left in range(m, 0, -1):
                    h, args = expose(t, 1000, count)
                    count += 1
                    self.assertEqual((h.binders, h.variable), (1, count))
                    if left == 1:
                        self.assertIn(count, args)
                    steps += h.head_steps
                    t = args[-2 if b.endswith("11011010") else -1]
                self.assertEqual(steps, 2 + m + m * (m + 1) ** 2 // 2)
                self.assertEqual(count, m * (m + 1) // 2)

    def test_ranks(self):
        # I-filled finite observations with one fresh binder per level.
        t = parse("00011010")
        for n in range(1, 10):
            self.assertEqual(decide(encode(t), 2 * n - 1)[0], "no")
            self.assertEqual(decide(encode(t), 2 * n)[0], "yes")
            t = (((0, (0,)), t),)

    def test_variants(self):
        d = parse("00011010")
        # Extra tail arguments and a delayed implementation of the projection.
        for n in range(6):
            body = (((2, 0), ((parse("0010"), 1),)), (2, 1))
            for _ in range(n + 1):
                body = body, 0
            f = ((0, ((body,),)),)
            b = encode((d, f))
            self.assertTrue(verify(b, discover(b)))
            # The entire countdown disappears under an erasing outer redex.
            self.assertIsNone(discover(encode(((d,), parse(b)))))
        self.assertIsNone(discover("01000101101010000001010110000001110011101011010"))

    def test_siblings(self):
        word = [5, 5, 6, 6, 5, 6, 7, 5]
        self.assertIsNone(obstruction(word, [(1,), (4, 0), (4, 5)], 3))
        self.assertFalse(cover([(1,), (4, 0), (4, 5)], (0, 1, 2), 2))
        self.assertTrue(cover([(1,), (4, 0), (4, 5)], (0, 1, 2), 3))
        self.assertTrue(cover([(1,), (3, 0), (3, 2)], (0, 1, 2), 1))
