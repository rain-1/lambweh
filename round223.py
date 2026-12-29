"""Join the two full frontiers and check their proofs. Run without -O."""
from collections import Counter
import csv
import sys
import cycle223
import deeper46
import heads46
import search222
from lift219 import ROOT, blc, check, emit, read


def smaller():
    with (ROOT/"formal/45/eight/ledger.csv").open() as fp:
        answers = {r["bits"]:(r["lean_full"],"Eight/"+r["old_row"])
                   for r in csv.DictReader(fp)}
    for src, label in [
        ("010001100110100001100000011110000101110101110","189"),
        ("010001101000010110000001111001111000111000110","184")]:
        check(answers[src][0]=="unknown")
        answers[src] = "diverge", label
    return answers


def main(write=False):
    if not __debug__:
        raise ValueError("assertions required")
    earlier = smaller()
    heads46.verify()
    search222.controls()
    cycle223.e.controls()
    deeper46.prove()
    witnesses = {
        44: ("plain0", ("strict",2284,212,21)),
        427: ("d5", ("guarded",4718,877,1)),
        453: ("src", ("strict",11143,115,103)),
    }
    ledger = []
    for n, folder, count in [(46,"round218/remaining46",9),(47,"round219/open47",107)]:
        rows = read(folder)
        check(len(rows)==count)
        for src, r in rows.items():
            t = blc.parse(src)
            check(len(src)==n and blc.encode(t)==src and r["full"]=="unknown")
            head, full, proof = r["head"], "unknown", []
            i = int(r.get("specialist") or r["row"])
            if src.startswith("00") and src[2:] in earlier:
                check(t==(blc.parse(src[2:]),) and head=="halt")
                full, label = earlier[src[2:]]
                if full!="unknown":
                    proof.append("45/"+label)
            if verdict := heads46.decide(src):
                proof.append(verdict+"/220")
            if src=="0100010110101000010110000000011111001111011010":
                check(i==5 and head=="halt")
                proof.append("full/221")
            if verdict := search222.decide(src):
                proof.append(verdict+"/222")
            if n==47 and i in witnesses:
                how, expected = witnesses.pop(i)
                goal = dict(cycle223.variants(t))[how]
                check(cycle223.e.decide(goal,12000,5000)==expected)
                proof.append("full/cycle/"+how)
            if any(p.startswith(("head/","full/")) for p in proof):
                check(full!="halt")
                full = "diverge"
            if any(p.startswith("head/") for p in proof):
                check(head=="unknown")
                head="diverge"
            check(bool(proof)==(full!="unknown"))
            ledger.append(dict(input=src,bits=n,row=r["row"],specialist=r.get("specialist",""),
                               head_before=r["head"],head=head,full=full,proof=";".join(proof),
                               padded_row=r.get("padded_row","")))
        current = ledger[-count:]
        print(n, Counter((r["head"],r["full"]) for r in current))
        print([(r["specialist"] or r["row"],r["proof"]) for r in current if r["proof"]])
        emit("remaining"+str(n),[r for r in current if r["full"]=="unknown"],write)
    check(not witnesses)
    emit("ledger",ledger,write)
    larger = read("round218/remaining49")
    copies = []
    for r in ledger:
        if r["bits"]==47 and r["proof"]:
            src = "00"+r["input"]
            p = larger[src]
            check(p["row"]==r["padded_row"] and p["head"]=="halt" and p["full"]=="unknown")
            copies.append(dict(input=src,row=p["row"],row47=r["row"],head="halt",full=r["full"]))
    emit("copies49",copies,write)
    print("49",len(larger)-len(copies),"open")


if __name__=="__main__":
    main(sys.argv[1:]==["--write"])
