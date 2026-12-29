"""Frontier after the 47-bit family proofs, notes 253 to 257."""
import sys
from collections import Counter
import heads253, full254, copier256
from lift219 import check, read, emit

METHODS = [('253',heads253), ('254',full254), ('256',copier256)]


def decide(src):
    proofs = []
    for layer, test in METHODS:
        if v:=test.decide(src):
            check(v in ("head", "halt", "full"))
            proofs.append(v+'/'+layer)
    check(len({p.startswith('halt/') for p in proofs})<=1)
    return ";".join(proofs)


def main(write=False):
    if not __debug__:
        raise ValueError("assertions required")
    for _,test in METHODS:
        test.verify()
    old = set(read("archive47/decisions")) | set(read("round218/transfer"))
    old.update(read("round219/hits227"))
    old.update(read("round219/copies49"))
    old.update(read("round219/hits232"))
    old.update(read("round219/hits237"))
    old.update(read("round219/hits242"))
    old.update(read("round219/hits247"))
    old.update(read("round219/hits252"))
    hits, remaining = [], []
    for n, folder, count in [(46,"round219/remaining46_227",5),
                             (47,"round219/remaining47_252",6),
                             (48,"rankings/remaining48",907),
                             (49,"round218/remaining49",492),
                             (50,"rankings/remaining50",4013)]:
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
            check(decide("01000010"+r["input"])=="")
            print(r["row"],r["proof"])
    print("still open",Counter(r["head"] for r in remaining))
    emit("hits257",hits,write)
    emit("remaining47_257",remaining,write)


if __name__=="__main__":
    main(sys.argv[1:]==["--write"])
