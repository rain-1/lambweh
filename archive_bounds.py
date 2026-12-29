"""Quantitative screening of archived normalizers. See report 207."""
import csv
import argparse
import sys
from collections import Counter
from pathlib import Path

import blc
import eager_nf
import archive48
import benchmark49
import multiset_rank
import eta_transfer
import order_archive
import lazy_halt
from algebra import free
from refine import bounded, simplify
from nf_reduce import shrink


class Miss(Exception):
    """No conclusion."""


R = ('rigid',)
ANY = ('normal',)


def numeral(t):
    if (type(t) is tuple and len(t) == 1 and
            type(t[0]) is tuple and len(t[0]) == 1):
        v = t[0][0]
        n = 0
        while type(v) is tuple and len(v) == 2 and v[0] == 1:
            v = v[1]
            n += 1
        if n and v == 0:
            return n


class Actions:
    """Any count >= 4 retains its low two bits. No equality of hidden data."""

    def __init__(self):
        self.budget = 3000
        self.active = self.depth = 0

    def pay(self):
        self.budget -= 1
        if self.budget < 0:
            raise Miss

    @staticmethod
    def count(n):
        return n if n < 4 else 4 + n % 4

    def read(self, t, env):
        self.pay()
        if type(t) is int:
            return env[t]
        if len(t) == 2:
            return self.call(self.read(t[0], env), self.read(t[1], env))
        if n := numeral(t):
            return 'num', self.count(n)
        b, = t
        # A known lambda makes this a beta equation, even under a binder.
        if type(b) is tuple and len(b) == 2 and b[1] == 0 and 0 not in free(b[0]):
            f = self.read(b[0], (R,) + env)
            if f[0] not in ('rigid', 'normal'):
                return f
        return ('lam', b, env[:1 + max(free(t), default=-1)])

    def normal(self, a):
        self.pay()
        if a[0] in ('rigid', 'normal', 'num'):
            return
        if a[0] == 'padding':
            self.normal(a[1])
            return
        self.normal(self.call(a, R))

    def call(self, f, a):
        self.pay()
        if f == R:
            self.normal(a)
            return R
        if f == ANY:
            raise Miss
        if f[0] == 'lam':
            return self.read(f[1], (a,) + f[2])
        if f[0] == 'padding':
            if f[2] == 1:
                raise Miss
            return 'padding', f[1], f[2] - 1
        if f[0] == 'num':
            if a[0] == 'num':
                return 'num', self.count(a[1] ** f[1])
            if a[0] == 'iter':
                return 'iter', a[1], self.count(f[1] * a[2])
            return 'iter', a, f[1]
        _, g, n = f
        if n < 4:
            for _ in range(n):
                a = self.call(g, a)
            return a
        if g[0] == 'lam':
            body, k = g[1], 0
            while type(body) is tuple and len(body) == 1:
                k += 1
                body = body[0]
            if k and body == k:
                return 'padding', a, k * n
        self.active += 1
        self.depth = max(self.depth, self.active)
        out = self.orbit(a, g, n)
        self.active -= 1
        return out

    def orbit(self, a, g, n):
        states = [a]
        for j in range(1, 9):
            b = self.call(g, states[-1])
            for d in (1, 2, 4):
                if 0 <= j-d <= n and b == states[j-d]:
                    return states[j-d+(n-j)%d]
            states.append(b)
        # Discard the function structure only when all normal arguments
        # are sent to normalizable outputs. ANY can never be invoked.
        self.normal(a)
        self.normal(self.call(g, ANY))
        return ANY


def classify(t):
    if not bounded(t):
        return
    a = Actions()
    try:
        a.normal(a.read(t, ()))
        return a.depth
    except (Miss, RecursionError):
        pass


def versions(t):
    yield t
    s = shrink(t)
    if s != t:
        yield s
    for _ in range(6):
        try:
            u = simplify(t)
        except RecursionError:
            break
        if u == t:
            break
        yield u
        t = u


def read(name):
    with open(name) as f:
        return list(csv.DictReader(f))


def rankings():
    out = {}
    for folder in ('proofs', 'guided', 'deep'):
        for r in read('results/rankings/' + folder + '.csv'):
            ranks = list(map(int, r['ranks'].split(',')))
            path = [] if r['path'] == '-' else r['path'].split(',')
            b = r['input']
            if len(path) > 40 or max(ranks) > 1000:
                raise ValueError(b)
            if multiset_rank.validate(b, path, ranks) != 'halt':
                raise ValueError(b)
            out[b] = max(ranks)
    return out


