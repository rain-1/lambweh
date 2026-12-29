"""Inductive bounds for one-argument demand and iterator blocks. Note 266."""
from functools import cache

from archive_bounds import numeral as positive
from blc import encode, parse
from extra234 import K, iterate, lift, reduces, step
from induction import split
from lift219 import check, read
from refine import bounded
from search260 import numeral, D


I = (0,)
M = ((0,0),)


@cache
def block(f):
    """Return k in {0,1} if f P_j diverges on k operands for every j>=1."""
    if type(f)!=tuple or len(f)!=1:
        return
    body = f[0]
    h,args = split(body)
    if h!=0 or not args:
        return
    # Possible results for F applied to positive numerals, identity and
    # constant numerals. An unknown column is omitted.
    table = {}
    # W_0 and W_1 are represented by integers. None means unknown.

    def product(a,b,k):
        if a=="I":
            return b
        if a=="K":
            return "N"
        if a=="N" and b in ("I","K","N","P"):
            return b
        if a=="P":
            if b=="P":
                return k
            if type(b)==int:
                return 0
            return table.get(b)
        if type(a)==int:
            return 0
        if a=="N" and type(b)==int:
            return 1

    def interpret(t,x,k=None):
        if t==0:
            return x
        if type(t)==int:
            return
        if t==I:
            return "I"
        if positive(t):
            return "N"
        if len(t)==1:
            if positive(t[0]):
                return "K"
            return
        return product(interpret(t[0],x,k),interpret(t[1],x,k),k)

    if interpret(body,"N")=="N":
        table["N"]="N"
    for tag in ("I","K"):
        b = interpret(body,tag)
        if tag==b or (b=="N" and "N" in table):
            table[tag]=b
    for k in (0,1):
        if interpret(body,"P",k)==k:
            return k


def demand(t,fuel=12,head=True):
    """0 proves weak-head divergence. 1 proves absence of a full normal form."""
    while fuel>0 and bounded(t):
        fuel-=1
        f,args = split(t)
        if type(f)==int:
            for a in args:
                if demand(a,fuel,False) is not None:
                    return 1
            return
        if not args:
            t=f[0]
            head=False
            continue
        if f==args[0] and (k:=block(f)) is not None:
            return 0 if head and len(args)>k else 1
        t=step(t)


def fan(x):
    return (((0,0),lift(x,1)),)


def frame(x):
    z = lift(x,1)
    return (((z,K(D)),(z,0)),)


FOUR = (((0,K(fan(0))),D),)
NEXT = ((0,frame(0)),)
A = (((0,(0,D)),(0,0)),)
B = K(A)
ERASED = ((((0,0),0),),B)


def check_extra():
    check(block(A)==1)
    check(reduces(ERASED,(A,A)))
    check(reduces((NEXT,K(D)),D))
    check(reduces((NEXT,0),(0,frame(0))))
    check(reduces((frame(0),1),((0,K(D)),(0,1))))
    check(reduces((FOUR,FOUR),iterate(lambda y:(FOUR,y),4,D)))
    check(reduces((FOUR,fan(0)),(((0,0),fan(0)),D)))
    check(reduces((fan(0),1),((1,1),0)))
    for n in range(1,6):
        x=numeral(n)
        check(reduces((FOUR,x),fan(x)))
        check(len(encode(x))==5*n+6)
    for n,m in [(1,1),(2,1),(2,2)]:
        check(reduces((fan(numeral(n)),numeral(m)),numeral(n**(m**m))))

def decide(bits):
    t = parse(bits)
    if t==(M,FOUR):
        return "halt"
    if t==(M,NEXT) or t==ERASED:
        return "full"
    v = demand(t)
    return {0:"head",1:"full"}.get(v)


def verify():
    check_extra()
    check(block(M)==0)
    for test in (I, D, K(D), ((0,I),), ((0,K(D)),)):
        check(block(test) is None)
    check(demand((K(I),(M,A))) is None)
    check(demand(((A,A),I))==0)
    check(demand((D,(M,A)),fuel=1) is None)
    expected = {(48,218):"full",(50,263):"full",(50,2182):"full",
                (50,3609):"halt",(50,4179):"full"}
    expected.update({(50,i):"head" for i in (3515,3879,3900,4717)})
    found = {}
    for n in (48,50):
        for b,r in read(f"archive50/remaining{n}").items():
            if v:=decide(b):
                check(v!="head" or r["head"]=="unknown")
                found[n,int(r["row"])] = v
    check(found==expected)
    return found


if __name__=="__main__":
    print(verify())
