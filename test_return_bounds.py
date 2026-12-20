"""Cross-check full proofs, including erased loops and fresh variables."""

import csv
import json
import unittest

import blc
import return_bounds as rb
import swap_size as sw
from lookup import Index


def raw(term):
    """Count all occurrences by a normal-order traversal with no result caching."""
    todo = [(term, (), 0)]
    bits = nodes = 0
    while todo:
        t, env, d = todo.pop()
        stack = []
        while True:
            if type(t) == int:
                v = env[t]
                if type(v) == int:
                    nodes += 1 + len(stack)
                    bits += d - v + 1 + 2 * len(stack)
                    todo.extend((u, e, d) for u, e in stack)
                    break
                t, env = v
            elif len(t) == 2:
                stack.append((t[1], env))
                t = t[0]
            else:
                if stack:
                    env = (stack.pop(),) + env
                else:
                    bits += 2
                    nodes += 1
                    env = (d,) + env
                    d += 1
                t = t[0]
    return nodes, bits


class ReturnTests(unittest.TestCase):
    def test_records(self):
        ledger = json.loads((rb.DATA / "proofs.json").read_text())
        self.assertEqual(len(ledger), 29)
        with Index(church=None) as db:
            for p in ledger:
                n = len(p["input"])
                with (rb.ROOT / f"arguments/remaining{n}.csv").open() as f:
                    source = list(csv.DictReader(f))[p["row"] - 1]
                self.assertEqual(p["input"], source["input"])
                r = db.lookup(p["input"])
                self.assertEqual((r["head"], r["full"]), (source["head"], p["verdict"]))
                t = blc.parse(p["input"])
                program = getattr(rb, p["compiler"])(t)
                if p["rule"] == "bounds":
                    self.assertTrue(rb.nonerasing(t))
                    q = rb.analyze(program, p["depth"], strict=p["strict"])
                    self.assertTrue(q.items() <= p.items())
                else:
                    self.assertTrue(
                        json.loads(json.dumps(rb.prove(t))).items() <= p.items()
                    )
            later = {}
            for name in ("composition", "optional"):
                for p in json.loads((rb.ROOT / name / "proofs.json").read_text()):
                    later[p["input"], p["mode"]] = p["verdict"]
                    if p["mode"] == "head" and p["verdict"] == "diverge":
                        later[p["input"], "full"] = "diverge"
            for name, count in (
                ("remaining45", 9),
                ("remaining46", 45),
                ("head46", 14),
            ):
                with (rb.DATA / (name + ".csv")).open() as f:
                    rows = list(csv.DictReader(f))
                self.assertEqual(len(rows), count)
                for r in rows:
                    ans = db.lookup(r["input"])
                    for mode in ("head", "full"):
                        self.assertEqual(
                            ans[mode], later.get((r["input"], mode), r[mode])
                        )

    def test_fault(self):
        program = rb.lift(blc.parse("010001101000011010"))
        addresses, calls = rb.discover(program, 0, 500)
        rb.verify(program, 0, addresses, calls)
        addresses.clear()
        with self.assertRaises((KeyError, ValueError)):
            rb.verify(program, 0, addresses, calls)
        self.assertIsNone(rb.discover(program, 0, 0))

    def test_erasure(self):
        ignored = blc.parse("01000010010001101000011010")
        self.assertEqual(blc.run(ignored).status, "halt")
        self.assertIsNone(rb.prove(ignored))

    def test_contexts(self):
        # z and a are bound by H and B respectively. Increase repetitions
        # of the surrounding operator without changing the recursive call.
        for n in range(1, 10):
            v = (2, 0)
            for _ in range(n):
                v = ((0, 1), v)
            h = (((2, (v,)),),)
            t = (((0, 0),), ((0, h),))
            p = rb.prove(t)
            self.assertEqual(p["rule"], "wrappers")

    def test_size(self):
        ledger = json.loads((rb.DATA / "proofs.json").read_text())
        self.assertEqual(blc.encode(sw.SOURCE), ledger[3]["input"])
        self.assertEqual(
            sw.size(4),
            (
                951854000723426657953914705550466964230,
                18331020384079670248402935914632398705719086831056733,
            ),
        )
        t = sw.G
        swap = (((0, 1),),)
        for n in range(3):
            self.assertEqual(raw((swap, t)), sw.size(n))
            t = (swap, (sw.G, (sw.G, t)))

    def test_small(self):
        with Index(church=None) as db:
            for n in range(4, 21):
                for t in blc.generate("bits", n):
                    p = rb.prove(t, cap=300, depth=1)
                    if p:
                        self.assertEqual(db.lookup(blc.encode(t))["full"], p["verdict"])
