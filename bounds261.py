"""Quantitative filters on the 50-bit positive archive. See note 261."""
import argparse
from collections import Counter
from functools import cache
import csv
from pathlib import Path
import sys

import archive48
import archive_bounds as ab
import benchmark49
import blc
import board258
import eager_nf
import eta_transfer
import full234
import grade230
import lazy_halt
from lift219 import check, read
from nf_reduce import goals


def induction(t):
    """Count nested induction rules. Retry on compatible beta reducts."""
    d = archive48.depth(t)
    if d is not None and d <= 3:
        return f'iter{d}/direct'
    seen = {t}
    for parallel, limit in ((False, 12), (True, 6)):
        u = t
        for j in range(1, limit + 1):
            u = archive48.contract(u, parallel)
            if len(blc.encode(u)) > 256:
                break
            if u in seen:
                continue
            seen.add(u)
            d = archive48.depth(u, 300)
            if d is not None and d <= 3:
                return f'iter{d}/{"parallel" if parallel else "normal"}/{j}'


@cache
def padded48():
    return {"00"+s for s,r in read("archive47/bounds").items()
            if len(s)==48 and r["full"]=="halt"}


def route(r, proofs, ranks):
    b = r['input']
    t = blc.parse(b)
    check(len(b) == 50 and blc.encode(t) == b)
    if b == board258.T:
        return 'triple'
    if blc.encode(ab.shrink(t)) == "0100011010000110000101100000011100111010110":
        return 'mxdys43'
    if b in padded48():
        return 'padded48'
    g = r['exceptional_goal']
    check(list(map(blc.encode, goals(t))) == [g])
    if result := induction(blc.parse("00"+g)[0]):
        return result
    if b in proofs:
        return 'typed'
    if b in ranks:
        return 'multiset'
    shorter = eta_transfer.contract(t)
    if shorter != t and len(blc.encode(shorter)) <= 44 and blc.encode(shorter) != board258.A:
        return 'eta'
    for i, u in enumerate(ab.versions(t)):
        d = ab.classify(u)
        if d is not None and d <= 3:
            return f'orbit{d}/{i}'
    if fact := lazy_halt.search(t, cut=False, limit=50000):
        check(not fact['cuts'] and fact['closures'] <= 50000)
        return 'lazy'
    if fact := eager_nf.search(t, limit=50000):
        check(fact['nodes'] <= 50000)
        return 'eager'
    if proof := ab.semantic(t):
        return proof


def extras():
    full234.controls()
    prices = {}
    for number in range(227,258,5):
        for b,r in read(f'round219/hits{number}').items():
            if len(b) != 50 or r['full'] != 'halt':
                continue
            if number == 232:
                check(grade230.recognize(b) == (69052,0))
                method = 'grade230/69052'
            else:
                check(number == 237)
                (i,j), t = full234.recognize(b)
                check((i,j)==(1,0))
                src = blc.parse(b)
                check(t == full234.beta(src[0][0], src[1]))
                n = 2 ** full234.index(t,2)
                check(n in (256,65536))
                if n not in prices:
                    lo = full234.logscore(i,j,n,False)
                    check(lo == full234.logscore(i,j,n,True))
                    prices[n] = lo
                method = f'reset234/{n}/{prices[n]}'
            yield f'hits{number}', int(r['row']), b, method


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('church', type=Path, help='Church Growth checkout at 71aad07')
    args = parser.parse_args()
    sys.path.append(str(args.church.resolve()))
    sys.setrecursionlimit(12000)
    proofs = benchmark49.typed_bounds()
    ranks = ab.rankings()
    out = csv.writer(sys.stdout, lineterminator='\n')
    out.writerow(['panel','row','input','bound'])
    stats = Counter()
    seen = set()
    panel = ab.read('results/archive50/50.csv')
    check(len(panel)==1483)
    for i,r in enumerate(panel,1):
        b = r['input']
        check(b not in seen)
        seen.add(b)
        m = route(r,proofs,ranks)
        if not m:
            raise ValueError(("missing size comparison", i, b))
        stats[m.split('/')[0]] += 1
        out.writerow(('archive',i,b,m))
    later = list(extras())
    check(len(later)==6 and len({r[2] for r in later}-seen)==6)
    out.writerows(later)
    print(stats,file=sys.stderr)
    check(stats['triple']==1 and panel[1014]['input']==board258.T)


if __name__ == '__main__':
    main()
