"""Reconcile the updates to the rankings snapshot in note 207 by exact source."""
import csv
import sys
from collections import Counter
from pathlib import Path

from archive_bounds import DIR, read, DEEP


def require(test, label):
    if not test:
        raise ValueError(label)


def index(rows):
    out = {}
    for r in rows:
        b = r['input']
        require(b not in out, ('duplicate', b))
        out[b] = r
    return out


def reconcile(n, old, baseline, expected):
    pending = index(r for r in read(f'results/rankings/remaining{n}.csv')
                    if r['full'] == 'unknown')
    require(len(pending) == old, (n, 'open panel'))
    def select(path):
        return [r for r in read(DIR / path) if int(r['bits']) == n]
    rows = select('bounds.csv')
    refs = index(rows)
    transfers = index(select('literal49.csv' if n == 49 else 'transfers.csv'))
    if n < 49:
        panel = read(DIR / f'{n}.csv')
        require(len(panel) == {47: 170, 48: 329}[n], 'shortlist size')
        for i, t in enumerate(panel, 1):
            r = refs[t['input']]
            require(r['panel'] == 'archive' and r['full'] == 'halt'
                    and int(r['row']) == i and r['bound'], t)
        require(set(transfers) == {b for b, r in refs.items()
                                   if r['panel'] == 'transfer'}, 'transfer set')
        require({b for b, r in refs.items() if r['panel'] == 'archive'}
                == set(index(panel)), 'archive set')
    orbits = {b for b, r in refs.items() if r['panel'] == 'orbit'}
    if n == 49:
        require(orbits <= transfers.keys(), 'check uncovered 49-bit scores')
    elif n == 48:
        require(DEEP.keys() <= orbits, 'deep cases missing')
    updates = orbits | transfers.keys()
    require(updates <= pending.keys(), 'not an open source')
    counts = Counter()
    for b in sorted(updates):
        prev = pending[b]['head']
        require(prev in ('halt', 'unknown'), b)
        full = transfers[b]['full'] if b in transfers else refs[b]['full']
        require(full in ('halt', 'diverge'), b)
        if b in transfers:
            require(transfers[b]['head_before'] == prev, b)
        if b in refs:
            require(full == refs[b]['full'], ('conflict', b))
        if b in orbits:
            require(full == 'halt', b)
        head = 'halt' if full == 'halt' else prev
        counts[full] += 1
        counts['head'] += head != prev
        yield (n, b, prev, head, full, transfers.get(b, {}).get('evidence', ''),
               refs.get(b, {}).get('bound', 'literal403'))
    require((counts['halt'], counts['diverge']) == expected, counts)
    print(n, baseline + counts['halt'], 'classified positives,', old-len(updates),
          'full open,', counts['head'], 'new head halts,',
          len(orbits & transfers.keys()), 'orbit overlaps', file=sys.stderr)


def main():
    out = csv.writer(sys.stdout, lineterminator='\n')
    out.writerow(['bits', 'input', 'head_before', 'head_after', 'full_after',
                  'transfer', 'bound'])
    for args in ((47, 484, 10231985479, (18, 19)),
                 (48, 1050, 19198738323, (27, 0)),
                 (49, 2078, 35980634652, (37, 30))):
        out.writerows(reconcile(*args))


if __name__ == '__main__':
    main()
