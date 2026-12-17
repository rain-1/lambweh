import json
import unittest

import advance44
import blc
import passing
import survey
import three_layers as layers
from composing import F

BITS = "01000110011010000101100000000111110011101010"


class ThreeLayers(unittest.TestCase):
    def test_laws(self):
        f = blc.parse(BITS)[1]
        self.assertEqual(layers.law(f), [1, 3])
        # Make the discarded operand the function instead.
        bad = (((0, ((((2, (1, 0)),),),)), 0),)
        self.assertIsNone(layers.law(bad))
        self.assertIsNone(layers.search((bad, (bad, bad))))
        # Introduce extra beta work under F and supply arbitrary extra operands.
        slow = (((0,), f[0]),)
        t = slow, (slow, slow)
        for _ in range(4):
            p = layers.search(t)
            self.assertEqual(p["laws"], [2, 3])
            self.assertEqual(survey.check("head", blc.encode(t), p), "diverge")
            t = t, (0,)

    def test_round(self):
        def act(w, x):
            for a in reversed(w):
                if a == F:
                    x = act(act(x, g(x)), x)
                elif a[0] is None:
                    x = (a[1],)
                else:
                    x = a + x
            return x

        def g(w):
            return ((None, w),)

        f = (F,)
        w, m = act(f, f), 0
        self.assertEqual(w, f + (((f,),),))
        self.assertIsNone(layers.invariant(w, m))
        for _ in range(4):
            i = len(w) - 1 - w[::-1].index(F)
            tail = w[i + 1 :]
            u = layers.strip(tail)
            v = layers.strip(u)
            t = layers.strip(v)
            el = u + v + (w,)
            mid = u + (el,)
            self.assertEqual(act(f, u + g(w)), t + w + u + g(w))
            self.assertEqual(act(tail + u + g(w), f), el)
            self.assertEqual(act(tail + g(el), el), mid)
            w, m = layers.step(w, m)
            self.assertEqual(act(f, mid), w)
            self.assertIsNotNone(layers.invariant(w, m))
        with self.assertRaises(ValueError):
            layers.step(f + (f,), 100)

    def test_ledger(self):
        rows = advance44.inventory()
        packet = json.loads(advance44.PACKET.read_text())
        self.assertEqual(advance44.discover(rows), packet)
        text, counts = advance44.replay(rows, packet)
        self.assertEqual(text, advance44.OPEN.read_text())
        self.assertEqual(counts, dict(head=0, full=3))
        packet[BITS]["head"]["proof"]["bound"][1] += 1
        with self.assertRaises(ValueError):
            advance44.replay(rows, packet)
        packet[BITS]["head"]["goal"] = "0010"
        with self.assertRaises(ValueError):
            advance44.replay(rows, packet)


class Passing(unittest.TestCase):
    def test_implementations(self):
        b = "01000101101010000110000110000001111100111010"
        f = blc.parse(b)[1]
        self.assertEqual(passing.law(f), [1, 1, 2])
        swapped = ((0, ((0, (((3, (0, 1)),),)),)),)
        self.assertIsNone(passing.law(swapped))
        self.assertIsNone(passing.search(((swapped, swapped), swapped)))
        self.assertIsNone(passing.search((f, f)))
        for _ in range(3):
            t = (((f, f), f), (0,))
            p = passing.search(t)
            self.assertEqual(p["actions"], 19)
            self.assertEqual(survey.check("head", blc.encode(t), p), "diverge")
            f = (((0,), f[0]),)

    def test_recurrence(self):
        f = (passing.F,)
        p, box = passing.passed, passing.box
        c = p(f) + f
        e = p(c) + box(f)
        a, r, w, s = c, (), c + box(e), e
        self.assertIsNone(passing.invariant(box(f) + w))
        self.assertIsNone(passing.invariant(c + box(p(box(f)))))
        # Direct symbolic evaluation, recording every F call in order.
        expected = [f, p(f), c, p(c), e]
        for _ in range(6):
            self.assertIsNotNone(passing.invariant(w))
            x = s + p(w)
            y = s + x + box(a)
            expected.extend([w, x, y])
            a, r, w, s = w, s, r + w + box(y), s + y
        expected.append(w)

        class Done(Exception):
            pass

        def act(v, z):
            for letter in reversed(v):
                if letter == passing.F:
                    self.assertEqual(z, expected.pop(0))
                    if not expected:
                        raise Done
                    z = act(z, p(z))
                elif letter[0] == "P":
                    z = act(z, box(letter[1]))
                else:
                    z = letter[1] + z
            return z

        with self.assertRaises(Done):
            act(act(f, f), f)


class IsolatedPeriod(unittest.TestCase):
    def test_last_weak_head(self):
        import deep_pump

        b = "01000101101010000110011000000001111100110110"
        p = deep_pump.prove(b)
        self.assertEqual((p["start"], p["steps"]), (79458, 115156))
        self.assertEqual(deep_pump.isolated(b, p), (4338, 2087))
        self.assertIsNone(deep_pump.replay(b, False, p["steps"] - 1))
        with self.assertRaises(ValueError):
            deep_pump.isolated(b, dict(p, steps=p["steps"] - 1))
        with self.assertRaises(ValueError):
            deep_pump.isolated(b, dict(p, growth=0))
