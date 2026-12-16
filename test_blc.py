import unittest

from blc import count, encode, generate, parse, run
from refine import beta, prove

I = (0,)
D = ((0, 0),)
omega = (D, D)


class Tests(unittest.TestCase):
    def test_codec(self):
        for mode, n in [("depth", 4), ("bits", 22)]:
            terms = list(generate(mode, n))
            self.assertEqual(len(set(terms)), count(mode, n))
            for t in terms:
                self.assertEqual(parse(encode(t)), t)
                if mode == "bits":
                    self.assertEqual(len(encode(t)), n)
        for s in ["", "00", "10", "00110", "00100", "001", "002"]:
            with self.assertRaises(ValueError):
                parse(s)

    def test_lazy(self):
        self.assertEqual(run((omega,)).steps, 0)
        self.assertEqual(run(((I,), omega))[:2], ("halt", 1))
        self.assertEqual(run(((D, I), I))[:2], ("halt", 3))
        self.assertEqual(run(omega, 0).status, "limit")
        self.assertEqual(run(omega)[:2], ("loop", 1))
        triple = (((0, 0), 0),)
        self.assertEqual(run((triple, triple)).status, "pump")
        self.assertEqual(beta((1,), 0), (1,))

    def test_proofs(self):
        self.assertEqual(prove("010001101000011001001010").status, "duplicate")
        self.assertEqual(prove("0100011001101000010110100010").status, "duplicate")
        for t in generate("depth", 4):
            if run(t).status == "halt":
                self.assertEqual(prove(encode(t)).status, "unknown")

    def test_independent_head_steps(self):
        # Rebuild the whole tree and use general capture-avoiding substitution.
        def step(t):
            f, a = t
            return beta(f[0], a) if len(f) == 1 else (step(f), a)

        for t in generate("bits", 24):
            r = run(t, 12)
            for i in range(13):
                if len(t) == 1:
                    self.assertEqual(r[:2], ("halt", i))
                    break
                t = step(t)
            else:
                self.assertNotEqual(r.status, "halt")

    def test_demand(self):
        for s in ["01000110100001100110011000110", "01000110100001010110001101010"]:
            self.assertEqual(prove(s).status, "demand")

    def test_late(self):
        from retry import krivine

        s = "01000110100001100110011001100010"
        self.assertEqual(prove(s).status, "unknown")
        self.assertEqual(krivine(parse(s)), 427)
        self.assertEqual(run(parse(s), 500)[:2], ("halt", 427))

    def test_induction(self):
        from induction import search

        for bits, rule in [
            ("01000110100001100001110011000110", "inner"),
            ("01000110001100001011010000110110", "peel"),
            ("01000101101010000001011000111010", "symbolic"),
            ("010001101000011000011100111000110", "internal"),
        ]:
            self.assertEqual(search(bits)["rule"], rule)
        for t in generate("depth", 3):
            if run(t).status == "halt":
                self.assertIsNone(search(encode(t)))

    def test_flow_against_halters(self):
        from closures import count_steps
        from flow import analyze
        from memo import evaluate

        for t in generate("depth", 4):
            r = run(t)
            if r.status == "halt":
                self.assertEqual(evaluate(t)[0], r.steps)
                self.assertEqual(count_steps(t)[0], r.steps)
                for mode in range(4):
                    self.assertIsNone(analyze(t, 2, 1000, mode))
        self.assertIsNotNone(analyze(omega))

    def test_checker_rejects_missing_value(self):
        from check_flow import validate

        with self.assertRaises(ValueError):
            validate([(1,), 0], 0, {(0, (), ())}, {}, {})

    def test_million(self):
        from closures import count_steps
        from memo import evaluate

        for bits, n in [
            ("01000101100010011001101000000101110100110110", 1291252),
            ("010001010110100010011001101000000101110100110110", 1292750),
        ]:
            t = parse(bits)
            self.assertEqual(evaluate(t)[0], n)
            self.assertEqual(count_steps(t)[0], n)
            self.assertEqual(prove(bits).status, "unknown")

    def test_weight(self):
        from weight import prove as certify
        from weight import weight

        self.assertIsNone(weight(I))
        self.assertEqual(weight(D), 1)
        self.assertEqual(weight(omega), 0)
        self.assertIsNone(certify(encode((omega,))))
        for t in generate("depth", 4):
            r = run(t)
            if r.status == "halt":
                self.assertIsNone(certify(encode(t)))
        for s in [
            "01000101100010011001101000000101110100110110",
            "010001010110100010011001101000000101110100110110",
        ]:
            self.assertIsNone(certify(s))

    def test_final_certificates(self):
        import json
        from copy import deepcopy
        from pathlib import Path

        from resolve import valid

        data = Path(__file__).parent / "results"
        row = json.loads((data / "bits.jsonl").read_text().splitlines()[37 - 4])
        proofs = row["certificates"]
        samples = [
            json.loads(line)["bits"]
            for line in (data / "frontier.jsonl").read_text().splitlines()
        ]
        self.assertEqual(set(proofs), set(samples))
        for s in samples:
            self.assertTrue(valid(s, proofs[s]))
        s = samples[2]
        for field, i, j, v in [
            ("app", 3, 3, 2),
            ("labels", 0, 0, 0),
            ("le", 3, 0, True),
            ("app", 1, 1, 1),
        ]:
            p = deepcopy(proofs[s])
            p[field][i][j] = v
            self.assertFalse(valid(s, p))
        self.assertFalse(valid(encode((D, I)), proofs[s]))

    def test_synthesis(self):
        try:
            from synthesize import synthesize
        except ModuleNotFoundError as error:
            if error.name != "z3":
                raise
            self.skipTest("optional z3-solver missing")
        from algebra import validate

        s = "0100011010000110000111001011000001010"
        self.assertTrue(validate(s, synthesize(s, 4)))
        for t in [(D, I), ((I,), omega), ((I, I), I)]:
            self.assertIsNone(synthesize(encode(t), 4))

    def test_balanced_stack(self):
        from balance import example
        from balance import prove as balance_proof
        from verify import step

        s = example()
        self.assertEqual(len(s), 70)
        self.assertEqual(balance_proof(s)["width"], 1)
        t = step(parse(s))
        (h, x), y = t
        for n in range(8):
            self.assertEqual(t, ((h, x), y))
            for _ in range(2 * n + 5):
                t = step(t)
            x = (((x, 0), 0),)
            y = (y,)

    def test_layers(self):
        from layers import prove as detect
        from layers import round_cost
        from verify import step

        bits = "010001101000011001100000010111101000110"
        p = detect(bits)
        self.assertEqual(p["width"], 1)
        t = parse(bits)[1]
        for n in range(5):
            h = (((t, 0), (1,)),)
            g = (h,)
            u = (t, g)
            for _ in range(round_cost(p, n)):
                self.assertEqual(len(u), 2)
                u = step(u)
            self.assertEqual(u, h)
            t = h

    def test_new_rules_on_halters(self):
        import balance
        import layers
        from affine import evaluate

        for t in generate("depth", 4):
            r = run(t)
            if r.status == "halt":
                s = encode(t)
                self.assertIsNone(balance.prove(s))
                self.assertIsNone(layers.prove(s))
                v = evaluate(t, 25)
                if v:
                    self.assertEqual(v["steps"], r.steps)

    def test_certificate_graph(self):
        import dag
        from affine import evaluate

        bits = "010001101000011000011001011001100010110"
        p = dag.certificate(bits)
        self.assertEqual(p["steps"], 125557300843682497)
        self.assertEqual(len(p["rows"]), 379)
        self.assertTrue(dag.validate(bits, p))
        self.assertEqual(evaluate(parse(bits))["steps"], p["steps"])
        self.assertFalse(dag.validate(bits, dict(p, steps=p["steps"] - 1)))
        p["rows"][-1] = [378, 0]
        self.assertFalse(dag.validate(bits, p))

    def test_cost_formula(self):
        from closures import count_steps
        from iterates import cost, family

        for k in range(12):
            self.assertEqual(count_steps(family(k))[0], cost(k))

    def test_count_by_length(self):
        from lengths import applications

        for n in range(4, 23):
            xs = [t for i in range(4, n - 5) for t in applications(n, i)]
            self.assertEqual(xs, [t for t in generate("bits", n) if len(t) == 2])
            self.assertEqual(count("bits", n), len(xs) + count("bits", n - 2, 1))
