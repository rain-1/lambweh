"""Automatic recognizer and finite reduction checks for note 234b."""
from functools import cache
from blc import parse
from refine import beta, lift, bounded
from induction import split, apply
from lift219 import read, check

def K(a): return (lift(a,1),)
def C(a): return ((lift(a,1),K(0)),)
def D(mode):
    u = [1,(1,0)][mode]
    return (( (0,((0,u),C(0))), ),)

def H(a): return (( (lift(a,2),(1,C(0))), ),)
F=((0,H(0)),)
P=H(F)
Q=H(P)
def U(a): return C(H(a))
def T(a): return U((P,C(a)))
Y0=P,Q
Y1=Q,U(Y0)
Y=Q,C(U(Y1))
W=T(T(H(Y)))

def iterate(f,n,x):
    for _ in range(n):
        x=f(x)
    return x

def step(t):
    h,args=split(t)
    if type(h) is int or not args:
        return None
    return apply(beta(h[0],args[0]),args[1:])

@cache
def reduces(t,u):
    if t==u:
        return True
    if type(t) is int:
        return False
    if type(u) is tuple and len(t)==len(u) and all(reduces(a,b) for a,b in zip(t,u)):
        return True
    v=step(t)
    return v is not None and reduces(v,u)

def controls():
    a,b=0,1
    for mode in (0,1):
        f=D(mode)
        s=f,f
        check(reduces((C((f,a)),b),b))
        for n in range(1,4):
            q=iterate(C,n,f)
            u=a if not mode else (a,q)
            next_x=iterate(K,n,u)
            nxt=((f,next_x),C(q))
            check(reduces(((f,a),q),(f,iterate(K,n,nxt))))
        if mode==0:
            check(reduces((s,s),K(((f,K(f)),C(C(f))))))
        else:
            check(reduces((s,f),(f,((f,s),C(f)))))
    check(reduces((Y,a),K((F,(a,K(T(a)))))))
    check(reduces(((T(a),b)),K((F,(a,K(C(b)))))))
    check(reduces((F,(F,F)),K(K((Y,K(W))))))
    check(reduces((W,b),K((Y,K(C(b))))))
    for n in range(4):
        z=iterate(U,n,W)
        check(reduces((Y,K(z)),iterate(K,n+2,(Y,K(U(z))))))

def decide(bits):
    t=parse(bits)
    for _ in range(10):
        if not bounded(t):
            return None
        if t==(F,(F,F)):
            return "full"
        for mode in (0,1):
            f=D(mode)
            if t==((f,f),f if mode else (f,f)):
                return "full"
            h,args=split(t)
            if h==f and len(args)==2:
                w=args[1]
                if any(w==iterate(C,n,f) for n in range(1,5)):
                    return "full"
        if type(t) is int:
            return None
        t=t[0] if len(t)==1 else step(t)
        if t is None:
            return None

if __name__=="__main__":
    controls()
    for name in ("round219/remaining47_232","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
