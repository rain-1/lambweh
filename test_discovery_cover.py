import tempfile
import unittest
from pathlib import Path

import blc
import discovery as d
import discovery_bench
import discovery_cover as cover
import lazy_flow


class Coverage(unittest.TestCase):
    def test_ties(self):
        scores = {"a": 3, "b": 5, "c": 6, "d": 1}
        self.assertEqual(list(cover.includes(scores)), [("d", "a"), ("d", "b")])
        self.assertEqual(
            list(cover.frontier(scores))[-1],
            (2, 3, [("a", "b"), ("a", "c"), ("b", "c"), ("c", "d")]),
        )
        self.assertEqual(list(cover.frontier({"zero": 0})), [(0, 0, [()])])

    def test_saved_panel(self):
        rows = cover.checked(d.BASE)
        self.assertEqual(len(rows), 1808)
        scores = cover.masks(rows)
        self.assertEqual(
            list(cover.includes(scores)), [("flow", "lazy"), ("ctl", "lazy")]
        )
        frontier = list(cover.frontier(scores))
        self.assertEqual(
            [n for _, n, _ in frontier], [0, 789, 1171, 1237, 1273, 1298, 1307, 1314]
        )
        self.assertEqual(
            frontier[-1][2],
            [("direct", "shared", "iter", "probe", "index", "pairs", "lazy")],
        )
        self.assertEqual(sum(r["only"] == "pairs" for r in rows), 25)
        self.assertEqual(sum(r["lazy"] == "skip" for r in rows), 35)

    def test_inclusion_breaks(self):
        bits = "01000101101010000001011010000110110"
        result = discovery_bench.run_one("flow", bits, blc.parse(bits), False)
        self.assertEqual(result, ("diverge", 125))
        with tempfile.TemporaryDirectory() as tmp:
            exe = Path(tmp) / "lazy"
            lazy_flow.build(exe)

            def hits(policies):
                return lazy_flow.batch((exe, "head", policies, 13000, [bits]))

            self.assertEqual(hits(lazy_flow.POLICIES), [])
            self.assertEqual(hits([2]), [("head", bits, 2, 134)])
