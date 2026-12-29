"""Pair cancellation and parity ladder recognizer. Note 238."""
from blc import parse
from refine import bounded, lift
from lift219 import read, check
from extra234 import step, reduces, K, iterate

I = (0,)
L = ((1,),)

def H(x):
    return ((0, (0, K(lift(x, 1)))),)

def D(x):
    return (((0,I),lift(x,1)),)

def J(x):
    return (( (1, ((lift(x,2),0),1)), ),)

A = (((( (1,0),H(0)),1),),)
B = (((0,((1,1),D(1))),),)
F = (((0,J(0)),L),)

def X(i):
    return iterate(J,i,F)

def decide(bits):
    t = parse(bits)
    for _ in range(12):
        if not bounded(t) or type(t) is int:
            return None
        if t in ((A,K(A)),(B,K(B)),(F,F)):
            return "full"
        if len(t)==2 and t[0]==t[1] and any(t[0]==X(i) for i in (2,4,6)):
            return "full"
        t=t[0] if len(t)==1 else step(t)
        if t is None:
            return None

def verify():
    a,b=0,1
    check(reduces((H(a),H(b)),(H(b),a)))
    check(reduces((D(a),D(b)),(b,a)))
    for i in range(1,7):
        u=iterate(H,i,K(A))
        v=iterate(H,i,b)
        w=iterate(D,i,K(B))
        check(reduces((u,v),A))
        check(reduces((H(v),u),A))
        check(reduces((w,w),B))
    check(reduces((F,F),((X(2),X(2)),L)))
    check(reduces((F,F),K((X(4),X(4)))))
    for i in range(2,7):
        check(reduces(((X(i),X(i+1)),L),K(((X(i-2),X(i+1)),L))))
        check(reduces(((F,X(i)),L),((X(i-2),X(i+1)),L)))
        check(reduces(((X(1),X(i)),L),(X(i),X(i))))
        check(reduces(((X(i),X(i+1)),a),(X(i+1),(a,((X(i-2),X(i+1)),a)))))
    for bits in [
        "01000110001100000010101110100001100110001110110",
        "01000110001100000011001011101100001011000101110",
        "01000110100001011000000111001011110101100000110",
    ]:
        check(decide(bits)=="full")
        check(decide("01000010"+bits) is None)
    reduces.cache_clear()

if __name__=="__main__":
    verify()
    for name in ("round219/remaining47_237","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
