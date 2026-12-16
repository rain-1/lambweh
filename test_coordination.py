"""Test the census boundary between Lambweh and Limb without requiring Lean."""

import contextlib
import io
import json
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

import beta_types
import compare43
import survey
import verify_joint43 as joint
from blc import encode


class Coordination(unittest.TestCase):
    def test_beta_only(self):
        d = ((0, 0),)
        self.assertFalse(beta_types.typable(d))
        self.assertIsNone(beta_types.search((d, d)))
        self.assertTrue(beta_types.typable((((1, 0),),)))
        t = (((0,),), (d, d))
        p = beta_types.search(t)
        self.assertEqual(p["passes"], 1)
        self.assertEqual(survey.check("full", encode(t), p), "halt")
        with self.assertRaises(ValueError):
            survey.check("full", encode(t), dict(p, passes=0))

    def test_lambweh(self):
        rows = joint.ledger(joint.open_inputs())
        packet = json.loads((joint.ROOT / "lambweh43-frontier.json").read_text())
        self.assertEqual(joint.local_packet(rows), packet)
        self.assertEqual(
            joint.replay_packet(packet, rows), {"normal": 4, "divergent": 7}
        )
        with self.assertRaises(ValueError):
            joint.replay_packet(packet[:-1], rows)
        packet[0]["proof"]["sites"] += 1
        with self.assertRaises(ValueError):
            joint.replay_packet(packet, rows)

    def test_limb_inventory(self):
        todo = joint.open_inputs()
        f = joint.ROOT / "limb43-frontier.certs"
        verified = joint.inventory(f, todo)
        self.assertEqual(len(verified), 21)
        self.assertEqual(
            sorted(compare43.encode(i) for i in todo - verified.keys()),
            (joint.ROOT / "joint43-open.txt").read_text().splitlines(),
        )
        with TemporaryDirectory() as tmp:
            p = Path(tmp) / "bad.certs"
            b = compare43.encode(next(iter(todo)))
            for s in [
                f"BN {b} -",
                f"B {b} 0 1\nB {b} 0 1",
                f"X {b} 0",
                f"B {b[1:]} 0 1",
                "B 0010 0 1",
            ]:
                p.write_text(s)
                with self.assertRaises(ValueError):
                    joint.inventory(p, todo)

    def test_compare(self):
        inputs = sorted(joint.open_inputs())[:3]
        a, b, c = inputs
        with TemporaryDirectory() as tmp:
            out = Path(tmp)
            path = out / "data"
            path.write_text("T one\nT two\nB " + compare43.encode(a) + " 0 1\n")
            kept = out / "kept"
            self.assertEqual(compare43.extract(path, {a}, kept), {a: "B"})
            self.assertEqual(
                kept.read_text().splitlines(),
                ["T two", "B " + compare43.encode(a) + " 0 0"],
            )
            # A definitive contradiction must fail even if total counts agree.
            with (
                contextlib.redirect_stdout(io.StringIO()),
                self.assertRaisesRegex(ValueError, "contradictory"),
            ):
                compare43.compare(({b}, {c}, {}), ({a}, {c}), path, out)
