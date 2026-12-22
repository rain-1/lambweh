import unittest
from functools import reduce

from blc import encode, generate, parse
from compressed_rank import decide
from rank_induction import learn, power
from rank_param_bench import normal
from rank_path import discover
from rank_path_check import verify
from rank_relays import detect
from rank_spine import obstruction, possible
from rank_transfer import transfer

P = "01000101101010000001010110000001110011101011010"
Q = "010001100011000000101101001010111010000110110110"
R = "01000110100000010110100111000010101101110000011010"


def church(n):
    return parse("0000" + "01110" * n + "10")


def product(parts):
    return encode(reduce(lambda a, b: (a, b), parts))


class Parameters(unittest.TestCase):
    def test_gap_coloring(self):
        word = [5, 5, 6, 6, 5, 6, 7, 5]
        self.assertEqual(obstruction(word, 2), (0, word))
        self.assertTrue(possible(word, 3))
        self.assertTrue(possible([2] * 16, 1))
        self.assertFalse(possible([2, 3], 1))

    def test_symbolic(self):
        # The recognizer does not materialize the iteration count at m=3.
        n = church(3)
        f = ((((0, n), 1), 0),)
        f = (f,)
        b = product([parse(P)[0], f])
        p = learn(b)
        self.assertEqual(p["powers"], [3] * 4)
        self.assertIsNone(p["iterations"])
        self.assertEqual(p["debt"], len(p["groups"]))

    def test_known(self):
        for b in (P, "00" + P):
            p = learn(b)
            self.assertEqual(p["upper"], 131082)
            self.assertEqual(p["lower"], p["upper"])
            self.assertEqual(p["iterations"], 65536)
            self.assertEqual(p["groups"], [1, 2, 2, 2])
        self.assertIsNone(power([2] * 5))
        self.assertEqual(power([2] * 5 + [1]), 1)
        self.assertIsNone(learn("0100" + P + "010001101000011010"))

    def test_induction(self):
        f = parse(P)[1]
        d = parse("00011010")
        for a in (
            (1,),
            (2,),
            (4,),
            (2, 2),
            (1, 3, 2),
            (3, 2, 1),
            (2, 2, 2),
            (1, 1, 1, 1),
        ):
            for seed in (f, d):
                b = product([*map(church, a), f, seed])
                p = learn(b)
                k = 2 * power(a) + 2 + len(a)
                self.assertEqual((p["lower"], p["upper"]), (k, k))
                self.assertEqual(decide(b, k - 1)[0], "no")
                self.assertEqual(decide(b, k)[0], "yes")
        self.assertIsNone(learn(product([church(0), f, f])))
        self.assertIsNone(learn(product([church(2), church(1), d])))

    def test_small(self):
        for n in range(4, 21):
            for t in generate("bits", n):
                b = encode(t)
                bound = transfer(b, limit=300)
                if bound:
                    self.assertEqual(decide(b, bound["upper"])[0], "yes", b)
                p = discover(b, {}, heads=20, fuel=300)
                if p:
                    self.assertEqual(decide(b, verify(p) - 1)[0], "no", b)
                self.assertIsNone(detect(b))

    def test_fork(self):
        # lambda u. u (lambda a. u (lambda b. a b))
        b = encode(((0, ((1, ((1, 0),)),)),))
        p = discover(b, {})
        self.assertEqual(verify(p), 2)
        self.assertEqual(p["calls"], [0, 1])
        for mutation in (
            {"binder": 2},
            {"excluded": 2},
            {"path": [1, 2]},
            {"argument": 1},
        ):
            with self.assertRaises(ValueError):
                verify(p | mutation)
        self.assertEqual(decide(b, 2)[0], "yes")

    def test_erasing(self):
        b = "01000010010001101000011010"
        self.assertIsNone(transfer(b, limit=500))
        self.assertEqual(transfer(b, strong=False)["skips"], 1)
        self.assertEqual(normal(b), (1, 4))

    def test_relays(self):
        self.assertEqual(detect(Q)["method"], "synchronized")
        self.assertEqual(detect("00" + Q)["method"], "synchronized")
        self.assertEqual(detect(R)["steps"], [2, 6])
        self.assertIsNone(detect(P))
        self.assertIsNone(detect(R.replace("000011010", "000010110")))
