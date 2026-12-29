import csv
import json
import unittest
from pathlib import Path

from blc import generate, parse
from reachable import search
from reachable_audit import F, PANEL, audit
from reachable_closure import discover
from test_weighted_size import step


class FiniteTable(unittest.TestCase):
    def test_returned_basis(self):
        good, bad = discover(F)
        self.assertEqual(set(good), {0, (0, 0), ((0, 0), 0)})
        self.assertEqual(bad, json.loads(PANEL.read_text()))
        self.assertEqual(good[0].bits, 31)
        self.assertEqual(good[0, 0].bits, 189)
        self.assertEqual(len(str(good[(0, 0), 0].bits)), 96)

    def test_unknown_and_rejection(self):
        self.assertIsNone(discover(F, cap=2))
        self.assertIsNone(discover(parse("0010"), cap=3))
        with self.assertRaises(ValueError):
            discover(parse("0000110"))
        with self.assertRaises(ValueError):
            discover(0)

    def test_independent_mutations(self):
        for bits, cert in json.loads(PANEL.read_text()).items():
            cert["steps"][-1][1] = 0
            with self.assertRaises(ValueError):
                audit(bits, cert)

    def test_controls(self):
        hits = 0
        for n in range(4, 23):
            for term in generate("bits", n):
                u = term
                for _ in range(80):
                    v = step(u)
                    if v is None:
                        self.assertIsNone(search(term))
                        hits += 1
                        break
                    u = v
        self.assertEqual(hits, 6060)
        path = Path(__file__).parent / "results" / "halting" / "normal.csv"
        with path.open() as f:
            rows = list(csv.DictReader(f))
        self.assertEqual(len(rows), 177)
        for row in rows:
            self.assertIsNone(search(parse(row["input"])))


if __name__ == "__main__":
    unittest.main()
