import unittest

import forced_size as fs
from blc import parse
from box_cycle import A, B, HOLE
from test_box_cycle import FORWARD, REVERSE
from test_turn_trees import LEFT, RIGHT


class ForcedSize(unittest.TestCase):
    def test_round_down(self):
        for k in range(0, 100, 3):
            numbers = [(0, 1), (k, 2**24 - 1), (k // 2, 2**23 + 1)]
            exact = sum(m << e for e, m in numbers)
            e, m = fs.lower_sum(numbers)
            self.assertLess(m, 2**24)
            self.assertLessEqual(m << e, exact)
            self.assertGreaterEqual(m, 2**23)

    def test_middle(self):
        m = fs.RigidCounts()
        i = m.box((A, HOLE, B, A, A, HOLE, B))
        self.assertEqual(m.words[i], (A, HOLE, B))
        self.assertEqual(m.todo, [(A, A)])
        self.assertEqual(m.count((i, i, HOLE)), (0, 3))

    def test_prefixes(self):
        for b, expected in [(LEFT, 363), (RIGHT, 222), (FORWARD, 499)]:
            out = fs.bound(parse(b), 1000, 1000)
            self.assertEqual(out["floor_log2_lower_bound"], expected)
        self.assertIsNone(fs.bound(parse(REVERSE), 100, 100))

    def test_tree_estimate(self):
        import turn_trees
        # Check the local inequality with exact variable counts.
        for kind, base in [("left", 11), ("right", 12)]:
            m = turn_trees.Machine(kind)
            m.enter()
            values = []

            def estimate():
                while len(values) < len(m.nodes):
                    c, u, v = m.nodes[len(values)]
                    if not m.clean[len(values)]:
                        values.append(None)
                    elif c == "A":
                        values.append(base)
                    elif c == "S":
                        values.append(values[u] + 3 * values[v])
                    else:
                        values.append(values[u] + (3 if c == "D" else 9))
                return [values[i] - 1 for i in m.pending[-1:] + [m.x, m.y]]

            for _ in range(1000):
                before = estimate()
                push = m.nodes[m.x][0] == "S"
                m.step()
                after = estimate()
                self.assertTrue(all(x >= 10 for x in after))
                if push:
                    self.assertGreaterEqual(after[0] + 3 * after[1] + 9 * after[2],
                                            before[-2] + 3 * before[-1])
                else:
                    self.assertGreaterEqual(after[-1], before[-2] + 3 * before[-1])
