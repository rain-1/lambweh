import csv
import json
import unittest

import blc
from head_normal import signature
from lookup import Index
from stack_induction import DATA, ROOT, apply, credit, lift, prove, spine, step
from triple_stack import BITS, Summary, verify


class StackTests(unittest.TestCase):
    def test_records(self):
        records = json.loads((DATA / "proofs.json").read_text())
        self.assertEqual(len(records), 10)
        with Index(church=None) as db:
            for rec in records:
                bits = rec["input"]
                proof = prove(*lift(blc.parse(bits)))
                self.assertEqual(
                    json.loads(json.dumps(proof)),
                    {
                        k: v
                        for k, v in rec.items()
                        if k not in ("input", "row", "verdict")
                    },
                )
                query = db.lookup(bits)
                self.assertEqual(query["full"], "diverge")
                self.assertEqual(
                    query["head"], "diverge" if rec["mode"] == "head" else "halt"
                )
            for n, folder, total, heads in [
                (45, "fans", 23, 7),
                (46, "branches", 92, 28),
            ]:
                with (ROOT / folder / f"remaining{n}.csv").open() as file:
                    before = list(csv.DictReader(file))
                with (DATA / f"remaining{n}.csv").open() as file:
                    after = list(csv.DictReader(file))
                removed = {p["input"] for p in records}
                self.assertEqual(
                    [r for r in before if r["input"] not in removed], after
                )
                self.assertEqual(len(after), total)
                self.assertEqual(sum(r["head"] == "unknown" for r in after), heads)
                # This is an archived frontier. Later proof ledgers can settle it.
                self.assertTrue(all(row["full"] == "unknown" for row in after))

    def test_credit(self):
        f, h, b = -1, -2, -3
        for r in (1, 2, 4):
            x = 1
            for _ in range(r):
                x = b, x
            for surplus in (0, 1):
                rules = {
                    f: (1, (0, (h, 0))),
                    h: (2, (0, x)),
                    b: (3, apply(1, 2, (0, 1), *([0] * surplus))),
                }
                self.assertEqual(credit((f, f), rules)["mode"], "full")
                t = apply(f, f, 99)
                self.assertEqual(credit(t, rules)["mode"], "head")
                # Check the first five returns directly, with an opaque operand.
                v = h, f
                size = 2
                t = step(t, rules)
                for n in range(1, 6):
                    v = h, v
                    for _ in range(r * n):
                        v = b, v
                    for _ in range(5000):
                        t = step(t, rules)
                        op, args = spine(t)
                        if op == f and args[0] == v:
                            break
                    else:
                        self.fail("no return")
                    self.assertEqual(len(args), size)
                    size += r * n * n + surplus * (3 * r * n + 4 * r * n * (n - 1) // 2)
                rules[b] = (3, apply(1, 2, (1, 0)))
                self.assertIsNone(credit((f, f), rules))

    def test_44(self):
        rows = verify()
        self.assertEqual(rows[7], Summary(1597, 8))
        self.assertEqual(rows[-2:], [Summary(43042, 14), Summary(129098, 15)])
        with self.assertRaises(ValueError):
            Summary(4, 3).triple()
        with self.assertRaises(ValueError):
            verify(BITS[:-5] + "10110")
        self.assertIsNone(prove(*lift(blc.parse(BITS))))

    def test_intermediate_projections(self):
        # Build ordinary de Bruijn programs independently of the lifted rules.
        f = blc.parse(BITS)[1]
        b = ((((2, (1, 0)),),),)
        h = (((1, (b, 0)),),)
        g = h, f
        a = h, g
        left = g, a
        right = f, g
        terms = [(h, right)]
        for _ in range(2):
            terms.append(((b, left), (b, terms[-1])))
            for _ in range(2):
                terms.append(((b, a), (b, terms[-1])))
                terms.append((a, terms[-1]))
                terms.append((a, terms[-1]))
        for t, expected in zip(terms, verify(), strict=True):
            sig = signature(t, fuel=3000000)
            self.assertEqual(sig.variable, 1)
            self.assertEqual(Summary(sig.binders, sig.arguments), expected)

    def test_controls(self):
        for bits in ["0010", "01000110100010", "0100001000011010"]:
            self.assertIsNone(prove(*lift(blc.parse(bits))))
        # This eraser hides the original diverger in an unused argument.
        b = json.loads((DATA / "proofs.json").read_text())[0]["input"]
        self.assertIsNone(prove(*lift(blc.parse("01000010" + b))))
