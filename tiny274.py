"""Replay the extra comparison layer of report 274 on Church Growth's census.

Pass the path to a trusted checkout of rain-1/church-growth at 71aad073.
"""
import csv
from collections import Counter
from functools import cache
import inspect
from pathlib import Path
import sys


def suffix_check(odd, end=48):
    """Independently unfold T_i h in the single-suffix exception.

    0 is a numeral. A positive integer names a block. All large powers
    and indices have the parity of p. Only use parity after verifying a
    period dividing two, with entry by step nine.
    """
    @cache
    def repeat(i, arg):
        states = [arg]
        for _ in range(12):
            states.append(single(i, states[-1]))
        assert states[9:11] == states[11:13], (i, arg, states)
        return states[9 if odd else 10]

    @cache
    def single(i, j):
        # T_i h = h^[p] C_p T_1 ... T_{i-1}. If h is a power
        # of T_j, the initial count p times its multiplicity is large.
        assert i > 0
        out = repeat(j, 0) if j else 0
        for arg in range(1, i):
            out = repeat(out, arg) if out else arg
        return out

    def append(label, i):
        return repeat(label, i) if label else i

    for i in range(1, end + 1):
        for j in range(end + 1):
            assert single(i, j) < max(i, j)
    for i in range(2, end + 1):
        a, b = single(i, 0), single(i, 2)
        if odd and i >= 7:
            assert a == b == (0 if i % 2 else i-1)
        elif i >= 3:
            assert (a, b) == ((0, 2), (i-1, 1), (2, 0), (1, i-1))[(i-3) % 4]
        else:
            assert (a, b) == (1, 0)
    for p in range(9 if odd else 10, end + 1, 2):
        result = single(p, 1)
        # Odd tests T_p F, even tests G^2 C_p.
        for i in range(2, p if odd else p + 1):
            result = append(result, i)
        assert not result
        if not odd:
            assert single(p, 0) > 0
    print("single suffix", "odd" if odd else "even", "through", end)


def main(root):
    suffix_check(False)
    suffix_check(True)
    sys.path.insert(0, str(root))
    from blc import parse
    from blocks_bound import named
    import word_budget33

    # Restrict the existing application proof generator, preserving its
    # fixed syntax budget. No map suspensions, no loop returning N.
    code = inspect.getsource(word_budget33)
    for old, new in [
        ('("marked", "right", "shell")', '("marked", "shell")'),
        ('and fits(b, AW, maps)', 'and False'),
        ('else (N, W)):', 'else (W,)):'),
    ]:
        assert code.count(old) == 1
        code = code.replace(old, new)
    namespace = {}
    exec(compile(code, "<bounded word height>", "exec"), namespace)
    terms = {
        'single suffix': r'\f.f (f f)',
        'double suffix': r'\f.f f',
        'square': r'\m.m (\b\c.c b) m (\a.a a)',
        'self': r'\m.m (\a.a (\b\c.c b) a) m',
    }
    special = {named(s): tag for tag, s in terms.items()}
    for tag, s in [('single suffix', r'\a\b.a b a'),
                   ('double suffix', r'\a\b.a b a a')]:
        special[named(terms[tag]), named(s)] = tag
        del special[named(terms[tag])]
    assert parse('00010110000101100000011011011010') == named(
        r'\m.m (\a.a (\b\c.c b) m) m')
    folder = root / 'results' / 'partial33'
    missing = set(special)
    for bits, count, words in [(30, 975, 17), (31, 1559, 46)]:
        def read(name):
            with (folder / f'{name}{bits}.csv').open() as f:
                return list(csv.DictReader(f))
        screen, proofs = read('screen'), read('proofs')
        assert len(proofs) == len(screen) == count
        assert len({r["program"] for r in screen}) == count
        tally = Counter()
        for source, proof in zip(screen, proofs, strict=True):
            p = source['program']
            assert p == proof['program'] and len(p) == bits
            rule = proof['rule']
            assert rule == 'constant' or rule.startswith((
                'flow-head-', 'flow-word-', 'hungry-', 'unary-', 'variant-flow-word-',
                'variant-unary-', 'word-marked', 'word-shell')) or '@' in rule, rule
            if not rule.startswith('word-'):
                continue
            why = namespace['prove'](parse(source['rep']), maps=False)
            if not why:
                term = parse(p)
                missing.remove(term)
                why = special[term]
            tally[why] += 1
        assert sum(tally.values()) == words
        assert (tally["marked"], tally["shell"]) == ((7, 9) if bits == 30 else (16, 27))
        print(bits, dict(tally))
    assert not missing


if __name__ == '__main__':
    main(Path(sys.argv[1]).resolve())
