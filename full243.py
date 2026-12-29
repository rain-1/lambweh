"""Inductive cancellation witnesses for rows 306, 322, 338. Note 243."""
from blc import parse
from refine import bounded, lift, beta
from lift219 import read, check
from extra234 import step, K, iterate, reduces

cases = [
    "01000110100001000110011100011000000111100111010",
    "01000110100001011000000000011100101111101101010",
    "01000110100001011000000111000000111001111011010",
]
F,Q,R = [parse(b)[1] for b in cases]

def ap(a,b,n=1):
    return iterate(lambda t:(a,t),n,b)

def H(a): return (((lift(a,2),(1,0)),),)
def M(a): return (((1,((lift(a,2),1),0)),),)
def J(a): return (K((0,(lift(a,1),0))),)
B=(K(M(0)),)
C=((1,J(0)),),
def N(a,n): return C,iterate(J,n,a)
E=N((C,(C,(C,C))),2)

def test(t,u):
    check(reduces(t,u))
    reduces.cache_clear()

def verify():
    x,y,z=0,1,2
    for b,f in zip(cases,(F,Q,R)):
        check(step(parse(b))==(f,f))
        check(decide(b)==(None if f==F else "full"))
        check(not decide("01000010"+b))
    test((F,x),(H(x),(x,K(H(x)))))
    test((F,K(x)),K(x))
    a=H(F)
    b=H(a)
    c=H(b)
    test((F,F),K((F,a)))
    test((F,a),K((a,(F,b))))
    test((F,b),K((b,(a,c))))
    test((((b,(a,c)),x),y),(F,((F,(c,x)),y)))
    check(Q==(((0,B),0),))
    test((Q,Q),K((Q,M(Q))))
    test((M(x),K(y)),K(y))
    for i in range(1,4):
        t=iterate(M,i,Q)
        test(((t,x),y),ap(x,((Q,x),y),i))
        test((Q,t),ap(B,K((t,M(t))),i))
    d=M((B,x))
    test(((d,y),z),(y,(M(x),z)))
    test(((M(K(x)),y),z),(y,(x,z)))
    test(((Q,d),z),M((M(x),d)))
    check(R==(((0,C),0),))
    v=C,J(R)
    test((R,R),K((J(R),v)))
    test((J(R),v),K((v,(R,v))))
    test((R,v),K(E))
    test((v,K(E)),K(K((E,J(E)))))
    test((E,J(E)),iterate(K,2,(iterate(J,2,E),N(E,5))))
    test(((C,x),y),(x,J(y)))
    test((J(x),K(y)),K(y))
    for i in range(1,5):
        test((iterate(J,i,x),J(y)),iterate(K,i,(J(y),(x,J(y)))))
    test((E,x),iterate(K,2,(J(x),N(x,4))))

def decide(bits):
    t=parse(bits)
    for _ in range(15):
        if type(t) is int or not bounded(t):
            break
        if t in ((Q,Q),(R,R)):
            return "full"
        t=t[0] if len(t)==1 else step(t)
        if t is None:
            break

if __name__=="__main__":
    verify()
    for name in ("round219/remaining47_242","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
