"""Finite semantic type inference for case 172. Note 233b."""
from functools import cache
from blc import parse
from refine import lift, bounded, beta
from search222 import head_step

SOURCE = "01000101101010000101100000011100001110011101010"
F = parse(SOURCE)[1]
H = F[0][0][1]
U,V = 1,2


def D(x):
    v = lift(x,1)
    return ((v,(v,0)),)


def E(x):
    return ((lift(x,1),D(0)),)


def infer(t):
    @cache
    def run(a):
        if type(a) is int or a==H:
            return U
        if a==F:
            return V
        if len(a)==1:
            body = a[0]
            if type(body) is tuple and len(body)==2:
                p = beta(body[0],0)
                if a in (D(p),E(p)):
                    return run(p)
            return None
        left,right = map(run,a)
        if left is None or right is None:
            return None
        if a[0]==F:
            return right
        if left==U:
            return right
        if right==U:
            return U
        return None
    return run(t)


def decide(bits):
    t = parse(bits)
    for _ in range(32):
        if t is None or not bounded(t):
            return None
        if infer(t):
            return "halt"
        t = t[0] if type(t) is tuple and len(t)==1 else head_step(t)
    return None


def verify():
    a,b = 0,1
    assert head_step((F,a)) == ((a,H),a)
    assert head_step((H,a)) == E(a)
    assert head_step((D(a),b)) == (a,(a,b))
    assert head_step((E(a),b)) == (a,D(b))
    t = parse(SOURCE)
    g = D(D(F))
    for _ in range(24):
        if t==(F,(F,g)):
            break
        t=head_step(t)
    assert t==(F,(F,g))
    assert infer(t) == V
    assert decide(SOURCE)=="halt"
    assert decide("00"+SOURCE)=="halt"
    m = ((0,0),)
    assert decide(__import__('blc').encode((m,m))) is None


if __name__=="__main__":
    from lift219 import read
    verify()
    for folder in ("round219/remaining46_227", "round219/remaining47"):
        for bits,r in read(folder).items():
            if v:=decide(bits):
                print(folder,r['row'],v)
