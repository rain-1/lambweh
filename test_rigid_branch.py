import unittest

import blc
import rigid_branch
import survey
from demand import contract
from induction import split

BITS = "00010001101000010110000101110001100111010110"


def operator(extra=0, wrong=False):
    # F x = x (lambda y. x (lambda _. y) (x y ...)) (r x)
    branch = (1, 0)
    for _ in range(extra):
        branch = (branch, 0)
    delay = (2 if wrong else 1,)
    return (((0, (((1, delay), branch),)), (1, 0)),)


class RigidBranch(unittest.TestCase):
    def test_packet(self):
        b, = survey.goals(BITS, "full")
        p = rigid_branch.search(blc.parse("00" + b)[0])
        self.assertEqual(p["laws"], [1, 0, 1, 1])
        self.assertEqual(survey.check("full", b, p), "diverge")
        with self.assertRaises(ValueError):
            survey.check("head", BITS, p)
        with self.assertRaises(ValueError):
            survey.check("full", b, dict(p, cut=0))

    def test_family(self):
        for n in range(5):
            f = operator(n)
            p = rigid_branch.search(((f, f), (0,)))
            self.assertEqual(p["padding"], n)
            self.assertEqual(rigid_branch.law(f)["laws"], [1, 0, 1, 1])
            self.assertIsNone(rigid_branch.law(operator(n, True)))
        f = operator()
        self.assertIsNone(rigid_branch.law(((f[0][0], 0),)))
        self.assertIsNone(rigid_branch.law(((f[0][0], (0,)),)))

    def test_direct_cancellation(self):
        f = operator()
        x = f
        for _ in range(9):
            t = (x, ((-3,),))
            for _ in range(100):
                if t == -3:
                    break
                t = contract(t)
            self.assertEqual(t, -3)
            x = split(contract((f, x)))[1][0]
