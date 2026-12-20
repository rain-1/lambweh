"""Family and replay checks for notes 94–96."""

import unittest
from itertools import product
from unittest.mock import patch

import app_grammar as app
import blc
import grammar_frontier as panel
import lookup
import survey
import trace_grammar as trees
import word_grammar as words
from induction import apply
from refine import beta

WORD = "010001010110101010000001100111000011100110110"
APP = "0100010101101010100000011100111001011100011010"
HEAD = "010001100001011101011000011000000111100111010"


def generator(q):
    u = (1, (1,)), 0
    for _ in range(q):
        u = 1, u
    return ((u,),)


def normal(t):
    if type(t) == int:
        return t
    if len(t) == 1:
        return (normal(t[0]),)
    a = normal(t[0])
    if type(a) == tuple and len(a) == 1:
        return normal(beta(a[0], t[1]))
    return a, normal(t[1])


def count(t, x):
    if type(t) == int:
        return int(t == x)
    return sum(count(u, x) for u in t)


def successor(w):
    a, b, *tail = w
    result = [b, *reversed(range(a))]
    for c in tail:
        result.extend([c + 1, *reversed(range(c))])
    return tuple(result)


class Grammars(unittest.TestCase):
    def test_application(self):
        f = generator(2)
        self.assertEqual(f, blc.parse(APP)[1])
        for q in range(1, 8):
            f = generator(q)
            t = (f, f), ((f, f), f)
            p = app.search(t)
            self.assertEqual(p["multiplier"], q)
            self.assertEqual(survey.check("full", blc.encode(t), p), "halt")
            self.assertFalse(app.validate(t, dict(p, multiplier=0)))
        self.assertIsNone(app.search((((0, 0),),) * 2))
        self.assertFalse(app.guarded((-2, -1)))

    def test_counts(self):
        f = generator(2)
        t = -1
        p = d = 1
        for _ in range(4):
            u = normal((t, -2))
            self.assertEqual((count(u, -1), count(u, -2)), (p, d))
            t = f, t
            p, d = p * (1 + d + d * d), d * d * (1 + d)
        self.assertGreater(d, 6_000_000_000)

    def test_word_synthesis(self):
        t = blc.parse(WORD)
        p = words.search(t)
        self.assertEqual(len(p["rows"]), 6)
        with patch.object(words, "synthesize", side_effect=AssertionError):
            self.assertEqual(survey.check("full", WORD, p), "diverge")
        with self.assertRaises(ValueError):
            survey.check("head", WORD, p)
        for change in (
            {"final": list(range(6))},
            {"cap": 1},
            {"cut": 0},
            {"rows": [[0]]},
            {"inner": 0},
        ):
            self.assertFalse(words.validate(t, dict(p, **change)))
        rows, final, depth = words.synthesize(3, (1,), 1)
        self.assertEqual(depth, 7)

        def accepted(w):
            return words.accepts(rows, final, [min(i, 3) for i in w])

        for n in range(1, 6):
            for w in product(range(6), repeat=n):
                bad = (
                    n == 1
                    or (n == 2 and (w[0] == 0 or w in [(1, 0), (1, 1), (1, 2), (2, 0)]))
                    or w in [(0, 0, 0), (0, 1, 0)]
                )
                self.assertEqual(accepted(w), not bad)
                self.assertEqual(words.singleton(w) is not None, bad)
                if not bad:
                    self.assertTrue(accepted(successor(w)))
                else:
                    for _ in range(6):
                        if len(w) == 1:
                            break
                        w = successor(w)
                    self.assertEqual(len(w), 1)
        # All six states have different right languages.
        self.assertEqual(
            len(
                {
                    tuple(
                        self.follow(rows, final, q, w)
                        for n in range(5)
                        for w in product(range(4), repeat=n)
                    )
                    for q in range(6)
                }
            ),
            6,
        )

    @staticmethod
    def follow(rows, final, q, w):
        for a in w:
            q = rows[q][a]
        return q in final

    def test_word_instances(self):
        f = blc.parse(WORD)[1]
        h = next(words.laws(f))[0]
        letters = [f]
        for _ in range(7):
            letters.append(beta(h, letters[-1]))
        for w in [(1, 3), (7, 0), (0, 0, 1), (0, 0, 0, 0)]:
            t = apply(letters[w[0]], [letters[i] for i in w[1:]])
            p = words.search(t)
            self.assertTrue(words.validate(t, p))
        for w in [(0, 0), (1, 2), (0, 0, 0)]:
            t = apply(letters[w[0]], [letters[i] for i in w[1:]])
            p = words.search(t)
            self.assertEqual(p["rule"], "word_halt")
            self.assertEqual(survey.check("full", blc.encode(t), p), "halt")
            self.assertFalse(words.validate(t, dict(p, rounds=10)))

    def test_contexts(self):
        self.assertEqual(trees.contexts(((0, 0),)), [(2, 1), (3, 1)])
        t = blc.parse(HEAD)
        p = trees.search(t)
        self.assertEqual(survey.check("head", HEAD, p), "diverge")
        for js in ([], [[0, 0]], [[1, 2]], [[1, 0], [1, 0]], [[10000, 0]]):
            self.assertFalse(trees.validate(t, dict(p, jumps=js)))
        self.assertFalse(trees.validate(t, dict(p, states=1)))
        for size in range(4, 15):
            for u in blc.generate("bits", size):
                if p := words.search(u):
                    self.assertEqual(p["rule"], "word_halt")
                self.assertIsNone(trees.search(u))
                self.assertIsNone(trees.search(u, True))

    def test_archive(self):
        with lookup.Index(church=None) as db:
            for r in panel.publish():
                answer = db.lookup(r["input"])
                self.assertEqual(answer[r["mode"]], r["verdict"])
                p = r["proof"]
                if "jumps" in p:
                    full = r["mode"] == "full"
                    t = panel.term(r["mode"], r["goal"])
                    u = dict(trees.prefixes(t, full, p["simplify"], p["cut"]))[p["cut"]]
                    self.assertIsNotNone(
                        trees.check(u, full, p["k"], p["mode"], None, 60000)
                    )


if __name__ == "__main__":
    unittest.main()
