import json
import sys
import unittest

import blc
from compressed_check import check
from compressed_rank import Machine, decide
from rank_types import attempt

I = "0010"
D = "00011010"
P = "01000101101000000011000010110000001110011101010"
Q = "01000101101001101000000111001110000111100111010"


def witness(b, k):
    a = Machine(k, 18000, tape=[], volume=600000)
    a.visit(a.closure(blc.parse(b), ()), k)
    return json.loads(json.dumps(a.tape)), (a.calls, a.visits)


class Compressed(unittest.TestCase):
    def setUp(self):
        self.addCleanup(sys.setrecursionlimit, sys.getrecursionlimit())
        sys.setrecursionlimit(50000)

    def test_small(self):
        for n in range(4, 21):
            for t in blc.generate("bits", n):
                b = blc.encode(t)
                for k in (0, 2, 3, 4):
                    v, c, _ = attempt(b, k)
                    raw, *_, work = decide(b, k, cut=False)
                    self.assertEqual(raw, v, (b, k))
                    self.assertEqual(decide(b, k)[0], v, (b, k))
                    if v == "yes":
                        self.assertEqual(work, c)
                        tape, pair = witness(b, k)
                        self.assertEqual(check(b, k, tape), pair)

    def test_sharing(self):
        for n in (1, 2, 7, 30, 100):
            b = ("01" + D) * n + I
            tape, pair = witness(b, 2)
            self.assertEqual(check(b, 2, tape), pair)
            self.assertEqual(pair, (6 * n + 2, 8 * 2**n - 6))

    def test_internal_cycle(self):
        omega = "01" + D + D
        for b in (omega, "0100" + I + omega):
            for k in (0, 2, 5, 8):
                self.assertEqual(decide(b, k)[0], "no")
        self.assertEqual(decide(P, 8, limit=2)[0], "unknown")
        self.assertEqual(decide(P, 8, volume=1)[0], "unknown")

    def test_erasure(self):
        omega = "01" + D + D
        b = "0100" + I + omega
        self.assertEqual(decide(b, 2, weak=True)[0], "yes")
        for u in (omega, "00" + omega, "000110" + omega):
            self.assertEqual(decide(u, 4, weak=True)[0], "no")
        a = Machine(2, 100, tape=[], weak=True)
        a.visit(a.closure(blc.parse(b), ()), 2)
        self.assertEqual(check(b, 2, a.tape, weak=True), (a.calls, a.visits))
        with self.assertRaises((ValueError, StopIteration, KeyError)):
            check(b, 2, a.tape)

    def test_mutation(self):
        # Replace a simple arrow by an unconstrained type, and break a substitution.
        tape, _ = witness(I, 0)
        tape[-1][0][tape[-1][3]] = None
        with self.assertRaises(ValueError):
            check(I, 0, tape)
        tape, _ = witness("01" + D + I, 2)
        row = next(row for row in tape if row[4])
        row[4][0][0] = len(row[0])
        with self.assertRaises(ValueError):
            check("01" + D + I, 2, tape)

    def test_new(self):
        for b, k in ((P, 8), (Q, 5)):
            self.assertEqual(decide(b, k - 1)[0], "no")
            tape, pair = witness(b, k)
            self.assertEqual(check(b, k, tape), pair)
            if b == P:
                self.assertEqual(pair, (276, 1430238))
            else:
                self.assertEqual(pair[0], 8058)
                self.assertEqual(len(str(pair[1])), 119)

    def test_high_rank(self):
        # W_a = lambda x y. y^a (x y), with j copies of x supplied to y.
        for a, j, k in ((1, 1, 10), (2, 1, 14), (3, 1, 18), (2, 2, 23)):
            w = (1, 0)
            for _ in range(a):
                w = (0, w)
            y = 0
            for _ in range(j):
                y = (y, 1)
            b = blc.encode(((((0, (0, 0)), (y,)),), ((w,),)))
            self.assertEqual(decide(b, k - 1, volume=600000)[0], "no")
            tape, pair = witness(b, k)
            self.assertEqual(check(b, k, tape), pair)
            if k == 23:
                self.assertEqual(b, "0100010110011010000101101101100000011001100111010")
                self.assertEqual(pair, (12244, 12244))

    def test_iterations(self):
        # Independent check on symbolic, shared numeral applications in note 155.
        class Numeral:
            def __init__(self, n=None):
                self.n = n
                self.cache = {}

            def __call__(self, f):
                if isinstance(f, Numeral):
                    if f not in self.cache:
                        self.cache[f] = Numeral()
                    return self.cache[f]

                def power(x):
                    for _ in range(self.n):
                        x = f(x)
                    return x

                return power

        def constant(a):
            return lambda _: a

        def k(a):
            return constant(a)

        n = Numeral(2)

        def h(x):
            return x(n)(x)

        # H H A = (N N N) H A, with N N N the numeral sixteen.
        for j in range(8):
            a = k
            for _ in range(j):
                a = constant(a)
            for _ in range(16):
                a = h(a)
            y = n
            for _ in range(16 - (j // 2 + (3 if j % 2 else 1))):
                y = y(n)(y)
            self.assertIs(a, y)
