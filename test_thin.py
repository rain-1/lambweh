"""Regressions for post-graph search, independent lazy proof checks and eta."""

import subprocess
import tempfile
import unittest
from pathlib import Path

import blc
import doubling_pairs
import eta_transfer
import lazy_flow
import lookup
import tactics
import thin

D = "00011010"
OMEGA = "01" + D + D
I = "0010"
UNDER = "00" + OMEGA
ERASED = "01" + "00" + I + OMEGA
CASE14 = "0100011010000001011100001111001011110001101010"
SHORT = "0100011010000110000111001011100011010"


class Lazy(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        folder = tempfile.TemporaryDirectory()
        cls.addClassCleanup(folder.cleanup)
        cls.exe = Path(folder.name) / "lazy"
        lazy_flow.build(cls.exe)

    def test_demands(self):
        items = [I, OMEGA, ERASED, UNDER, "01" + I + I]

        def hits(mode, terms):
            proofs = lazy_flow.batch((self.exe, mode, [4], 13000, terms))
            return [r[1] for r in proofs]

        self.assertEqual(hits("head", items), [OMEGA])
        rigid = "0110" + OMEGA
        self.assertEqual(hits("full", items + [rigid]), [OMEGA, UNDER, rigid])

    def test_certificate(self):
        b = "010001010101101010101000011000000111100111010"
        line = subprocess.check_output(
            [self.exe, "head", "13000", "24"], input=b + "\n", text=True
        )
        x, policy, *proof = line.split()
        self.assertEqual((x, policy), (b, "24"))
        self.assertEqual(lazy_flow.check(b, "head", proof), 2054)
        for bits, cert in [
            (I, proof),
            (b, proof[:-3]),
            (b, proof[:-1] + ["0"]),
            (b, []),
        ]:
            with self.assertRaises(ValueError):
                lazy_flow.check(bits, "head", cert)


class Transfers(unittest.TestCase):
    def test_pairs(self):
        first = "0100011001100011000000101110110010111011000110"
        second = "0100010110001101000000101110110010111011000110"
        for b, indices in [(first, (0, 1)), (second, (1, 0))]:
            self.assertEqual(doubling_pairs.search(b, "full"), (1, 2, 2, 2, *indices))
            self.assertIsNone(doubling_pairs.search(b, "head"))
            self.assertIsNotNone(doubling_pairs.search("01" + b + I, "head"))
            self.assertIsNone(doubling_pairs.search("01" + "00" + I + b, "full"))
        self.assertFalse(doubling_pairs.laws(blc.parse(D)))

    def test_indices(self):
        # The outer binder moves down, while a captured occurrence blocks eta.
        self.assertEqual(eta_transfer.contract(((1, 0),)), 0)
        self.assertEqual(eta_transfer.contract(((0, 0),)), ((0, 0),))
        self.assertEqual(eta_transfer.contract((((1,), 0),)), (((1,), 0),))

    def test_wrapper(self):
        with lookup.Index(church=None) as index:
            self.assertEqual(
                eta_transfer.transfer(index, CASE14), (SHORT, "unknown", "diverge")
            )
            self.assertEqual(index.lookup(SHORT)["head"], "diverge")
            self.assertEqual(
                eta_transfer.transfer(index, "0001" + OMEGA + "10"),
                (OMEGA, "unknown", "diverge"),
            )
            self.assertIsNone(eta_transfer.transfer(index, D))
        self.assertEqual(
            tactics.indexed.search(blc.parse(SHORT), False)["lemma"], "double"
        )
        self.assertEqual(blc.run(blc.parse(CASE14)).status, "halt")

    def test_positive(self):
        b = "010001010101101010101000010110000001110011101010"
        for mode in thin.MODES:
            self.assertEqual(thin.decide(("thin", mode, b, "iter")), ("halt", "iter"))

    def test_conflict(self):
        row = {"head": "unknown", "full": "unknown", "head_goal": D, "full_goal": D}
        with self.assertRaises(ValueError):
            thin.update(
                [row], {("head", D): ("diverge", "bad"), ("full", D): ("halt", "bad")}
            )


if __name__ == "__main__":
    unittest.main()
