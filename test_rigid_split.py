import json
from pathlib import Path
import unittest

from blc import parse, encode
from head_normal import signature
from nonerasing import nonerasing
import rigid_copies as rc
import rigid_split as rs
from test_box_cycle import FORWARD, REVERSE


class RigidSplit(unittest.TestCase):
    def test_extraction(self):
        term = parse(FORWARD)
        parts = rs.split(term, range(1, 8))
        self.assertEqual([len(a["code"]) for a in parts.values()],
                         [1257, 2281, 2739, 2969, 124, 44, 30])
        self.assertEqual([a["coverage"] for a in parts.values()], [0, 3, 0, 10, 11, 5, 2])
        for i, part in parts.items():
            self.assertEqual((part["top"], part["earlier"]), (14, i-1))
            self.assertEqual(part["cuts"], (1, 2 if i > 1 else 0))
        path = Path(__file__).parent / "results" / "split44.json"
        self.assertEqual(json.loads(json.dumps(parts[5])), json.loads(path.read_text()))

        # The seventh argument gives an independent check against note 57.
        code = rc.inspect(term, 1000)[1]
        self.assertEqual(rc.statistics(parts[7]["code"]), rc.statistics(code))

    def test_export(self):
        path = Path(__file__).parent / "results" / "split44.json"
        t = rs.program(json.loads(path.read_text()))
        self.assertTrue(nonerasing(t))
        self.assertEqual(parse(encode(t)), t)
        self.assertEqual(len(encode(t)), 5123)
        self.assertEqual(encode(t), path.with_suffix(".blc").read_text().strip())
        self.assertEqual(signature(t), (0, 155, 8, 2, 1))

    def test_invalid(self):
        self.assertIsNone(rs.split(parse(REVERSE)))
        with self.assertRaises(ValueError):
            rs.decode(["14 4 11 1 2 4", "4 2"])
