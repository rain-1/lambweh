"""Frontier after the 47-bit family proofs, notes 233 to 237."""
import sys
from collections import Counter
import heads233, word233, full234, extra234, grade235, layers236
from lift219 import check, read, emit


def decide(src):
    proofs = []
    for layer, test in [('233',heads233), ('233b',word233), ('234',full234),
                        ('234b',extra234), ('235',grade235)]:
        if v:=test.decide(src):
            proofs.append(v+'/'+layer)
    if v:=layers236.decide(src):
        proofs.append(v.split('/')[0]+'/236/'+v.split('/')[1])
    check(len({p.startswith('halt/') for p in proofs})<=1)
    return ";".join(proofs)


def main(write=False):
    if not __debug__:
        raise ValueError("assertions required")
    heads233.verify()
    word233.verify()
    full234.controls()
    extra234.controls()
    check(grade235.certified(1) and grade235.certified(2))
    layers236.verify()
    old = set(read("archive47/decisions")) | set(read("round218/transfer"))
    old.update(read("round219/hits227"))
    old.update(read("round219/copies49"))
    old.update(read("round219/hits232"))
    hits, remaining = [], []
    for n, folder, count in [(46,"round219/remaining46_227",5),
                             (47,"round219/remaining47_232",74),
                             (48,"rankings/remaining48",910),
                             (49,"round218/remaining49",565),
                             (50,"rankings/remaining50",4034)]:
        stats = Counter()
        for i,(src,r) in enumerate(read(folder).items(),1):
            if src in old or r["full"]!="unknown":
                continue
            check(len(src)==n)
            proof=decide(src)
            stats[proof]+=1
            if proof:
                full="halt" if proof.startswith("halt/") else "diverge"
                head="diverge" if "head/" in proof else "halt" if full=="halt" else r["head"]
                check(head==r["head"] or r["head"]=="unknown")
                hits.append(dict(input=src,bits=n,row=r.get("row",i),head=head,full=full,proof=proof))
            elif n==47:
                remaining.append(r)
        check(sum(stats.values())==count)
        print(n, stats, flush=True)
    by_source = {r["input"]: r for r in hits}
    check(len(by_source)==len(hits))
    for r in hits:
        if r["bits"]==47:
            check(by_source["00"+r["input"]]["full"]==r["full"])
            check(decide("01000010"+r["input"])=="halt/233b")
            print(r["row"],r["proof"])
    print("still open",Counter(r["head"] for r in remaining))
    emit("hits237",hits,write)
    emit("remaining47_237",remaining,write)


if __name__=="__main__":
    main(sys.argv[1:]==["--write"])
