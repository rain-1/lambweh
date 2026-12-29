"""Bounds and score checks on the 14 positive reverse transfers. Note 219."""
from itertools import product
import gzip

from lift219 import ROOT, blc, read, check, emit
from normal_size import trees
import runtime_iter49 as it
import runtime_readback49 as rr

A = (( (1, ((1, (1, 0)),)), ),)
F = (((0, A), 0),)
D = (( (1, (1, 0)), ),)
WIN = (( (0, (0, 0)), ), F)


def price(word):
    # The word starts with F and is composed on a fresh variable.
    check(word.startswith("F"))
    s, v, j = 2, 1, 0
    for letter in word[::-1]:
        if letter == "D":
            j += 1
            continue
        check(letter == "F")
        m = 1 << j
        extra = 4 if not j else m*v + 4*m + 6
        s, v, j = 2*m*s + len(blc.encode(A)) + extra, 2*m*v, 0
    return s+2


def controls():
    check(len(blc.encode(A)) == 23)
    for k in range(6):
        for tail in product("FD", repeat=k):
            v = 0
            for letter in tail[::-1]:
                v = (F if letter=="F" else D, v)
            check(trees(((F, v),)).bits == price("F"+"".join(tail)))

    def act(p,x):
        for a in p[::-1]:
            x = x+"D" if a == "A" else x+x
        return x

    check(act("AAD","F") == "FFDD")
    x = "AAAA"
    x = act(act(x, "A"), x)
    check(x == "A"*64+"D")
    check(act(x, "A") == "AA"+"D"*64)
    check(act("DD","FFDD") == "FFDD"*4)
    check(act(x, "F") == "FF"+"D"*64)


def endo(key, recipe):
    name, line, tag = next(m.split("/") for m in recipe.split(";") if m.endswith("/BEndo"))
    with gzip.open(ROOT/"runtime49"/(name+".certs.gz"), "rt") as fp:
        raw = next(x for i, x in enumerate(fp, 1) if i == int(line))
    tokens = raw.split()
    check(tokens[:2] == [tag,key] and len(raw)<2**18)
    check(all(u.isdigit() or u in "S L T C a c e l t v nb nc nl al as".split()
              for u in tokens[2:]))
    return len(raw)


def main(write=False):
    controls()
    orig = read("runtime49/ledger")
    rows = []
    for src,r in read("round219/positive47").items():
        key = "00"+src
        rec = orig[key]
        check(rec["full"]=="halt" and rec["row"]==r["padded_row"])
        row = int(r["row"])
        if rec["iterate"]:
            a = it.search(blc.parse(src))
            check(a and a[-3:-1] == ("T",0))
            base, index = a[0], a[-1]
            check((base,index) in [(2,"g1(32767)"),(2,"g1(127)"),(3,"g1(40)")]
                  or (base == 2 and index.isdigit() and int(index)<10**12))
            method, value = "iterate", f"{11+4*base}+{4*base}*{index} (r={base})"
        elif "BEndo" in rec["direct"]:
            method, value = "no conversion", str(endo(key, rec["direct"]))+" certificate bytes"
        elif "BDem" in rec["direct"]:
            _, ans = rr.replay(src, "dual")
            lo, hi = rr.bounds(ans)
            check(hi < 2**600)
            method = "readback"
            value = str(ans) if type(ans)==int else f"2^{lo} <= bits < 2^{hi}"
        else:
            check(blc.encode(WIN) == src and row == 267)
            method, value = "word", "H6 < bits < H7"
        rows.append(dict(input=src,row=row,method=method,detail=value))
        print(row, method, value[:60])
    check(len(rows)==14 and sum(r["method"]=="word" for r in rows)==1)
    emit("scores47", rows, write)


if __name__ == "__main__":
    import sys
    sys.setrecursionlimit(75000)
    main(sys.argv[1:] == ["--write"])
