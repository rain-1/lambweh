"""Regression tests for the orbit prover and the exact archive join (note 207)."""
import csv
import io
from importlib.util import find_spec
import unittest
from contextlib import redirect_stdout, redirect_stderr

from archive_bounds import Actions, ANY, DEEP, DIR, R, Miss, classify
from archive_update import main, index
from benchmark49 import numeral
from blc import parse


class ActionsTests(unittest.TestCase):
    def test_count_congruence(self):
        c = Actions.count
        for n in range(1, 21):
            for m in range(1, 21):
                self.assertEqual(c(n*m), c(c(n)*c(m)))
                self.assertEqual(c(n**m), c(c(n)**c(m)))

    def test_reject_divergence(self):
        m = ((0, 0),)
        omega = (m, m)
        for t in (omega, (omega,), ((numeral(20), m), m)):
            self.assertIsNone(classify(t))
        self.assertEqual(classify((((1,),), (0,))), 0)

    def test_quote_only(self):
        a = Actions()
        a.normal(ANY)
        self.assertEqual(a.call(R, ANY), R)
        with self.assertRaises(Miss):
            a.call(ANY, R)
        # Repeatedly wrapping a term as λz.z t has no short description
        # cycle, but every normalized argument gives a normalizable result.
        wrap = (((0, 1),),)
        self.assertEqual(a.call(a.read((numeral(50), wrap), ()), R), ANY)

    def test_phase_and_padding(self):
        a = Actions()
        yes, no = ((1,),), ((0,),)
        flip = (((0, no), yes),)
        for n in (4, 5, 6, 7, 24, 25):
            result = a.read(((numeral(n), flip), yes), ())
            self.assertEqual(result, a.read(no if n % 2 else yes, ()))
        padded = a.read(((numeral(8), yes), yes), ())
        self.assertEqual(padded[2], 4)
        for _ in range(3):
            padded = a.call(padded, R)
        with self.assertRaises(Miss):
            a.call(padded, R)

    def test_deep(self):
        for b, note in DEEP.items():
            self.assertEqual(classify(parse(b)), {
                '204b': 5, '205b': 4, '205c': 4, '206b': 6}[note])


@unittest.skipUnless(find_spec('semantic_check'), 'put Church Growth on PYTHONPATH')
class SemanticOrderTests(unittest.TestCase):
    def first(self, i, cycles):
        from semantic_types import attempts, parse as one_based
        from semantic_check import replay
        from order_archive import order
        with (DIR / 'transfers.csv').open() as fp:
            b = list(csv.DictReader(fp))[i-1]['input']
        w, _ = next(attempts(one_based(b), contexts=(0, 1, 2), budget=20000))
        self.assertEqual(replay(b, w)['cycles'], cycles)
        return w['proof']['kind'], order(b, w)

    def test_result_cycles(self):
        self.assertEqual(self.first(6, [1]), ('join', 4))
        self.assertEqual(self.first(43, [2]), ('meet', 4))

    def test_balanced_domain_cycle(self):
        self.assertEqual(self.first(5, [2]), ('join', None))


class LedgerTests(unittest.TestCase):
    def test_duplicate(self):
        with self.assertRaises(ValueError):
            index([{'input': '0010'}]*2)

    def test_updates(self):
        buf = io.StringIO()
        with redirect_stdout(buf), redirect_stderr(io.StringIO()):
            main()
        self.assertEqual(buf.getvalue(), (DIR/'decisions.csv').read_text())
        rows = list(csv.DictReader(io.StringIO(buf.getvalue())))
        self.assertEqual(len(index(rows)), 131)
        self.assertEqual(sum(r['head_before'] != r['head_after'] for r in rows), 36)
        for r in rows:
            if r['full_after'] == 'diverge':
                self.assertEqual(r['head_before'], r['head_after'])


if __name__ == '__main__':
    unittest.main()
