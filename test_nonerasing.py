"""Falsification checks, family instances and the exact counts in notes 34 and 34b."""

import json
import unittest

import blc
import find_nonerasing
import finish43
import nonerasing as rules
import survey
import tactics
from induction import apply, split
from refine import beta

S = (((0, (1, 0)),),)  # λy z.z(y z)


def reducts(t):
    if rules.app(t) and rules.lam(t[0]):
        yield beta(t[0][0], t[1])
    if isinstance(t, tuple):
        for i, child in enumerate(t):
            for u in reducts(child):
                yield t[:i] + (u,) + t[i + 1 :]


def exposed(t, z=0):
    # Under binders test for the original free variable, never a shadow.
    return t == (z, (S, z)) or (
        isinstance(t, tuple) and any(exposed(x, z + rules.lam(t)) for x in t)
    )


def exposure(y):
    level = {(y, 0)}
    depths = []
    sizes = []
    while level:
        if any(map(exposed, level)):
            depths.append(len(sizes))
        sizes.append(len(level))
        level = {u for t in level for u in reducts(t)}
    return depths, sizes


def layer_counts(n):
    # Coefficients of C_n and W_n in note 34b. Pad before shifting.
    c, w = [1], [1, 1]
    for _ in range(n):
        c = [a + b for a, b in zip(c + [0, 0], [0] + w)]
        w = [a + b for a, b in zip(c + [0], [0, 0] + w)]
    return w


class Nonerasing(unittest.TestCase):
    def check_successor(self, t, m, n):
        """Replay one round of note 34 section 1 with individual beta steps."""
        h = rules.TURN
        count = 0

        def top(u, steps):
            nonlocal count
            count += steps
            for _ in range(steps):
                f, xs = split(u)
                self.assertTrue(rules.lam(f))
                u = apply(beta(f[0], xs[0]), xs[1:])
            return u

        p = t[1]
        # Produce n pairs, including the first one obtained by descent.
        x = top(top(t, 6)[1], 3)
        for _ in range(n - 1):
            x = top(x, 6)
        x = top(x, 1)
        # Spend them and expose the left-associated chain of H's.
        for i in range(n, -1, -1):
            x = top(x, 3 * ((m + 3) // 2 + n))
            self.assertEqual(x[0], h)
            x = x[1][0] if i else x[1]
        x = top(x, 1)
        for k in range(m + n + 1, 1, -1):
            x = top(x, 3 * k)
            self.assertEqual((x[0], x[1][1]), (p, h))
            x = x[1][0]
        self.assertEqual(top(x, 3), (p, ((h, p), h)))
        a = 2 * n + 1
        b = (n + 1) * (n + (m + 3) // 2)
        c = (m + n + 1) * (m + n + 2) // 2
        self.assertEqual(count, 2 + 3 * (a + b + c))

    def test_packet(self):
        data = json.loads(finish43.PACKET.read_text())
        self.assertEqual(data, finish43.discover())
        self.assertEqual(list(data), finish43.inputs())
        for (b, p), head, prefix in zip(data.items(), [12, 7, 11], [22, 48, 1]):
            t = blc.parse(b)
            self.assertEqual(blc.run(t), blc.Result("halt", head))
            self.assertEqual(len(p["beta"]), prefix)
            found = tactics.discover("full", b)
            self.assertEqual(survey.check("full", b, found), "diverge")
            self.assertEqual(survey.check("full", b, p), "diverge")
            with self.assertRaises(ValueError):
                survey.check("head", b, p)
            for change in (
                {"family": "bad"},
                {"site": "2"},
                {"beta": p["beta"][:-1]},
                {"beta": ["1"] + p["beta"][1:]},
            ):
                self.assertFalse(rules.validate(t, dict(p, **change)))
            self.assertIsNone(find_nonerasing.search(t, steps=prefix - 1))

    def direct(self, t, family):
        p = find_nonerasing.search(t, steps=0)
        self.assertEqual(p["family"], family)
        self.assertEqual(p["site"], "")
        self.assertTrue(rules.validate(t, p))
        return p

    def test_turns(self):
        h = rules.TURN
        for m in range(1, 8):
            u = (apply(0, [h] * m + [0]),)
            for n in range(1, 7):
                u = ((h, u), h)
                t = u, ((h, u), h)
                if m % 2:
                    p = self.direct(t, "turns")
                    self.assertEqual((p["width"], p["layers"]), (m, n))
                    self.check_successor(t, m, n)
                else:
                    self.assertIsNone(rules.turns(t))

    def test_wrappers(self):
        y = S
        for n in range(1, 25):
            y = S, y
            p = self.direct((y, (S, y)), "wrappers")
            self.assertEqual((p["layers"], p["actions"]), (n, 1))
        self.assertFalse(rules.action((0,)))
        # The free variables of this candidate must not impersonate probes.
        self.assertFalse(rules.action((0, (1, 0))))
        self.assertIsNone(rules.wrappers((S, (S, S))))
        self.assertIsNone(rules.wrappers((((0,), S), (S, ((0,), S)))))

    def test_minimum(self):
        y = S
        for n in range(1, 9):
            y = S, y
            depths, sizes = exposure(y)
            self.assertEqual(depths, [2 * n])
            self.assertEqual(sizes, layer_counts(n))

    def test_composition(self):
        h = rules.COMP
        f = ((0, ((0, h), 0)),)
        u = (h, h), h
        p = f
        for _ in range(12):
            self.direct((f, p), "composition")
            p = ((h, u), p)
            u = h, (h, u)
        self.assertIsNone(rules.composition((f, h)))
        self.assertIsNone(rules.composition((((0, ((0, 0), 0)),), f)))
        u = (h, h), h
        v = h, u
        self.assertEqual(rules.classes(((h, u), u), f), {"U"})
        self.assertEqual(rules.classes(((h, v), v), f), {"V"})

    def test_erasure(self):
        y = S, S
        bad = y, (S, y)
        p = self.direct(bad, "wrappers")
        # A normalizing redex erases the whole divergent subterm.
        erased = (((0,),), bad)
        self.assertFalse(rules.validate(erased, dict(p, site="1")))
        self.assertIsNone(find_nonerasing.search(erased))
        self.assertTrue(rules.validate((bad, (0,)), dict(p, site="0")))
        self.assertFalse(rules.nonerasing(((0,),)))


if __name__ == "__main__":
    unittest.main()
