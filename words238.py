"""Two nonerasing word obstructions for 47 bits, note 238b."""
from blc import parse
from lift219 import check,read
from refine import bounded,lift
from extra234 import step,reduces,iterate

def lam3(b):
    return (((b,),),)

B=lam3((2,(1,0)))
F=((0,((0,B),0)),)
R=lam3((0,(0,(0,(1,2)))))
Q=(((0,R),0),)

def compose(a,b):
    return ((lift(a,1),(lift(b,1),0)),)

def E(a):
    return ((0,(0,(0,lift(a,1)))),)

def D(a):
    return (((0,(0,(0,(1,lift(a,2))))),),)

def classify(a):
    if a==F:
        return "X"
    if a==compose(B,B):
        return "P"
    if type(a) is int:
        return
    if len(a)==2 and a[0]==B:
        return {"P":"G","G":"P"}.get(classify(a[1]))
    if len(a)==1 and type(a[0]) is tuple and len(a[0])==2:
        u,v=a[0]
        if type(v) is tuple and len(v)==2 and v[1]==0:
            from refine import beta
            p,q=beta(u,0),beta(v[0],0)
            if compose(p,q)==a:
                return {("P","P"):"P",("P","X"):"X",("G","G"):"G"}.get(
                    (classify(p),classify(q)))

def product(a,b):
    # Strings end in an implicit R. None means a forbidden pair was reached.
    if b is None:
        return None
    if not a:
        return "D"+b
    if a[0]=="D":
        z=product(b,a[1:])
        return None if z is None else "E"+z
    if b.startswith("E"):
        check(len(a)>1 and len(b)>1)
        return None
    return iterate(lambda t:product(b,t),3,a[1:])

def decide(bits):
    t=parse(bits)
    for _ in range(10):
        if type(t) is int or not bounded(t):
            break
        if t==(Q,Q):
            return "full"
        if len(t)==2 and t[0]==F and classify(t[1])=="X":
            return "full"
        t=t[0] if len(t)==1 else step(t)
        if t is None:
            break

def verify():
    a,b=0,1
    check(reduces(((B,a),b),compose(a,b)))
    check(reduces((F,B),(B,compose(B,B))))
    check(reduces((compose(B,B),a),(B,(B,a))))
    check(reduces((F,a),(a,((a,B),a))))
    check(classify(compose(compose(B,B),F))=="X")
    check(reduces((R,a),D(a)))
    check(reduces((D(a),b),E((b,a))))
    check(reduces((E(a),b),(b,(b,(b,a)))))
    check(reduces((Q,Q),(Q,(Q,(Q,D(R))))))
    z=product(product("D",""),"D")
    check(z=="EDDDDDDED" and product(z,"")=="DDDDDDDDDED")
    check(product(product(z,""),z) is None)
    for src in ("01000001110110000110010110000000011110011101010",
                "01000110100001011000000001100110011001110111010"):
        check(decide(src)=="full")
        check(decide("01000010"+src) is None)
    reduces.cache_clear()

if __name__=="__main__":
    verify()
    for name in ("round219/remaining47_237","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
