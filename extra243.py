"""Fixed constants and a growing prefix. See note 243b."""
from extra234 import step, K, iterate, reduces, bounded, parse, check, lift, read

source="01000101101010000110000000011100111100111110110"
def H(x): return ((K((0,(1,(lift(x,2),0)))),),)
def B(x,y): return H(x),y
def J(x): return (K((0,(lift(x,1),0))),)
F=((0,H(0)),)
P=H(F)
Q=H(P)
Y=Q,(P,Q)
a=H(Y)
W=P,a
V=B(W,(a,(F,H(W))))
T=B(P,K(V))

def decide(bits):
    t=parse(bits)
    for _ in range(12):
        if type(t) is int or not bounded(t):
            break
        if t==((F,F),F):
            return "full"
        t=t[0] if len(t)==1 else step(t)
        if t is None:
            break

def verify():
    def test(t,u):
        check(reduces(t,u))
        reduces.cache_clear()
    check(decide(source)=="full")
    check(not decide("01000010"+source))
    x,y,z=0,1,2
    test((B(x,y),z),K((z,(y,(x,z)))))
    test((B(x,y),K(z)),K(z))
    test(((F,F),F),K((F,Y)))
    test((F,Y),K((a,((P,Q),W))))
    test((F,W),K(V))
    test(((P,Q),W),K((W,T)))
    test((F,T),K(B(T,V)))
    test(((a,K(x)),V),K((V,x)))
    test((J(x),(a,K(y))),K(((a,K(y)),(x,(a,K(y))))))

if __name__=="__main__":
    verify()
    for name in ("round219/remaining47_242","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
