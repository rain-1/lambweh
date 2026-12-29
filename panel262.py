"""Identify new positive sources and test the extra 50-bit comparisons, note 262."""
import csv
import sys
from pathlib import Path
from collections import Counter
import archive_bounds as ab
from archive48 import contract, D, M
from lift219 import read, blc, check
from refine import beta
from search260 import verify


def pending(n):
    used = set(read("archive47/decisions")) | set(read("round218/transfer"))
    used.update(read("round219/copies49"))
    for j in range(227,258,5):
        used.update(read("round219/hits"+str(j)))
    panel = {46:"round219/remaining46_227",47:"round219/remaining47_257",
             49:"round218/remaining49"}.get(n, "rankings/remaining"+str(n))
    out = {s:(int(r.get("row",i)),r["head"]) for i,(s,r) in enumerate(read(panel).items(),1)
           if s not in used and r["full"]=="unknown"}
    check(len(out)==(5,3,907,489,4013)[n-46])
    return out


def root(t):
    return beta(t[0][0],t[1])


def equations(rows):
    j = (((0,D),((0,1),)),)
    f = ((0,(((0,D),1),)),)
    for op, i, k, m, n in [(j,568,1291,1862,2856),(f,576,1300,1868,2864)]:
        check(root(rows[i][0])==((op,op),0))
        check(root(rows[k][0])==(0,(op,op)))
        check(root(rows[m])==((op,(op,)),op))
        check(root(rows[n])==(op,(op,(op,))))
        t = (op,(op,))
        for _ in range(12):
            if t==op:
                break
            t = contract(t,False)
        check(t==op)
    for i,op in [(2042,j),(2055,f)]:
        check(root(rows[i])==((op,op),(op,)))
    for i,k in [(847,797),(849,799),(975,899),(987,914)]:
        b = list(read("rankings/remaining48"))[k-1]
        check(blc.encode(rows[i])=="00"+b)

    g = ((0,(0,D)),)
    z = (((0,),),)
    for i,a in [(1643,z),(1649,((g,),))]:
        check(root(rows[i])==(((g,g),g),a))
    check((root(rows[5041][0]),rows[5041][1])==(((g,g),g),z))
    for a,b in [(z,((0,),)),(((0,),),(0,)),((0,),D),(((g,),),(g,)),((g,),g)]:
        t = (g,a)
        for _ in range(5):
            if t==b:
                break
            t = contract(t,False)
        check(t==b)
    t = ((((1,(1,(2,(2,0)))),),),)
    x = (t,t)
    y = (t,x)
    v = ((0,(0,t)),)
    check(rows[4756]==(M,v))
    check(root((v,t))==y and root((v,y))==(y,(y,t)))
    check(root((root((t,0)),1))==((2,(2,(1,(1,0)))),))
    check(root((root((t,t)),0))==((1,(1,(t,(t,0)))),))


def word_test():
    """Row 4756. Keep U payloads as nested tuples, N is an undecorated neutral."""
    T, N = 0, 1

    def scan(s):
        x = (N,)
        for c in reversed(s):
            if c == T:
                x = (x,)
            elif c == N:
                yield x
                x = (N,)
            else:
                x = x + x + c + c
        yield x

    def depth(s):
        return max([0] + [1 + depth(c) for c in s if isinstance(c, tuple)])

    def good(s):
        run = 0
        for i,c in enumerate(s):
            if c == T:
                run += 1
                if i == 0 or s[i-1] not in (T,N) or run > 8:
                    return False
            else:
                run = 0
                if c != N and not good(c):
                    return False
        return bool(s)

    def x(s):
        return s + s + (T,T)

    z = (N,)
    for _ in range(4):
        z = x(z)
    v = ((z,),)
    words = {((x(x(v)),),)}
    for _ in range(3):
        words = {r for s in words if s != (N,) for r in scan(s)}
    check(sorted((len(s),depth(s)) for s in words) == [(1,0),(10,12),(10,24)])
    check(all(good(s) for s in words))


def compare(church):
    sys.setrecursionlimit(12000)
    sys.path.append(str(church.resolve()))
    panel = pending(50)
    rows = {i:blc.parse(b) for b,(i,_) in panel.items()}
    equations(rows)
    word_test()
    verify()
    extra = {1643:"constant",1649:"constant",5041:"constant",2055:"third-copy"}
    deep = {568,576,847,849,975,987,1291,1300,1862,1868,2042,2856,2864,4326,4332}
    with (church/"results/semantic-overlap.csv").open() as fp:
        semantic = {r["input"] for r in csv.DictReader(fp) if len(r["input"])==50}
    check(len(semantic)==40 and semantic<=panel.keys())
    hits = Counter()
    for b,(i,h) in panel.items():
        t = rows[i]
        proof = []
        if i in extra:
            proof.append(extra[i])
        for j,u in enumerate(ab.versions(t)):
            d = ab.classify(u)
            if d is not None:
                check((d>3)==(i in deep) and (d<=3 or j==0))
                proof.append(f"orbit{d}/{j}")
                hits["orbit"]+=1
                if d>3:
                    hits["deep"]+=1
                break
        if b in semantic:
            if i==4756:
                proof.append("doubles")
            else:
                p = ab.semantic(t)
                check(p)
                proof.append(p)
                hits["order"]+=1
        if proof:
            verdict = "diverge" if i==2055 else "halt"
            hits[verdict]+=1
            yield b,i,h,verdict,";".join(proof)
    print(hits,file=sys.stderr)
    check(hits==dict(orbit=39,deep=15,order=39,halt=74,diverge=1))


if __name__=="__main__":
    out = csv.writer(sys.stdout,lineterminator="\n")
    out.writerow(["input","row","head_before","full","proof"])
    out.writerows(compare(Path(sys.argv[1])))
