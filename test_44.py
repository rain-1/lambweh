import csv
import unittest
from collections import Counter

import arrows
import box_words
import church_sets
import delay_rates
import eager_nf
import finish44
import head_normal
import head_path
import stack_grade
import survey
from blc import encode, generate, parse, run
from compare43 import ROOT

I = (0,)
D = ((0, 0),)
OMEGA = (D, D)


def repeat(x, v, n):
    for _ in range(n):
        v = x, v
    return v


class Methods44(unittest.TestCase):
    def test_delay_families(self):
        j = ((1, (1,)),)
        for p in range(1, 5):
            for m in range(2, 5):
                for law, b in [
                    ("sum", repeat(1, j, m)),
                    ("slack", repeat(1, (0, j), m)),
                    ("clamp", (((1, (2,)), 0), (1,))),
                ]:
                    f = (repeat(0, (b,), p),)
                    proof = delay_rates.search((f, f))
                    self.assertEqual(proof["law"], law)
                    self.assertEqual(proof["outer"], p)
                    self.assertIsNotNone(delay_rates.search(((f, (f, f)), I)))
                    self.assertIsNone(delay_rates.search((f, I)))

    def test_lazy_split(self):
        two = ((repeat(1, 0, 2),),)
        u = (((0, (0, two)), (0, 0)),)
        b = encode((u, u))
        for full, result in [(False, "halt"), (True, "diverge")]:
            p = church_sets.search((u, u), full)
            self.assertEqual(survey.check("full" if full else "head", b, p), result)
        self.assertIsNone(church_sets.search(OMEGA, False))
        self.assertIsNone(church_sets.search(((I,), OMEGA), True))

    def test_eager(self):
        for size in (419, 425, 1009):
            b = {
                419: "01000110000111000000111100111010000110011010",
                425: "01000110100001100110000000011110011100111010",
                1009: "01000110100001100110000001110000111100111010",
            }[size]
            self.assertEqual(eager_nf.search(parse(b))["nodes"], size)
        self.assertIsNone(eager_nf.search(((I,), OMEGA)))
        self.assertIsNone(eager_nf.search((OMEGA,)))
        self.assertIsNotNone(eager_nf.search((0, (I, I))))

    def test_developments(self):
        t = parse("01000110100001100001110010111000001110000010")
        self.assertEqual(
            stack_grade.cycle(t), {"rule": "development", "start": 3, "period": 2}
        )
        self.assertIsNone(stack_grade.cycle((OMEGA,)))
        self.assertIsNone(stack_grade.cycle(((I,), OMEGA)))

    def test_grades_on_small_terms(self):
        self.assertEqual(stack_grade.grade(OMEGA), (0, {}))
        for n in range(4, 19):
            for t in generate("bits", n):
                if run(t, 24).status == "halt":
                    self.assertIsNone(stack_grade.search(t, False))

    def test_arrows(self):
        self.assertTrue(arrows.derives(OMEGA, arrows.parse_rules("2,c0,2:c0,1,c0")))
        self.assertFalse(arrows.derives((I, I), arrows.parse_rules("2,c0,2:c0,1,c0")))
        self.assertFalse(arrows.derives((OMEGA,), []))
        with self.assertRaises(ValueError):
            arrows.parse_rules("2,x0,2:x0,1,x0")
        t = parse("01000101101010000001011100111000110011000110")
        p = arrows.search(t)
        self.assertTrue(arrows.validate(t, p))
        self.assertFalse(arrows.validate(t, dict(p, cut=100)))

    def test_exact_recurrence(self):
        cert = f"BP {encode(OMEGA)} H - - 0"
        self.assertTrue(head_path.derive(OMEGA, cert))
        for bad in ["- - -", "1 - 0", "- - 4", "2 - 0", "- - 5 7,0,0"]:
            self.assertFalse(
                head_path.validate(OMEGA, {"trace": cert.replace("- - 0", bad)})
            )
        self.assertFalse(head_path.validate((OMEGA,), {"trace": cert}))

    def test_projection(self):
        from head_normal import Signature

        t = parse("01000110100001100110000111000000111100111010")
        u = parse("01000110100001100110000111000000111100110110")
        self.assertEqual(
            list(head_normal.profile(((0, (I, 0)),))),
            [Signature(0, 0, 1, 1, 1), Signature(1, 1, 0, 1, 0)],
        )
        self.assertIsNone(head_normal.signature(t, 16))
        self.assertEqual(head_normal.signature(u), Signature(16, 117, 7, 5, 3))
        sig, *args = head_normal.profile(t)
        self.assertEqual(sig, Signature(16, 1002616, 129098, 1, 15))
        self.assertEqual(
            [(p.variable, p.arguments) for p in args], [(2, 1)] + [(1, 15)] * 14
        )
        self.assertEqual(
            [p.binders for p in args],
            [
                0,
                57380,
                14353,
                15943,
                6381,
                1601,
                1597,
                1609,
                709,
                180,
                196,
                78,
                20,
                16,
                5,
            ],
        )
        pool = box_words.Words()
        self.assertEqual(pool.head(pool.example(), sig.binders), sig[2:])

    def test_packet(self):
        with (ROOT / "coordination44.csv").open() as f:
            rows = list(csv.DictReader(f))
        finish44.shared(rows, False)
        self.assertEqual(
            Counter(x["action"] for x in rows),
            Counter(open_both=15, share_lambweh=16, check_limb=45),
        )
        d = survey.load(ROOT / "limb44-reduced.json.gz")
        for b, cert in d.items():
            finish44.identify(cert, b, survey.goals(b, "full"))
            with self.assertRaises(ValueError):
                finish44.identify(cert, b, set())
            with self.assertRaises(ValueError):
                finish44.identify(cert + cert, b, survey.goals(b, "full"))
        with self.assertRaises(ValueError):
            finish44.identify(f"BN {encode(I)}", encode(I), set())


if __name__ == "__main__":
    unittest.main()
