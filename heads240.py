"""Recognize recurring calls on self-applicative arguments. Note 240."""
from blc import parse
from refine import beta, lift, bounded


def K(t):
    return (lift(t,1),)


def J(t):
    return ((0,lift(t,1)),)


def U(t):
    return (((0,lift(t,1)),K(lift(t,1))),)


def Z(t):
    return (K((0,lift(t,1))),)


def V(t):
    return (((0,lift(t,1)),Z(0)),)


def W(t):
    return (((lift(t,1),K(0)),J(lift(t,1))),)


def X(t):
    return (((lift(t,1),K(0)),lift(t,1)),)


def Y(t):
    return ((0,((lift(t,2),(1,K(0))),)),)


G = (((0,0),X(0)),)
R = (((0,0),Y(0)),)

A = ((( (0,0),U(0)),K(0)),)
B = (((0,0),V(0)),)
C = (((0,0),W(0)),)


def spine(t):
    s=[]
    while type(t) is tuple and len(t)==2:
        t,b=t
        s.append(b)
    return t,s[::-1]


def step(t):
    h,s = spine(t)
    if type(h) is int or not s:
        return None
    t=beta(h[0],s[0])
    for a in s[1:]:
        t=t,a
    return t


def reaches(t,goal,steps=40):
    for _ in range(steps):
        if t==goal:
            return True
        if t is None or not bounded(t):
            break
        t=step(t)
    return False


def D(t):
    x=lift(t,1)
    return ((x,((x,K(0)),0)),)


H=(D(0),)
F=((0,((0,H),0)),)


def tower(t):
    i=0
    while t!=F:
        if type(t) is int or len(t)!=1:
            return -1
        b=t[0]
        if type(b) is int or len(b)!=2:
            return -1
        x=beta(b[0],0)
        if t!=D(x):
            return -1
        t=x
        i+=1
    return i


def subtraction(f,t):
    n=tower(f)
    if n<0:
        return False
    for d in range(1000):
        r=tower(t)
        if r>=0:
            return n<=r and d < 2**n
        if type(t) is int or len(t)!=1:
            return False
        x=beta(t[0],0)
        if t!=K(x):
            return False
        t=x
    return False


def accepts(f,t):
    if subtraction(f,t):
        return True
    if f==A:
        while t!=K(A):
            if type(t) is int or len(t)!=1:
                return False
            b=t[0]
            if type(b) is int or len(b)!=2 or type(b[0]) is int or len(b[0])!=2:
                return False
            v=beta(b[0][1],0)
            if t!=U(v):
                return False
            t=v
        return True
    if f==B:
        return reaches((t,t),f)
    if f==R:
        return t==K(R) or (type(t) is tuple and len(t)==1 and reaches((t,t),R) and reaches((t,K(-1)),-1))
    if f==C or f==G:
        return (f==C and t==K(C)) or (type(t) is tuple and len(t)==1 and
            type(t[0]) is tuple and len(t[0])==2 and t[0][0]==0 and
            t==J(beta(t[0][1],0)) and reaches((t,t),f))
    return False


def decide(bits):
    t = parse(bits)
    mode="head"
    for _ in range(32):
        if not bounded(t):
            break
        f,s=spine(t)
        if type(f) is int:
            break
        if s and accepts(f,s[0]):
            return mode
        if not s:
            mode="full"
            t=f[0]
        else:
            t=step(t)
    return None


def verify():
    a,b=0,1
    assert step((F,a))==(a,((a,H),a))
    assert step((H,a))==D(a)
    assert step((D(a),b))==(a,((a,K(b)),b))
    assert reaches((F,K(a)),a)
    assert reaches((D(K(a)),b),a)
    assert step((D(H),a))==(H,((H,K(a)),a))
    assert reaches(((H,K(a)),a),a)
    assert subtraction(D(D(F)),K(K(K(D(D(F))))))
    assert not subtraction(D(D(F)),K(K(K(K(D(D(F)))))))
    assert step((G,a))==((a,a),X(a))
    assert step((R,a))==((a,a),Y(a))
    assert step((X(a),b))==((a,K(b)),a)
    assert reaches((X(J(a)),b),(b,J(a)))
    assert reaches((Y(a),K(b)),b)
    assert reaches((Y(K(R)),Y(K(R))),R)
    assert step((J(a),b))==(b,a)
    assert step((K(a),b))==a
    assert step((U(a),b))==((b,a),K(a))
    assert step((V(a),b))==((b,a),Z(b))
    assert step((W(a),b))==((a,K(b)),J(a))
    assert step((A,a))==(((a,a),U(a)),K(a))
    assert step((B,a))==((a,a),V(a))
    assert step((C,a))==((a,a),W(a))
    assert reaches(((Z(a),b),0),(b,a))
    assert reaches((((Z(a),Z(a)),0),1),(a,a))
    assert reaches((J(a),J(a)),(a,a))
    assert reaches((V(a),V(a)),(((a,a),Z(a)),Z(V(a))))
    assert reaches((W(J(a)),b),(b,J(J(a))))
    assert reaches((U(a),K(b)),(b,K(a)))
    t=K(A)
    for _ in range(3):
        assert accepts(A,t)
        assert reaches(((A,K(t)),K(t)),A,150)
        t=U(t)


if __name__=="__main__":
    from lift219 import read
    verify()
    for bits,r in read("round219/remaining47_237").items():
        if v:=decide(bits):
            print(r["row"],v)
