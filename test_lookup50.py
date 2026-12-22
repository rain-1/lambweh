"""Exercise the optional extension after running build_lookup50.py."""

import csv
import json
import random
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import blc
import lookup
import lookup50
import lookup_bench
import normal_size

WRAPPER = "0100011010000001011100001111001011110001101010"
MYSTERY = "01000110100001100110000111000000111100111010"
CLOCK = "0101000110100001011000000111001110011101010000010"


@unittest.skipUnless(lookup50.DATABASE.is_file(), "run build_lookup50.py first")
class Extended(unittest.TestCase):
    def test_unbounded(self):
        field = "first_domain_width_lower_if_typable"
        b = "01000110100001100000010101011110100011001111011010"
        with lookup.Index(through50=True) as db:
            self.assertEqual(db.lookup(MYSTERY)[field], 4)
            self.assertEqual(db.lookup(MYSTERY)["full"], "unknown")
            self.assertEqual(db.lookup(b)["full"], "diverge")
        with lookup.Index(through50=True, unbounded=False) as old:
            self.assertNotIn(field, old.lookup(MYSTERY))
            self.assertEqual(old.lookup(b)["full"], "unknown")

    def test_width(self):
        b = "010001101000000110010110100101110110000111000110"
        with lookup.Index(through50=True) as db:
            self.assertEqual(db.lookup(b)["full"], "diverge")
        with lookup.Index(through50=True, width=False) as old:
            self.assertEqual(old.lookup(b)["full"], "unknown")

    def test_halting_snapshot(self):
        b = "01000101100000010110011100110110001101000011010"
        with lookup.Index(through50=True) as db:
            row = db.lookup(b)
            self.assertEqual(row["full"], "halt")
            self.assertEqual(row["normal_order_steps"], 268041805961091197)
            self.assertEqual(row["nf_bits"], 10)
        with lookup.Index(through50=True, halting=False) as old:
            self.assertEqual(old.lookup(b)["full"], "unknown")

    def test_isolation(self):
        with lookup.Index(through50=True, swarm=None) as now, lookup.Index() as old:
            self.assertEqual(old.lookup(WRAPPER)["full"], "unknown")
            self.assertEqual(now.lookup(WRAPPER)["full"], "diverge")
            self.assertEqual(now.lookup(WRAPPER)["head_steps"], 2)
            for b in ["0010", MYSTERY, "00" * 24 + "0010"]:
                self.assertEqual(now.lookup(b), old.lookup(b))
            for n in (46, 48, 50):
                b = "00" * ((n - 44) // 2) + MYSTERY
                self.assertEqual(now.lookup(b)["full"], "unknown")
            for bad in ["10" * 23, "00" * 24, CLOCK + "0", " " + CLOCK]:
                with self.assertRaises(ValueError):
                    now.lookup(bad)
            with self.assertRaises(ValueError):
                now.sweep.residual(45, 0, 0)

    def test_measures(self):
        rng = random.Random(67)
        with lookup.Index(through50=True, swarm=None) as db:
            measured = 0
            for n in range(45, 51):
                for _ in range(125):
                    b = lookup_bench.unrank(n, rng.randrange(blc.count("bits", n)))
                    row = db.lookup(b)
                    if "normal_order_steps" not in row:
                        continue
                    measured += 1
                    self.assertEqual((row["head"], row["full"]), ("halt", "halt"))
                    self.assertEqual(
                        normal_size.trees(blc.parse(b)),
                        (row["nf_bits"], row["normal_order_steps"]),
                    )
                    h = blc.run(blc.parse(b), limit=200)
                    self.assertEqual((h.status, h.steps), ("halt", row["head_steps"]))
            self.assertGreater(measured, 700)

    def test_timing_panels(self):
        with lookup.Index(through50=True, swarm=None) as db:
            self.assertEqual(db.lookup(CLOCK)["head_clock"]["digits"], 2295533577842)
            for b in db.sweep.clocks:
                self.assertEqual(db.lookup(b)["head"], "halt")

    def test_overlay(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "decisions.csv"
            b = "00" + MYSTERY
            path.write_text(
                f"input,mode,verdict,method\n{b},full,diverge,mock\n{WRAPPER},full,halt,bad\n"
            )
            with lookup.Index(through50=True, swarm=path) as db:
                self.assertEqual(db.lookup(b)["full"], "diverge")
                with self.assertRaises(ValueError):
                    db.lookup(WRAPPER)

    def test_endpoints(self):
        with lookup.Index(through50=True, swarm=None) as db:
            for n in range(45, 51):
                path = lookup.ROOT / f"results/thin/remaining{n}.csv"
                with path.open() as f:
                    rows = list(csv.DictReader(f))
                for row in [rows[0], rows[-1]]:
                    got = db.lookup(row["input"])
                    self.assertEqual(
                        (got["head"], got["full"]), (row["head"], row["full"])
                    )

    def test_stdin(self):
        output = subprocess.check_output(
            [sys.executable, "lookup.py", "--stdin", "--through50"],
            input=f"0010\n{WRAPPER}\n",
            text=True,
        )
        a, b = map(json.loads, output.splitlines())
        self.assertEqual(a["bits"], "0010")
        self.assertEqual((b["bits"], b["full"]), (WRAPPER, "diverge"))
