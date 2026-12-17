import unittest

from blc import parse
from head_normal import expose
from head_obligations import analyze, modulo, run_of_prefixes
from test_box_cycle import FORWARD
from test_turn_trees import RIGHT


class Obligations(unittest.TestCase):
    def test_modulo(self):
        report = analyze(parse(RIGHT))
        self.assertEqual(report["remaining"], [1])
        self.assertEqual(report["pieces"][1:],
                         [dict(steps=40, variables=75, binders=61, copies=[0]),
                          dict(steps=4, variables=11, binders=7, copies=[2, 2])])
        self.assertIsNone(report["prefix"])
        # Stopping only at the first argument expands both copies of the second.
        sig, args = expose((parse(RIGHT), ()), 117)
        self.assertEqual(modulo(args[2], sig.binders, args[:1], 84, 161),
                         dict(steps=84, variables=161, binders=129, copies=[2]))
        self.assertIsNone(modulo(args[2], sig.binders, args[:1], 83, 161))

    def test_run(self):
        sig, args = expose((parse(FORWARD), ()), 1002616)
        run = run_of_prefixes(sig, args, 5890, 81)
        self.assertEqual((run["copies"], run["steps"], run["binders"]), (81, 5796, 448))
        self.assertEqual(run["exit_head"], (8, 8, 0, 129084, 8))
        self.assertEqual(run["witness_child"], 2)
        self.assertEqual(run["witness_head"], (27, 86, 9, 1, 15))
        self.assertIsNone(run_of_prefixes(sig, args, 5890, 80))
        self.assertIsNone(run_of_prefixes(sig, args, 5804, 81))

    def test_rigid_levels(self):
        # A variable bound below the root differs from the earlier sibling.
        self.assertEqual(modulo(((0,), ()), 1, [1], 0, 1),
                         dict(steps=0, variables=1, binders=1, copies=[0]))
        self.assertIsNone(analyze(parse(RIGHT), fuel=116))
