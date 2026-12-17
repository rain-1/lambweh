import unittest

import blc
import forcing_chain
import survey


F = ((0, (((2, (0, (1, (1,)))),),)),)
FLIPPED = ((0, (((2, (0, (0, (2,)))),),)),)


def head(t):
    # A direct Krivine machine. The only free variable is the probe at -1.
    env, stack = (), []
    for _ in range(20000):
        if type(t) == int:
            if t == -1:
                return "probe"
            t, env = env[t]
        elif len(t) == 1:
            if not stack:
                return "lambda"
            t, env = t[0], (stack.pop(),) + env
        else:
            stack.append((t[1], env))
            t = t[0]
    return "limit"


class Chain(unittest.TestCase):
    def test_groupings(self):
        f = F
        for j in range(3):
            for shape, t in [("left", ((f, f), f)), ("right", (f, (f, f)))]:
                t = (t, (0,))
                p = forcing_chain.search(t)
                self.assertEqual(p["shape"], shape)
                self.assertEqual(p["laws"], [1+j, 2])
                for mode in ("head", "full"):
                    self.assertEqual(survey.check(mode, blc.encode(t), p), "diverge")
                with self.assertRaises(ValueError):
                    survey.check("head", blc.encode(t), dict(p, cut=9))
            f = (((0,), f[0]),)
        self.assertIsNone(forcing_chain.search((FLIPPED, (FLIPPED, FLIPPED))))
        self.assertIsNone(forcing_chain.search((F, F)))

    def test_delayed_argument(self):
        def H(x):
            return (((x, (0, (1, (1,)))),),)

        # Z_0 = F b(C) b(D) b(V) in the word notation of note 48.
        c = H(H(F))
        t = (H(F), c)
        d = (H(F), (H(t),))
        u = (H(t), d)
        v = (H(F), H(u))
        z = (H(u), v)
        for _ in range(14):
            self.assertEqual(head((F, ((H(z), -1)))), "probe")
            self.assertEqual(head((z, -1)), "probe")
            a = (H(z), H(H(z)))
            q = (H(z), a)
            z = (H(F), q)
