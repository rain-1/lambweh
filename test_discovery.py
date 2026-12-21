"""Audit the published panel, grade abstentions, and check the unusual identity."""

import unittest
from collections import Counter

import blc
import discovery as d
import discovery_bench as bench
import lookup
import normal_size

IDENTITY = "00010001101000010110110000101110001110110"


class Discovery(unittest.TestCase):
    def test_identity(self):
        for n in range(12):
            num = "0000" + "01110" * n + "10"
            app = blc.parse("01" + IDENTITY + num)
            size, t = normal_size.trees(app, witness_bits=100)
            self.assertEqual(t, blc.parse(num))
            self.assertEqual(size, normal_size.stack(app))
            self.assertEqual(size.steps, 9 if n == 0 else 10 + 2 * n)
        with lookup.Index(church=None) as db:
            self.assertEqual(db.lookup(IDENTITY)["full"], "diverge")

    def test_atlas(self):
        rows = d.read(d.BASE / "atlas.csv")
        for r in rows:
            self.assertEqual(len(r["input"]), len(r["source"]))
            self.assertIn(
                sum(a != b for a, b in zip(r["source"], r["input"], strict=True)),
                (0, 2),
            )
        words = {
            r["input"]: r for r in rows if r["flips"] and r["group"].startswith("rank-")
        }
        self.assertEqual(len(words), 1481)
        self.assertEqual(
            [
                b
                for b, r in words.items()
                if r["full"] == "diverge" and r["always"] == "yes"
            ],
            [IDENTITY],
        )
        self.assertEqual(
            Counter(r["always"] for r in words.values()), {"yes": 212, "no": 1269}
        )

    def test_panel(self):
        tasks = d.read(d.BASE / "tasks.csv")
        refs = d.read(d.BASE / "reference.csv")
        self.assertEqual(len(tasks), 2094)
        self.assertEqual(len({(r["input"], r["mode"]) for r in tasks}), len(tasks))
        for t, r in zip(tasks, refs, strict=True):
            self.assertEqual(set(t), {"input", "mode", "id"})
            self.assertEqual(t, {k: r[k] for k in t})
            self.assertEqual(blc.encode(blc.parse(t["input"])), t["input"])
        attempts = d.read(d.BASE / "attempts.csv")
        expected = d.read(d.BASE / "matrix.csv")
        self.assertEqual(len(attempts), 9 * len(tasks))
        for row, ref in zip(bench.matrix(refs, attempts), expected, strict=True):
            self.assertEqual({k: str(v) for k, v in row.items()}, ref)
        with self.assertRaises(ValueError):
            list(bench.matrix(refs, attempts[:-1]))
        with self.assertRaises(ValueError):
            list(bench.matrix(refs, attempts + attempts[:1]))

    def test_score(self):
        refs = [
            {"id": i, "reference": v}
            for i, v in enumerate(["halt", "diverge", "unknown", "halt"])
        ]
        answers = [{"id": i, "answer": "halt"} for i in range(3)]
        self.assertEqual(
            bench.score(refs, answers),
            {"halt": 1, "conflicts": 1, "proposed": 1, "unanswered": 1},
        )
        with self.assertRaises(ValueError):
            bench.score(refs, answers + answers)
        with self.assertRaises(ValueError):
            bench.score(refs, [{"id": 0, "answer": "maybe"}])
