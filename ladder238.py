"""Hereditary subterms for row 222. Lambweh note 238c."""
from blc import parse
from refine import bounded, lift
from extra234 import step, K, reduces
from lift219 import read, check

def L(x):
    return (((1,(1,(lift(x,2),0))),),)

U=((((0,0),),L(0)),)
S=U,U

def expand(x,y,z):
    def r(t):
        return ((x,y),((x,y),(x,t)))
    return r(r((x,z)))

def contains(t,x):
    return t==x or type(t) is tuple and any(contains(v,x) for v in t)

def relevant(t):
    if type(t) is int:
        return True
    if len(t)==1:
        from refine import beta
        if K(beta(t[0],0))==t:
            return False
    return all(map(relevant,t))

def hereditary(x):
    while type(x) is tuple and len(x)==2:
        if x[0]==S:
            return True
        if type(x[0]) is not tuple or len(x[0])!=2 or x[0][0]!=U:
            break
        x=x[0][1]
    return False

def decide(bits):
    t=parse(bits)
    for _ in range(12):
        if not bounded(t) or type(t) is int:
            return None
        if t in ((U,K(U)),(U,S)):
            return "full"
        if len(t)==2 and t[0]==U:
            u=t[1]
            if type(u) is tuple and len(u)==2 and u[0]==U and hereditary(u[1]) and relevant(u[1]):
                return "full"
        t=t[0] if len(t)==1 else step(t)
        if t is None:
            return None

def verify():
    a,b,c=0,1,2
    check(reduces((U,K(U)),K(K((U,S)))))
    check(reduces(((U,a),b), (L(a), (L(a),(a,b)))))
    check(reduces((((U,a),b),c),expand(a,b,c)))
    check(contains(expand(a,b,c),(a,c)))
    check(contains(expand(U,b,c),(U,(U,c))))
    check(contains(expand(S,b,c),((S,b),(S,(S,c)))))
    v=U,a
    check(contains(expand(v,b,c),(v,(v,c))))
    check(hereditary(((U,(S,a)),b)))
    check(not hereditary((U,U)))
    check(relevant(U) and not relevant(K(U)))
    check(decide("01000110001100001000110100000011100111001111010")=="full")
    reduces.cache_clear()

if __name__=="__main__":
    verify()
    for name in ("round219/remaining47_237","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
