import unittest

from balance import reductions
from church_cost import TWO, D, H, J, S, certificate, fold
from induction import split
from profile_cost import profile
from retry import krivine
from strict import cycle
from stripes import family, halts, verify

I = (0,)


class Gems(unittest.TestCase):
    def test_blocks(self):
        self.assertEqual(len(list(verify())), 225)
        self.assertIsNone(cycle(((I,), (D, D))))
        for p in range(1, 16):
            for k in range(1, 16):
                self.assertEqual(cycle(family(p, k)) is None, halts(p, k), (p, k))

    def test_profile(self):
        self.assertEqual(sum(profile(family(1, 2)).values()), 125557300843682497)
        self.assertEqual(krivine(family(1, 1)), 665)

    def test_gaps(self):
        for term, n in [
            (((S, S), S), TWO.apply(TWO).apply(TWO)),
            ((H, S), fold([0], TWO)),
        ]:
            u = ((term, -1), -2)
            for gap in n.gaps:
                i, v = list(reductions(u, 10000))[-1]
                self.assertEqual(i, gap)
                head, args = split(v)
                if head == -2:
                    self.assertFalse(args)
                    break
                self.assertEqual(head, -1)
                (u,) = args
            else:
                self.fail("missing terminal variable")
            self.assertEqual(krivine((term, I)), n.partial)

    def test_double(self):
        r = certificate((D, J))
        self.assertEqual(r["steps"], 21222650120)
        n = (J, S)
        self.assertEqual(krivine((n, I)), r["partial"])
        self.assertEqual(
            krivine(((n, I), I), 300000, 5000000), r["overhead"] + r["value"]
        )

    def test_two_states(self):
        from affine import evaluate
        from two_states import cost
        from two_states import family as term

        for p in range(10):
            for k in range(10):
                t = term(p, k)
                h = cost(p, k)
                self.assertEqual(h, evaluate(t)["steps"])
                if h < 100000:
                    self.assertEqual(h, krivine(t))
        self.assertEqual(cost(1, 1), 121)
        self.assertEqual(cost(3, 0), 67641474)

    def test_split_replay(self):
        import csv
        import io

        from lengths import census
        from refine import refine
        from split_verify import finish, start
        from verify import verify

        row = refine(census(23, 2))
        data = io.StringIO()
        start(23, data)
        first, second = io.StringIO(), io.StringIO()
        verify(row, csv.writer(first))
        data.seek(0)
        finish(row, data, csv.writer(second))
        self.assertEqual(
            sorted(first.getvalue().splitlines()),
            sorted(second.getvalue().splitlines()[1:]),
        )
        with self.assertRaises(ValueError):
            finish(row, io.StringIO(""), csv.writer(second))

    def test_seven(self):
        import json
        from collections import Counter
        from pathlib import Path

        import deep_pump
        from resolve import solve, valid

        r = json.loads(Path("results/bits.jsonl").read_text().splitlines()[37])
        self.assertEqual(r["unknown"], [])
        counts = Counter()
        for bits, p in r["certificates"].items():
            if p["rule"] not in ("cascade", "triangular", "reserve", "deep_pump"):
                continue
            counts[p["rule"]] += 1
            self.assertTrue(valid(bits, p))
            self.assertFalse(valid(bits, {**p, "steps": p["steps"] + 1}))
            self.assertEqual(solve(bits, 1) or deep_pump.prove(bits), p)
        self.assertEqual(
            counts, {"cascade": 1, "triangular": 1, "reserve": 2, "deep_pump": 3}
        )

    def test_reserve_boundaries(self):
        from blc import encode
        from deep_pump import replay
        from reserve import profile, prove, triangular

        self.assertEqual(profile((None, (None,))), (0, 2))
        self.assertEqual(profile(((None,), None)), (1, 2))
        for t in [(D, I), ((I,), (D, D)), (H, S)]:
            s = encode(t)
            self.assertIsNone(replay(s, True))
            self.assertIsNone(replay(s))
            self.assertIsNone(triangular(s))
            self.assertIsNone(prove(s))
