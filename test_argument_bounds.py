"""Replay and independent finite checks of notes 118–120."""

import csv
import json
import unittest
from collections import Counter
from itertools import product

import argument_bounds as ab
import blc
from lookup import Index
from refine import beta
from stack_induction import apply, lift


def diagonal(h):
    return ((0, 0),), (apply(0, h, 0),)


def bodies(n, alphabet):
    if n == 1:
        yield from alphabet
    for i in range(1, n):
        yield from product(bodies(i, alphabet), bodies(n - i, alphabet))


def examples():
    # Keep only the outer constructors. Enumerate *all* applicative
    # bodies of up to five leaves, including projections and erasures.
    for n in range(1, 6):
        for b in bodies(n, range(4)):  # a z y x in de Bruijn order
            yield "delayed", diagonal((((b,),),))
        for b in bodies(n, (0, 1, 3)):  # a z x
            yield "bridge", diagonal((((1, (b,)),),))


def experiment():
    tally = Counter()
    for family, t in examples():
        tally[family, "total"] += 1
        _, rules = lift(t)
        if list(ab.find_bounds(rules)):
            p = ab.prove(t)
            assert p["rule"] == family and p["mode"] == "head"
            tally[family, "proofs"] += 1
            r = blc.run(t, limit=32, nodes=500)
            tally[family, r.status] += 1
            if r.status == "halt":
                raise ValueError(blc.encode(t))
    return tally


class Arguments(unittest.TestCase):
    def test_replay(self):
        ab.replay()
        ledger = json.loads((ab.DATA / "proofs.json").read_text())
        self.assertEqual(
            [(len(p["input"]), p["row"]) for p in ledger],
            [(45, 3), (45, 12), (45, 13), (46, 53)],
        )
        with Index(church=None) as db:
            for p in ledger:
                r = db.lookup(p["input"])
                self.assertEqual((r["head"], r["full"]), ("diverge", "diverge"))
            for n, counts in ((45, (45, 16, 0)), (46, (126, 22, 14))):
                with (ab.ROOT / f"open{n}.csv").open() as f:
                    counts_db = Counter(
                        db.lookup(r["input"])["head"] for r in csv.DictReader(f)
                    )
                self.assertEqual(
                    tuple(counts_db[k] for k in ("halt", "diverge", "unknown")), counts
                )
                with (ab.DATA / f"remaining{n}.csv").open() as f:
                    for row in csv.DictReader(f):
                        self.assertEqual(db.lookup(row["input"])["full"], "unknown")

    def test_fold(self):
        # Independently normalize both sides in ordinary de Bruijn syntax.
        # A weak-head return alone still leaves reducible arguments.
        def nf(t):
            if type(t) == int:
                return t
            if len(t) == 1:
                return (nf(t[0]),)
            u = nf(t[0])
            if type(u) == tuple and len(u) == 1:
                return nf(beta(u[0], t[1]))
            return u, nf(t[1])

        bits = json.loads((ab.DATA / "proofs.json").read_text())[0]["input"]
        f = blc.parse(bits)[1]
        h, k = ((((1, (0, (3,))),),),), ((1,),)
        c = (k, f)
        a = (f, c)
        stack = [apply(h, f, f), f, f]
        for _ in range(3):
            w = f
            for x in reversed([c] + stack):
                w = apply(h, x, w)
            for x in [c, a, (f, a), (f, (k, a)), w]:
                t = apply(x, *[(k, u) for u in stack])
                self.assertEqual(nf(t), nf(a))
            stack = [w, a] + stack
        self.assertFalse(ab.fold(()))
        y = f
        for n in range(1, 13):
            y = apply(h, f, y)
            if n >= 2:
                term = apply(f, apply(h, c, y), apply(h, a, y))
                proof = ab.prove(term)
                self.assertEqual((proof["rule"], proof["length"]), ("fold", n))

    def test_transfer(self):
        # The B body is x^n (a z). The depth of the inner contraction
        # under the outer x applications is unbounded across this family.
        u = (0, 1)
        for _ in range(12):
            u = (3, u)
            t = diagonal((((1, (u,)),),))
            self.assertEqual(ab.prove(t)["rule"], "bridge")
        # Reject the nearby H x y z a = y. This one really halts.
        t = diagonal((((2,),),))
        self.assertEqual(blc.run(t).status, "halt")
        self.assertIsNone(ab.prove(t))

    def test_bounds(self):
        # Direct scalar check against the symbolic inequalities.
        for i, j, k, z, a in product(range(5), range(5), range(5), range(2), range(2)):
            inner = max(0, max(k, j) + a + z - 1)
            self.assertLessEqual(max(i, inner) - 1, max(i, j + z - 1, k) + a - 1)
            self.assertLessEqual(max(i, max(i, k) + a) - 1, max(i, k) + a - 1)
        self.assertIsNone(ab.delayed((0, (2, (1, 3)))))
        self.assertFalse(ab.bounds((0, 1), (0, 1), (-1, -1)))


if __name__ == "__main__":
    print(experiment())
