"""Finite beta checks for the sharp suffix bound in Lambweh note 15."""

import unittest

from blc import parse
from induction import apply
from nf_table import advance
from refine import lift
from test_bb42 import step


def bind(n, body):
    for _ in range(n):
        body = (body,)
    return body


def constant(t):
    return (lift(t, 1),)


def template(t):
    # T(t) = λy z. t (y (t (K z)))
    a = lift(t, 2)
    return bind(2, (a, (1, (a, constant(0)))))


def successor(x, b):
    return template(template(x)), (x, constant(b))


def reduce_to_normal(t):
    # Always contract the leftmost outermost redex, also under binders.
    for i in range(100):
        u = step(t)
        if u is None:
            return i, t
        t = u
    raise AssertionError("reduction budget")


identity = (0,)
eraser = bind(7, identity)
dup, f = parse("010001101000011000000111100111001111000110")
fake = bind(4, apply(0, [eraser, (f, 3), 2, 1]))


class Width356(unittest.TestCase):
    def test_closure(self):
        # Negative atoms are opaque parameters. No arbitrary expression
        # substituted for one of them needs to be inspected on this path.
        x, a, b, c, s, t = range(-1, -7, -1)
        self.assertEqual(advance((f, x), 1), (x, template(x)))
        y = successor(x, b)
        p = (template(x), constant(a))
        q = (x, constant(c))
        m = apply(x, [constant(b), p, q])
        self.assertEqual(advance(apply(y, [a, c, s, t]), 4), apply(x, [m, s, t]))
        self.assertEqual(advance((f, m), 1), apply(x, [constant(b), p, q, template(m)]))
        self.assertEqual(reduce_to_normal(p)[1], constant((x, a)))
        self.assertEqual(advance((f, constant(c)), 2), c)

    def test_descent(self):
        x = -1
        d = template(x)
        self.assertEqual(advance((f, x), 1), (x, d))
        self.assertEqual(advance((f, d), 2), ((x, successor(x, 0)),))
        z = -2
        initial = template(template(f)), z
        self.assertEqual(
            advance((dup, f), 4), ((f, (template(template(f)), (f, constant(0)))),)
        )
        self.assertEqual(advance((f, constant(0)), 2), 0)
        a, c = -3, -4
        self.assertEqual(
            reduce_to_normal(apply(initial, [a, c]))[1],
            reduce_to_normal((f, apply(z, [constant((f, a)), c])))[1],
        )

    def test_counterexample(self):
        b, p, q = -1, -2, -3
        m = apply(fake, [constant(b), p, q])
        self.assertEqual(advance((f, m), 18), identity)
        # The inputs that break P_0, P_1 and P_2 all normalize,
        # even though their required output F Ω cannot normalize.
        omega = dup, dup
        self.assertEqual(advance((f, omega), 2), advance((f, omega), 1))
        y = successor(fake, b)
        expected = bind(4, apply(0, [eraser, identity, 2, 1]))
        for args in [[], [p], [p, q]]:
            self.assertEqual(
                reduce_to_normal(apply((y, omega), args))[1],
                reduce_to_normal(apply(expected, args))[1],
            )
