"""Join the new results against unfiltered source row numbers. See note 263."""
import argparse
from collections import Counter
import csv
import io
import json

import benchmark49
import search260
from lift219 import ROOT, blc, check, read
from panel262 import pending, word_test


def emit(name, rows, write):
    path = ROOT / "archive50" / (name + ".csv")
    data = io.StringIO()
    out = csv.DictWriter(data, rows[0].keys(), lineterminator="\n")
    out.writeheader()
    out.writerows(rows)
    raw = data.getvalue().encode()
    if write:
        path.write_bytes(raw)
    elif raw != path.read_bytes():
        raise ValueError(f"{path} differs from replay")


def main(write=False):
    search260.verify()
    word_test()
    extra = read("archive50/panel")
    sources = {n:pending(n) for n in range(46,51)}
    check(extra.keys() <= sources[50].keys() and len(extra)==75)
    hits = []
    remaining = {}
    counts = Counter()
    for n, panel in sources.items():
        open_rows = {}
        for b,(i,h) in panel.items():
            term = blc.parse(b)
            check(len(b)==n and blc.encode(term)==b and h in ("unknown","halt"))
            v = search260.decide(b)
            proof = ""
            if b in extra:
                r = extra[b]
                check(v is None and int(r["row"])==i and r["head_before"]==h)
                proof = r["proof"]
                v = "head" if i==2055 else "halt"
                check((proof=="third-copy") == (i==2055))
                check(r["full"]==("diverge" if v=="head" else "halt"))
            elif v is not None:
                check(v in ("head","full","halt"))
                if v=="halt":
                    proof = "melo-variant"
                elif term in search260.RETURN.values():
                    proof = "return"
                else:
                    proof = "stack"
            if v=="head":
                check(h=="unknown")
            head = {"head":"diverge","halt":"halt"}.get(v,h)
            full = "unknown" if v is None else "halt" if v=="halt" else "diverge"
            data = dict(input=b,bits=n,row=i,head_before=h,head=head,full=full,proof=proof)
            if v is None:
                open_rows[b] = data
            else:
                counts[n,v] += 1
                hits.append(data)
        remaining[n] = open_rows
        if n>=48:
            check(all("00"+b in open_rows for b in remaining[n-2]))
        if n in (48,50):
            reached = sum(r["head"]=="halt" for r in open_rows.values())
            literals = sum(benchmark49.literal(blc.parse(b)) for b in open_rows)
            check((len(open_rows),reached,literals)==
                  ((898,491,10) if n==48 else (3897,2391,29)))
            print(n, "open", len(open_rows), "reaches lambda", reached,
                  "head open", len(open_rows)-reached, "literal", literals)
    check(counts=={(48,"head"):3,(48,"full"):6,(50,"halt"):75,
                   (50,"head"):27,(50,"full"):14})
    pos = 67618482994 + counts[50,"halt"]
    neg = 309600931 + counts[50,"head"] + counts[50,"full"]
    check(pos + neg + len(remaining[50]) ==
          json.loads((ROOT/"sweep/summary50.json").read_text())["total"])
    print("new", counts)
    print("50 positive", pos, "negative", neg)
    emit("hits", hits, write)
    for n in (48,50):
        emit("remaining"+str(n), list(remaining[n].values()), write)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    main(parser.parse_args().write)
