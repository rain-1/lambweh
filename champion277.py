"""Recheck the 32-bit competition using the pinned Church Growth sources (note 277)."""
import csv
from collections import Counter
import inspect
from pathlib import Path
import sys


J = '00010110000101100000011011011010'
SWAP = '00010110000101101100000011011010'
LAST = {
    '00010110000110000101101101000110': 'right-rank',
    SWAP: 'swap',
    J: 'J',
    '00010101100000011100110001101010': 'precompose',
    '00010101100000010110110001101010': 'three-values',
    '00010101100000010111010001101010': 'postcompose',
}


def run(root):
    sys.path.insert(0, str(root))
    from blc import count, parse
    from screen33 import simplify
    from reversal_table import Reversals, pack, moving
    import word_budget33

    folder = root / 'results' / 'partial33'

    def read(name):
        with (folder / f'{name}32.csv').open() as f:
            return list(csv.DictReader(f))

    counts = {r['method']: int(r['count']) for r in read('counts')}
    assert sum(counts.values()) == count('bits', 32) == 978447
    through32 = sum(count('bits', n) for n in range(33))
    assert through32 == 2148823
    print('Closed sources through 32 bits:', through32)
    screen, proofs = read('screen'), read('proofs')
    assert len(screen) == len(proofs) == counts['open'] == 3673
    assert len(set(r['program'] for r in screen)) == len(screen)

    # Same restricted word derivations as in tiny274.py.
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
    seen = set()
    tally = Counter()
    for s, r in zip(screen, proofs, strict=True):
        p = s['program']
        assert p == r['program'] and len(p) == 32
        assert parse(s['rep']) == simplify(parse(p))
        tag = r['rule']
        if tag in ('word-shell', 'word-marked', 'word-right'):
            why = namespace['prove'](parse(s['rep']), maps=False)
            if not why:
                seen.add(p)
                why = LAST[p]
        elif tag.startswith(('flow-head-', 'flow-word-', 'hungry-', 'unary-',
                             'variant-flow-word-', 'variant-unary-', 'note-284-')) or tag == 'constant':
            why = 'old bound'
        else:
            assert r['verdict'] == 'nontotal' and '@' in tag
            why = 'domain audit'
        tally[why] += 1
    assert seen == set(LAST)
    assert tally == Counter({'old bound': 3544, 'domain audit': 25,
                             'marked': 39, 'shell': 59}) + Counter(LAST.values())
    print(dict(tally))

    # Each call covers a whole unbounded progression of heights.
    # No special shortcut for 8 mod 12 is used.
    for n in (26, 28, 34):
        a = Reversals(pack(n))
        expected = (0 if n == 26 else 1, 16)
        for start in (n-1, 24):
            assert a.predict((moving(start), pack(n-2)), (0, 16)) == expected
        rows = a.verify()
        print('n mod 12', n % 12, 'state', expected, 'induction rows', rows)
        a.clear()
    print('Last comparison from note 277: J and swap on 8 mod 12.')
    print('For the all-input proof in note 278 run bash formal/period/replay.sh')


if __name__ == '__main__':
    run(Path(sys.argv[1]).resolve())
