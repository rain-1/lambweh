"""Rebuild or check the companion tables for paper/frontier.md (after note 269)."""
import argparse
import csv
import io
from collections import Counter

import board258
import growth264
from lift219 import ROOT, blc, check, read
from panel262 import pending
from round269 import literal, population
from search260 import D, L, DIAGONAL, SPINE

DEST = ROOT / "paper270"


def leaders():
    mxdys = (DIAGONAL, ((0,(((0,D),1),)),))
    four = (((((0,0),0),0),),L)
    square = (DIAGONAL, (((0,L),0),))
    w = (SPINE, ((( (0,(0,1)),D),),))
    t = ((((0,1),D),),)
    melo = (DIAGONAL, ((0,(0,t)),))
    winner = blc.parse(growth264.SOURCE)
    terms = [mxdys, four, (mxdys,), square, w, winner, melo, (winner,)]
    strings = {n:blc.encode(t) for n,t in enumerate(terms,43)}
    for n,b in strings.items():
        check(len(b)==n and blc.encode(blc.parse(b))==b)
    check(strings[46]==board258.P)
    check(strings[47]=="01000101101010000001011001101100000011100111010")
    check(strings[49]=="0100011010000110011000000101101100000011100111010")
    check(strings[43]=="0100011010000110000101100000011100111010110")
    return strings


def write_or_check(name,rows,write):
    path = DEST / (name+".csv")
    text = io.StringIO()
    out = csv.DictWriter(text, list(rows[0]), lineterminator="\n")
    out.writeheader()
    out.writerows(rows)
    data = text.getvalue().encode()
    if write:
        DEST.mkdir(exist_ok=True)
        path.write_bytes(data)
    check(data == path.read_bytes())


def main(write=False):
    winners = leaders()
    panels = {44:{board258.A:("A","halt")},45:{board258.C:("C","halt")}}
    for n in (46,47,49):
        panels[n] = pending(n)
    for n in (48,50):
        panels[n] = {b:(r["row"],r["head"])
                     for b,r in read(f"archive50/remaining{n}_269").items()}
    special = read("round219/remaining46_227")
    # Positive counts at the last published baselines. These are inputs to
    # the reconciliation, not independent proofs of the earlier censuses.
    # Notes 197, 227, 257, 207, 214, 263 respectively.
    yes = {44:1567074167,45:2921437280,46:5473058886,47:10231985519,
           48:19198738350,49:35980634765,50:67618483069}
    transfers = ["round219/copies49"] + ["round219/hits"+str(i) for i in range(227,258,5)]
    changes = {b:r["full"] for path in transfers for b,r in read(path).items() if len(b)==49}
    check(Counter(changes.values())==dict(halt=8,diverge=108))
    check(read("round218/remaining49").keys()-changes.keys()==panels[49].keys())
    yes[49] += 8
    for b,r in read("archive50/hits269").items():
        yes[len(b)] += int(r["full"]=="halt")
    sizes,rows = [],[]
    for n,panel in sorted(panels.items()):
        check(winners[n] not in panel)
        copies = {"00"+b for b in panels.get(n-2,{})}
        check(copies <= panel.keys())
        for b,(row,head) in panel.items():
            t = blc.parse(b)
            check(len(b)==n and blc.encode(t)==b and not literal(t))
            check(head in ("halt","unknown"))
            if b in copies:
                check(head=="halt")
            rows.append(dict(input=b,bits=n,row=row,specialist=special.get(b,{}).get("specialist",""),
                             head=head,full="unknown",padded_from=b[2:] if b in copies else ""))
        reached = sum(v=="halt" for _,v in panel.values())
        total = blc.count("bits",n)
        sizes.append(dict(bits=n,closed=total,normalizes=yes[n],no_normal_form=total-yes[n]-len(panel),
                          open=len(panel),open_reaches_lambda=reached,open_head_unknown=len(panel)-reached,
                          padded=len(copies),with_literal=population(n),leader=winners[n]))
        print(*sizes[-1].values())
    check(len(rows)==5255 and sum(bool(r["padded_from"]) for r in rows)==898)
    write_or_check("holdouts",rows,write)
    write_or_check("sizes",sizes,write)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write",action="store_true")
    main(parser.parse_args().write)
