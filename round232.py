"""Frontier after the 47-bit family proofs, notes 228 to 232."""
import sys
from collections import Counter
import full229
import grade230
import heads228
import identity231
import wrappers231
from lift219 import check, read, emit, blc


def decide(src):
    proofs = []
    if v:=heads228.decide(src):
        proofs.append(v+"/228")
    if v:=full229.decide(src):
        proofs.append(v+"/229")
    if v:=identity231.decide(src):
        proofs.append(v+"/231")
    if v:=wrappers231.decide(src):
        proofs.append(v+"/231b")
    if pair:=grade230.recognize(src):
        check(not proofs)
        return "halt/230/"+str(pair[0])+"/"+str(pair[1])
    return ";".join(proofs)


def main(write=False):
    if not __debug__:
        raise ValueError("assertions required")
    heads228.verify()
    full229.controls()
    grade230.verify()
    wrappers231.verify()
    old = set(read("archive47/decisions")) | set(read("round218/transfer"))
    old.update(read("round219/hits227"))
    old.update(read("round219/copies49"))
    hits, remaining = [], []
    for n, folder, count in [(46,"round219/remaining46_227",5),
                             (47,"round219/remaining47",88),
                             (48,"rankings/remaining48",923),
                             (49,"round218/remaining49",586),
                             (50,"rankings/remaining50",4064)]:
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
    for r in hits:
        if r["bits"]==47:
            check(decide("01000010"+r["input"])=="")
            print(r["row"],r["proof"])
    print("still open",Counter(r["head"] for r in remaining))
    emit("hits232",hits,write)
    emit("remaining47_232",remaining,write)


if __name__=="__main__":
    main(sys.argv[1:]==["--write"])
