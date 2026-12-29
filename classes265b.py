"""Check every case of the four-type reduction lemma in note 265b."""
from blc import parse
from extra234 import reduces
from lift219 import read, check
from search260 import D
from constants265 import a, power

F = (((0,a(1,D,1,0)),),)
P = (power(F,16,0),)

rules = {
    ("A","A"):"A", ("W","A"):"A",
    ("F","A"):"S", ("A","S"):"S", ("W","S"):"S", ("W","D"):"S",
    ("A","W"):"W",
    ("F","W"):"C", ("W","W"):"C", ("S","W"):"C",
}
heads = {
    "A":["D",("D","A"),("F","A")],
    "S":[("D","S"),("F","A")],
    "W":["P",("D","W"),("F","W")],
    "C":[("F","W")],
    "D":["D"],
}


def types(t):
    if type(t)==str:
        out = {t}
        if t=="D":
            out.add("A")
        if t=="P":
            out.add("W")
    else:
        f,x = map(types,t)
        out = {r for (h,y),r in rules.items() if h in f and y in x}
    if "C" in out:
        out.add("W")
    if "S" in out:
        out.add("A")
    return out


def check265b():
    panel = {int(r["row"]):parse(b) for b,r in read("archive50/remaining48").items()}
    check(reduces(panel[717],(F,F)))
    check(reduces((F,F),((0,((F,P),0)),)))
    check(reduces(a(D,0,1),(0,(0,1))))
    check(reduces(a(F,0,1),(1,a(0,D,0,1))))
    check(reduces((P,0),power(F,16,0)))
    check("C" in types(("F","P")) and "C" in types(a("W","D","W")))
    for name in ("S","C"):
        for t in heads[name]:
            parent = "A" if name=="S" else "W"
            check(any(h[0]==t[0] and h[1] in types(t[1]) for h in heads[parent] if type(h)==tuple))
    for (op,y),result in rules.items():
        if op=="F":
            check((op,y) in heads[result])
            continue
        for t in heads[op]:
            if t=="D":
                check(("D",y) in heads[result])
                continue
            if t=="P":
                rhs = power("F",16,y)
            else:
                h,x = t
                rhs = (x,(x,y)) if h=="D" else (y,a(x,"D",x,y))
            check(result in types(rhs))


if __name__=="__main__":
    check265b()
    print("48:717 full divergence, four type classes checked")
