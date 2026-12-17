import unittest

import box_cycle as bc
import survey
from blc import encode, parse

REVERSE = "01000110100001100110000111000000111001111010"
FORWARD = "01000110100001100110000111000000111100111010"


class BoxCycle(unittest.TestCase):
    def test_witness(self):
        t = parse(REVERSE)
        proof = bc.search(t)
        self.assertEqual(bc.family(t), ("reverse", [1, 1, 1]))
        self.assertEqual(survey.check("full", REVERSE, proof), "diverge")
        self.assertEqual((proof["depth"], proof["start"], len(proof["path"])), (8, 53, 71))
        with self.assertRaises(ValueError):
            survey.check("head", REVERSE, proof)
        m = bc.Projection("reverse")
        w, visited = m.example(), []
        for i in proof["path"]:
            visited.append(w)
            w = m.successors(w, 8)[i]
        self.assertEqual(w, visited[53])
        self.assertEqual(sum(v.count(bc.A) for v in visited[53:]), 8)
        self.assertEqual(m.weight(w), 451)

    def test_reject(self):
        t = parse(REVERSE)
        proof = bc.search(t)
        for changed in (dict(start=52), dict(path=proof["path"][:-1]), dict(depth=7),
                        dict(path=[-1] * 71), dict(kind="forward"), dict(laws=[1, 2, 1])):
            self.assertFalse(bc.validate(t, dict(proof, **changed)))
        self.assertFalse(bc.validate(parse(FORWARD), proof))
        self.assertIsNone(bc.search(t, budget=1))
        self.assertIsNone(bc.search(parse(FORWARD)))
        self.assertIsNone(bc.search(parse("01000110100001100110000111000000111100110110")))

    def test_family(self):
        f = parse(REVERSE)[1]
        for _ in range(3):
            t = f, f
            p = bc.search(t)
            self.assertEqual(survey.check("full", encode(t), p), "diverge")
            f = (((0,), f[0]),)
        self.assertIsNone(bc.search((((0,),), t)))  # erasing

    def test_actions(self):
        for kind in ("reverse", "forward"):
            m = bc.Projection(kind)
            a, b, x = bc.A, bc.B, bc.HOLE
            u, v = (a, b), (x,)
            j, k = m.box(u), m.box(v)
            self.assertEqual(m.act((j,), v), u + v if kind == "forward" else v + u)
            self.assertEqual(m.act((a,), v), (k, k, m.box((k,)), b) if kind == "forward"
                             else (m.box((k,)), b, k, k))
            self.assertEqual(list(m.pieces((b, j, x, b, a, a, x))), [u, (a, a)])
            self.assertEqual(m.cut(m.box((a, j, b, j, a)), 1), m.box((a, x, a)))
