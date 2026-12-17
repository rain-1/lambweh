import json
import random
from pathlib import Path
import unittest

from blc import parse
import fragile
import rigid_copies as rc
from test_box_cycle import FORWARD
from word_counts import count_trees, census, marked, prices


class WordCounts(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.results = Path(__file__).parent / "results"
        part = json.loads((cls.results / "split44.json").read_text())
        cls.goal = fragile.source(part)

    def test_census(self):
        rows = census(self.goal)
        self.assertEqual(rows, json.loads((self.results / "cuts44.json").read_text()))
        best = max(rows, key=lambda r: r["free"])
        self.assertEqual(best["path"], "22111")
        self.assertGreater(best["free"] - 1, 3 * 10**174)
        self.assertEqual(prices(parse(FORWARD)), (445587, 86))
        depths = marked(part=json.loads((self.results / "split44.json").read_text()))
        self.assertEqual(depths, json.loads((self.results / "marked44.json").read_text()))
        self.assertGreater(depths["22111"], 2**581)

    def test_marked_paths(self):
        rng = random.Random(65)

        def make(n):
            if n < 2 or not rng.randrange(6):
                return rng.choice([0, 1, 1, 3, 3])
            if rng.randrange(2):
                m = rng.randrange(1, n)
                return ("@", make(m), make(n-m))
            return (rng.choice(["H", "B"]), make(n-1))

        samples, expected = [], []
        for _ in range(2400):
            t = make(12)
            code = fragile.graph(t)["code"]
            if not code:
                continue
            try:
                root, order = rc.graph(code, 1200)
            except OverflowError:
                continue
            height = {}
            for i, (head, children) in order.items():
                height[i] = (head == rc.Y) + max((height[x] for x in children), default=0)
            samples.append(t)
            expected.append(height[root])
        self.assertGreater(len(samples), 1500)
        self.assertEqual(count_trees(samples, paths=True), expected)

    def test_exact(self):
        # Check both weights independently by expanding head obligations.
        # Use K for rigid leaves so they remain distinct from new binders.
        selected = {4, 9, 10, 13, 17, 19, 20, 24, 29}
        cuts = [t for i, (_, _, t) in enumerate(fragile.cuts(self.goal)) if i in selected]
        answers = []
        for t in cuts:
            code = tuple((op, *(rc.K if x == rc.X else x for x in xs))
                         for op, *xs in fragile.graph(t)["code"])
            bound, rigid, *_ = rc.statistics(code)
            answers.append((rigid, rigid + bound))
        for weight in [0, 1]:
            exact = [row[weight] for row in answers]
            self.assertEqual(count_trees(cuts, bound_weight=weight, precision=None),
                             [(n, 0) for n in exact])
            for up in (True, False):
                pairs = count_trees(cuts, bound_weight=weight, precision=8, up=up)
                for (m, e), n in zip(pairs, exact):
                    self.assertTrue((m << e) >= n if up else (m << e) <= n)
