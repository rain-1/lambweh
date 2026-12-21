"""Checks for the 45-bit induction, colour search and frontier updates."""

import tempfile
import unittest
from pathlib import Path

import blc
import lazy_flow
import swarm
import tower_feedback as tf

HOLDOUT = "010001100110100000000111100101111010011110110"
F = blc.parse(HOLDOUT)[1]
I = (0,)


class Feedback(unittest.TestCase):
    def test_exact(self):
        t = blc.parse(HOLDOUT)
        self.assertTrue(tf.law(F))
        self.assertEqual(tf.search(t), (1, 0))
        result = blc.run(t)
        self.assertEqual((result.status, result.steps), ("halt", 2))

    def test_family(self):
        p = 1
        for n in range(6):
            f = ((((2, ((2, 0), (2, p))),),),)
            self.assertTrue(tf.law(f))
            x = f
            for i in range(4):
                self.assertEqual(tf.search((f, (f, x))), (0, i))
                x = ((f, x), I)
            p = (2, p)

    def test_controls(self):
        self.assertFalse(tf.law(((((2, ((2, 1), (2, 0))),),),)))
        self.assertFalse(tf.law(((((2, ((2, 0), (2, (1, 0)))),),),)))
        self.assertIsNone(tf.search(((I,), (F, (F, F)))))
        self.assertIsNone(tf.search((F, (F, I))))


class Colour(unittest.TestCase):
    def test_replay(self):
        b = "010001011010001100000010111010010111000111010"
        with tempfile.TemporaryDirectory() as temp:
            exe = Path(temp) / "colour"
            swarm.build(exe)
            harder = "0100011010000110011000000001111100101111010110"
            self.assertEqual(
                lazy_flow.batch((exe, "full", [2167], 15000, [harder])),
                [("full", harder, 2167, 4863)],
            )
            controls = ["0010", "000010", "0100100010"]
            hits = lazy_flow.batch((exe, "full", [1266], 5000, [b, *controls]))
            self.assertEqual(hits, [("full", b, 1266, 204)])
            self.assertEqual(
                lazy_flow.batch((exe, "head", [1266], 5000, [b, *controls])), []
            )

    def test_update(self):
        r = {
            "head": "halt",
            "full": "unknown",
            "head_goal": "",
            "full_goal": HOLDOUT,
            "input": HOLDOUT,
        }
        answers = []
        self.assertEqual(
            swarm.fill([r], {("full", HOLDOUT): ("diverge", "feedback")}, {}, answers),
            [],
        )
        self.assertEqual(answers, [(HOLDOUT, "full", "diverge", "feedback")])


if __name__ == "__main__":
    unittest.main()
