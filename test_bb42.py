"""Independent small-term checks and selected public holdout regressions."""

import json
import unittest

import bb42
from blc import encode, generate, parse
from normal_size import Size, closures, trees
from refine import beta


def step(t):
    if isinstance(t, int):
        return None
    if len(t) == 2 and isinstance(t[0], tuple) and len(t[0]) == 1:
        return beta(t[0][0], t[1])
    for i, x in enumerate(t):
        y = step(x)
        if y is not None:
            return t[:i] + (y,) + t[i + 1 :]
    return None


class FullTests(unittest.TestCase):
    def test_small(self):
        for n in range(4, 22):
            for t in generate("bits", n):
                u = t
                for k in range(200):
                    v = step(u)
                    if v is None:
                        want = Size(len(encode(u)), k)
                        self.assertEqual(trees(t), want)
                        self.assertEqual(closures(t), want)
                        try:
                            b = bb42.neutral.calculate(t)[0]
                        except (RecursionError, OverflowError):
                            continue
                        self.assertEqual(b, want.bits)
                        self.assertEqual(bb42.sample_size.check(t), b)
                        break
                    u = v

    def test_named(self):
        self.assertEqual(
            bb42.source_term(r"\a. \b. a b", True), bb42.source_term(r"\\2 1")
        )
        self.assertRaises(ValueError, bb42.source_term, r"\2")

    def test_shift(self):
        # A free occurrence moves under another binder, a bound one does not.
        t = bb42.source_term(r"\(\(\2)) (1 (\1))")
        self.assertEqual(
            bb42.normal(t, extra=True)["size"],
            len(encode(bb42.source_term(r"\\2 (\1)"))),
        )

    def test_ignored(self):
        d = ((0, 0),)
        for f in [trees, closures]:
            self.assertEqual(f((((0,),), (d, d))), Size(4, 1))

    def test_comparisons(self):
        for bits, size, cost in [
            ("000100010101101010110000001110011100110110", 4186155666, 113299035),
            ("01000101101010000001011100111001110100010", 4, 19945032665873),
        ]:
            r = bb42.normal(parse(bits), extra=True)
            self.assertEqual((r["size"], r["normal_order_steps"]), (size, cost))

    def test_sample(self):
        cases = {r["id"]: r for r in json.loads(bb42.DATA.read_text())["cases"]}
        for i in (74, 85, 86, 123, 131, 141, 214, 239, 251, 307, 310):
            r = cases[i]
            bb42.verify(r["bits"], r["proof"])
        for i in [85, 239]:
            r = cases[i]
            self.assertRaises(
                ValueError,
                bb42.verify,
                r["bits"],
                dict(r["proof"], **({"steps": 0} if i == 85 else {"size": 0})),
            )
