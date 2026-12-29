"""Audit full-normalization coverage for literal Church numerals through 50 bits."""
import argparse
from collections import Counter
from functools import cache

import binary264
import blocks266
import board258
import classes265b
import constants265
import cycle267
import growth264
import pusher268
import synthesize264
from benchmark49 import literal, NUMERALS
from lift219 import blc, read, check
from panel262 import pending
from round263 import emit


@cache
def avoiding(n, depth):
    if n < 2:
        return 0
    return (int(n <= depth+1) + avoiding(n-2,depth+1)
            + sum(avoiding(i,depth)*avoiding(n-2-i,depth) for i in range(2,n-3))
            - int(n in range(16,51,5)))


def population(n):
    return blc.count("bits",n) - avoiding(n,0)


def solve():
    votes = {}

    def add(key, status, note):
        check(key not in votes and status in ("head","full","halt"))
        votes[key] = status,note

    growth264.verify()
    synthesize264.verify()
    for i,status in binary264.decisions().items():
        add((48,i),status,"264")
    constants265.check265()
    for status,group in [("head",constants265.HEAD), ("full",constants265.FULL),
                         ("halt",constants265.HALT)]:
        for i in group:
            add((50,i),status,"265")
    classes265b.check265b()
    add((48,717),"full","265b")
    for mod,note in [(blocks266,"266"),(cycle267,"267"),(pusher268,"268")]:
        for key,status in mod.verify().items():
            add(key,status,note)
    return votes


def main(write=False):
    check({len(blc.encode(t)) for t in NUMERALS} == set(range(16,51,5)))
    check([population(n) for n in range(44,51)]==
          [972299,1712425,3377773,6070339,11834798,21600213,41784125])
    check(sum(map(population,range(51)))==88431315)
    for n in range(44,51):
        print(n,"literal population",population(n))
    print("total through 50",sum(map(population,range(51))))
    panels = {44:{board258.A},45:{board258.C},46:set(pending(46)),47:set(pending(47)),
              49:set(pending(49))}
    votes = solve()
    hits = []
    remaining = {}
    counts = Counter()
    for n in (48,50):
        base = read(f"archive50/remaining{n}")
        remaining[n] = []
        if n==48:
            upper = read("archive50/remaining50")
        for b,r in base.items():
            i = int(r["row"])
            check(r["full"]=="unknown" and int(r["bits"])==len(b)==n)
            t = blc.parse(b)
            check(blc.encode(t)==b)
            if not literal(t):
                remaining[n].append(r)
                continue
            status,note = votes.pop((n,i))
            if n==48:
                u = upper["00"+b]
                check(u["head"]=="halt")
                key = 50,int(u["row"])
                inherited = "halt" if status=="halt" else "full"
                if key in votes:
                    check(votes[key][0]==inherited)
                votes[key] = inherited,f"pad48/{i}/{note}"
            old = r["head"]
            head = "diverge" if status=="head" else "halt"
            check(old=="unknown" or old==head)
            full = "halt" if status=="halt" else "diverge"
            counts[n,status]+=1
            hits.append(dict(input=b,bits=n,row=i,head_before=old,head=head,full=full,proof=note))
        panels[n] = {r["input"] for r in remaining[n]}
        print(n,"open",len(panels[n]),Counter(r["head"] for r in remaining[n]))
    print("new", counts)
    check(counts=={(48,"halt"):2,(48,"head"):6,(48,"full"):2,
                   (50,"halt"):6,(50,"head"):12,(50,"full"):11})
    check(not votes and len(hits)==39)
    check(all(not literal(blc.parse(b)) for group in panels.values() for b in group))
    check(all({"00"+b for b in panels[n]} <= panels[n+2] for n in range(44,49)))
    check([len(panels[n]) for n in range(44,51)]==[1,1,5,3,888,489,3868])
    emit("hits269",hits,write)
    for n in remaining:
        emit(f"remaining{n}_269",remaining[n],write)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write",action="store_true")
    main(parser.parse_args().write)
