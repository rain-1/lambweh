"""Cross-check the digit recurrence against raw symbolic beta reduction."""

import shutil
import subprocess
import tempfile
import unittest
from itertools import product
from pathlib import Path

from graph_digits import (
    Machine,
    Stats,
    arity,
    capacity,
    check_identities,
    check_packets,
    stats,
    stop,
    verify_patterns,
)
from graph_returns import block
from growth_graph import Graph


class DigitTests(unittest.TestCase):
    def test_local(self):
        self.assertTrue(check_identities())
        self.assertTrue(check_packets())

    def test_holdout_patterns(self):
        data = verify_patterns()
        self.assertEqual([r["tail_steps"] for r in data], [2, 4, 6, 8])
        self.assertEqual(
            [row[0] for row in data[-1]["pairs"]], ["02", "12", "03", "13"]
        )
        self.assertEqual(
            data[-1]["dependencies"][1], ["ab"] + ["abcdefghi"] * 6 + ["-"]
        )
        self.assertEqual(data[-1]["dependencies"][2], ["abcdefghi"] * 7 + ["-"])

    def test_words(self):
        for size in range(3):
            for digits in product("012345", repeat=size):
                w = "".join(digits)
                power = w.count("1") + 2 * w.count("3") + 4 * w.count("5")
                self.assertEqual(stats(w).heads, 3**power)
                if power > 5:
                    continue
                for r in {0, arity(w), capacity(w)}:
                    with self.subTest(w=w, r=r):
                        m = Graph()
                        p = Machine(m, 0)
                        xs = tuple(range(-2, -2 - r, -1))
                        x = p.app(p.word(w), -1, *xs)
                        ys = p.send(w, -1, xs)
                        self.assertEqual(len(ys), arity(w))
                        raw = block(m, x, len(p.outputs))
                        n, s = stop(m, raw[-1][-1][-1])
                        self.assertEqual(s, (-1, *ys))
                        self.assertEqual(
                            [(t,) for t in p.outputs], [s for _, _, s in raw]
                        )
                        measured = Stats(
                            len(raw),
                            n + sum(b for _, b, _ in raw),
                            sum(k - b for k, b, _ in raw),
                        )
                        self.assertEqual(measured, stats(w, r))

    def test_capacity(self):
        self.assertEqual(stats("5" * 40).heads, 3**160)
        with self.assertRaises(ValueError):
            stats("13", capacity("13") + 1)
        with self.assertRaises(ValueError):
            Machine(Graph(), 0).send("", -1, (0, 0))

    @unittest.skipUnless(shutil.which("g++"), "C++17 compiler required")
    def test_child_path(self):
        source = Path(__file__).with_name("digit_path.cc")
        with tempfile.TemporaryDirectory() as d:
            binary = Path(d) / "digit_path"
            subprocess.run(
                ["g++", "-std=c++17", "-O2", source, "-o", binary], check=True
            )
            out = subprocess.check_output([binary], text=True)
        self.assertIn("from original: 1479042", out)
        self.assertIn("Middle child covers all prefix obligations.", out)
        self.assertEqual(
            sum(int(line.split()[1]) for line in out.splitlines() if line[0].isdigit()),
            2187,
        )
