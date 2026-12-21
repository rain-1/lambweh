"""Small independent census, restart and transfer checks for report 130."""

import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import blc
import chunk_scan
import sweep_check
import sweep_extra_times
import sweep_finish


class Sweep(unittest.TestCase):
    def test_large_time(self):
        t = blc.parse("0100010110100000100001011000000111001110011101010")
        proof = sweep_extra_times.digits.certify(t)
        self.assertEqual(proof["digits"], 2295533577842)
        sweep_extra_times.check_large(t, proof)
        with self.assertRaises(ValueError):
            sweep_extra_times.check_large(t, dict(proof, last20="0" * 20))
        with self.assertRaises(ValueError):
            sweep_extra_times.check_large(t, dict(proof, upper=proof["lower"]))

    def test_partition(self):
        for n in range(4, 23):
            prefixes = {w: c for c, w in chunk_scan.prefixes(n)}
            for t in blc.generate("bits", n):
                b = blc.encode(t)
                matches = [b[:i] for i in range(len(b) + 1) if b[:i] in prefixes]
                self.assertEqual(len(matches), 1)
                prefixes[matches[0]] -= 1
            self.assertFalse(any(prefixes.values()))
        for n in range(45, 51):
            plan = chunk_scan.chunks(n, 128)
            self.assertEqual(sum(m for m, _ in plan), blc.count("bits", n))

    def test_restart(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp)
            work = path / "work"
            results = path / "results"

            def run(*cmd, **kw):
                return subprocess.run(cmd, check=True, capture_output=True, **kw)

            def tool(name, *args):
                run(sys.executable, name + ".py", *args)

            scan = ("chunk_scan", "32", work, "--parts", "16", "-j", "2")
            tool(*scan, "--only", "1", "8")
            stamp = (work / "0001" / "stats.json").stat().st_mtime_ns
            tool(*scan)
            self.assertEqual(stamp, (work / "0001" / "stats.json").stat().st_mtime_ns)
            run("g++", "-O3", "-std=c++17", "-fopenmp", "census.cc", "-o", path / "ref")
            env = dict(os.environ, OMP_NUM_THREADS="1")
            raw = run(path / "ref", "32", env=env).stdout
            for name in ("raw", "head", "full"):
                expected = raw
                if name != "raw":
                    flags = ["--head"] if name == "head" else []
                    expected = run(
                        work / "filter", "32", *flags, input=raw, env=env
                    ).stdout
                actual = b"".join(p.read_bytes() for p in work.glob("0???/" + name))
                self.assertEqual(
                    sorted(actual.splitlines()), sorted(expected.splitlines())
                )
            tool("sweep_goals", "32", work, "--parts", "16")
            tool("sweep_prove", work, "head", "full")
            tool("sweep_finish", work, "head", "full")
            tool("sweep_archive", "32", work, results, "--parts", "16")
            sweep_check.check(32, results, 1)
            data = json.loads((results / "summary32.json").read_text())
            self.assertEqual((data["total"], data["open_rows"]), (978447, 0))
            (work / "0001" / "raw").write_text("wrong\n")
            with self.assertRaises(subprocess.CalledProcessError):
                tool(*scan, "--only", "1")

    def test_flow(self):
        # Programs with the same cyclic operand, differing on demand.
        d = "00011010"
        omega = "01" + d + d
        cases = [omega, "00" + omega, "01" + "000010" + omega, d]
        with tempfile.TemporaryDirectory() as temp:
            exe = Path(temp) / "flow"
            subprocess.run(
                ["g++", "-std=c++17", "-O2", "sweep_flow.cc", "-o", exe], check=True
            )
            for mode in ("head", "full"):
                rows = sweep_finish.finish((exe, mode, cases))
                self.assertEqual(rows[0][1], "diverge")
                self.assertTrue(rows[0][2].startswith("deeper"))
                self.assertEqual(rows[1][1] == "diverge", mode == "full")
                self.assertTrue(all(v != "diverge" for b, v, r in rows[2:]))
