"""Lightweight regression checks. Full Lean replay is in runtime49.py."""
import unittest
from unittest.mock import patch
import subprocess

import runtime49 as r
from shadow49 import prune


class JoinTests(unittest.TestCase):
    def test_positions(self):
        raw = b"T definition\nBIx 0 A proof\nBDem B 99\n"
        self.assertEqual(r.inspect(raw, {"A", "B"}),
                         {"A": ("diverge", "BIx", 2), "B": ("halt", "BDem", 3)})

    def test_fail_closed(self):
        for raw in (b"B B\n", b"B A\nBW A\n", b"unrecognized A\n", b"T data\n",
                    b"BDem A 100000000\n", b"BEndo A A S union\n"):
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                r.inspect(raw, {"A"})

    def test_conflict(self):
        self.assertEqual(r.merge("unknown", "unknown"), "unknown")
        self.assertEqual(r.merge("diverge", ""), "diverge")
        with self.assertRaises(ValueError):
            r.merge("halt", "diverge")

    def test_wrong_verifier_total(self):
        result = subprocess.CompletedProcess([], 0, stdout="Lean 4.37.0 verified: 1 non-normalizing BLC terms")
        with patch.object(r.subprocess, "run", return_value=result), self.assertRaises(ValueError):
            r.verify("fast", r.roster(), "verifier")

    def test_external_only(self):
        self.assertEqual(prune(((0, (1, 0)),)), ((0, 1),))
        self.assertEqual(prune((((1, 0), 0),)), (1,))
        self.assertEqual(prune(((0, 0),)), ((0, 0),))

    def test_survival(self):
        from survival49 import detect, match
        from induction import apply

        def family(s):
            const = s
            for _ in range(s):
                const = (const,)
            repeat = ((1, (1, (1, 0))),)
            return ((apply(1, [const, 1, (0, repeat), 0]),),)

        f = family(2)
        self.assertEqual(detect(r.blc.encode((f, f))), (0, 2, 3, 2, 3))
        self.assertIsNone(match(family(3)))
        self.assertEqual(detect("0100011010000001010111000110110011000011100111010"),
                         (1, 1, 2, 2, 2))

    def test_panel(self):
        panel = r.roster()
        rows = r.rows(r.HERE / "ledger.csv")
        self.assertEqual(list(panel), [x["input"] for x in rows])
        self.assertEqual([x for x in rows if x["full"] == "unknown"],
                         r.rows(r.HERE / "remaining.csv"))
        for x in rows:
            if x["full"] == "halt":
                self.assertEqual(x["head"], "halt")
            if x["head"] == "diverge":
                self.assertEqual(x["full"], "diverge")
        self.assertEqual({x["input"] for x in rows if "BDem" in x["direct"]},
                         {x["input"] for x in r.rows(r.HERE / "readback.csv")})


if __name__ == "__main__":
    unittest.main()
