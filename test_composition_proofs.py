"""Cross-check the cut graph using a whole-word splitter and leaf elimination."""

import csv
import json
import unittest
from graphlib import TopologicalSorter

import blc
import composition_proofs as cp
from lookup import Index


def check_graph(order):
    # Independent representation. None is rigid, "Q" the special letter.
    # Boxes are positive IDs, c uses the negative of the same ID.
    store = {}
    payload = {}
    pure = {None}

    def box(w):
        if w not in store:
            i = len(store) + 1
            store[w] = i
            payload[i] = w
            if pure.issuperset(w):
                pure.add(i)
        return store[w]

    q = ("Q",)
    rigid = (None,)
    root = tuple(("Q", -box(q))[i] for i in order)
    graph = {}
    todo = [root]
    while todo:
        w = todo.pop()
        if w in graph:
            continue
        demands = set()

        def compress(raw):
            # Cut every internal segment at once, including at a three-way join.
            marks = [i for i, c in enumerate(raw) if c is None]
            for i, j in zip(marks, marks[1:]):
                part = raw[i + 1 : j]
                if not pure.issuperset(part):
                    demands.add(part)
            return raw if len(marks) < 2 else raw[: marks[0]] + raw[marks[-1] :]

        v = rigid
        for c in w[::-1]:
            if c == "Q":
                u = (box(v),)
                v = (-box(u),)
            else:
                u = payload[abs(c)]
                if c < 0:
                    v = (box(v),)
            v = compress(sum(((u, v)[i] for i in order), ()))
        compress(rigid + v + rigid)
        graph[w] = demands
        todo.extend(d for d in demands if d not in graph)
    ranks = {}
    for w in TopologicalSorter(graph).static_order():
        ranks[w] = 1 + max((ranks[z] for z in graph[w]), default=0)
    return dict(
        goals=len(graph),
        edges=sum(map(len, graph.values())),
        height=ranks[root],
        payloads=len(payload),
        longest=max(map(len, graph)),
    )


class CompositionTests(unittest.TestCase):
    def test_graphs(self):
        for p in json.loads((cp.DATA / "proofs.json").read_text()):
            if p["rule"] == "rigid cuts":
                self.assertLessEqual(check_graph(p["order"]).items(), p.items())

    def test_ledger(self):
        cp.replay()
        proofs = json.loads((cp.DATA / "proofs.json").read_text())
        self.assertEqual(
            [(p["row"], p["verdict"]) for p in proofs],
            [(11, "halt"), (12, "halt"), (13, "diverge")],
        )
        with (cp.DATA / "remaining45.csv").open() as f:
            remaining = list(csv.DictReader(f))
        self.assertEqual(len(remaining), 6)
        with Index(church=None) as db:
            for p in proofs + remaining:
                r = db.lookup(p["input"])
                self.assertEqual(
                    (r["head"], r["full"]), ("halt", p.get("verdict", "unknown"))
                )

    def test_family(self):
        for k in range(1, 11):
            t = cp.source((1,) + (0,) * k, 2)
            p = cp.prove(t)
            self.assertEqual(p["verdict"], "diverge")
            if k <= 3:
                self.assertEqual(p["pairs"], ["Qh", "bb", "Qb"])
            else:
                self.assertEqual(p["exponent"], k)
        self.assertIsNone(cp.prove(cp.source((0, 1), 2)))
        self.assertIsNone(cp.prove(cp.source((1, 0), 3)))
        self.assertIsNone(cp.prove(cp.source((1, 1), 2)))
        self.assertIsNone(cp.prove((0,)))
        with self.assertRaises(ValueError):
            f = cp.Factors(1)
            f.act((f.X,), (f.Q,))

    def test_limits(self):
        with self.assertRaises(cp.Limit):
            cp.Cuts((1, 1, 0), width=2).prove()
        with self.assertRaises(cp.Limit):
            cp.Cuts((0, 1, 1), cap=0).prove()

    def test_shorter(self):
        with Index(church=None) as db:
            for order in ((0, 1), (1, 0)):
                t = cp.source(order, 1)
                p = cp.prove(t)
                self.assertEqual(p["verdict"], "halt")
                self.assertEqual(db.lookup(blc.encode(t))["full"], p["verdict"])