def semantic(t):
    for j in range(6):
        b = blc.encode(t)
        if not bounded(t):
            break
        if proof := order_archive.check(b):
            d, k, context, kind = proof
            return f'{kind}/{j}/{k}/{context}/{d}'
        t = archive48.contract(t, True)


def route(n, i, r, proofs, ranks):
    b = r['input']
    t = blc.parse(b)
    if 'exceptional_goal' in r:
        if result := archive48.certify(n, i, r['exceptional_goal']):
            return result
    if b in proofs:
        return 'typed'
    if b in ranks:
        return 'multiset'
    shorter = eta_transfer.contract(t)
    if shorter != t and len(blc.encode(shorter)) <= 42:
        return 'eta'
    for u in versions(t):
        d = classify(u)
        if d is not None and d <= 2:
            return 'orbit'+str(d)
    if lazy_halt.search(t, cut=False, limit=50000):
        return 'lazy'
    if eager_nf.search(t, limit=50000):
        return 'eager'
    if proof := semantic(t):
        return proof
    if b.startswith('00') and b[2:] in (benchmark49.right_applications() |
            {'000100011010000110000101100000011100111010110',
             '0100010110100001101100001100000011001100111010'}):
        return 'earlier'
    if b == '01000101011010101000000001100111001111001111010':
        return 'stack204'
    raise ValueError(('no bound', n, i, b))


DIR = Path('results/archive47')
DEEP = {
    '010001101000010110000001110011100111010000110110': '204b',
    '010001101000011000010110000001110011100111010110': '205b',
    '010001101000011000010110011100000011100111010110': '205c',
    '010001101000010110000001110011101000011100110110': '206b',
}


def measure():
    proofs = benchmark49.typed_bounds()
    ranks = rankings()
    for n in (47, 48):
        for i, r in enumerate(read(DIR / f'{n}.csv'), 1):
            b = r['input']
            if len(b) != n:
                raise ValueError(b)
            yield n, b, 'archive', i, 'halt', route(n, i, r, proofs, ranks)

    for i, r in enumerate(read(DIR / 'transfers.csv'), 1):
        n = int(r['bits'])
        b = r['input']
        if r['full'] == 'diverge':
            method = r['evidence']
        elif b == benchmark49.WIKI47:
            method = 'wiki47'
        elif n == 47 and benchmark49.literal(blc.parse(b)):
            method = 'literal204'
        else:
            method = route(n, i, r, proofs, ranks)
        yield n, b, 'transfer', i, r['full'], method


def screen(n, used):
    for i, r in enumerate(read(f'results/rankings/remaining{n}.csv'), 1):
        b = r['input']
        if r['full'] != 'unknown' or b in used:
            continue
        for j, u in enumerate(versions(blc.parse(b))):
            d = classify(u)
            if d is not None:
                yield n, b, 'orbit', i, 'halt', f'orbit{d}/{j}' + (
                    '/' + DEEP[b] if b in DEEP else '')
                break


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('church', type=Path, help='Church Growth checkout at 71aad07')
    args = parser.parse_args()
    sys.path.append(str(args.church.resolve()))
    sys.setrecursionlimit(12000)
    out = csv.writer(sys.stdout, lineterminator='\n')
    out.writerow(['bits', 'input', 'panel', 'row', 'full', 'bound'])
    rows = list(measure())
    seen = {r[1] for r in rows}
    for n in (47, 48, 49):
        hits = list(screen(n, seen))
        if n == 48:
            deep = {b for _, b, _, _, _, m in hits if int(m.split('/')[0][5:]) > 2}
            if deep != DEEP.keys():
                raise ValueError(('deep cases changed', deep))
        if n == 47 and hits:
            raise ValueError('check new 47-bit comparisons')
        rows.extend(hits)
    if len({r[1] for r in rows}) != len(rows):
        raise ValueError('duplicate verdicts')
    out.writerows(rows)
    for n in (47, 48, 49):
        for source in ('archive', 'transfer', 'orbit'):
            part = [r for r in rows if r[0] == n and r[2] == source]
            if part:
                print(n, source, len(part), dict(Counter(r[5].split('/')[0] for r in part)),
                      file=sys.stderr)


if __name__ == '__main__':
    main()
