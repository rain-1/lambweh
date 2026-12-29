"""Finite checks for the word derivation of note 248."""
from extra234 import step, K, iterate, bounded, parse, check, lift, read
from full243 import F, H as V, test, cases

def decide(bits):
    t = parse(bits)
    for _ in range(12):
        if type(t) is int or not bounded(t):
            break
        if t == (D,G): return "full"
        if t == (F,F):
            return "full"
        t = t[0] if len(t)==1 else step(t)
        if t is None:
            break

def verify():
    check(step(parse(source202))==(D,G))
    check(opening())
    check(decide(source202)=="full")
    a,b,c = (iterate(V,j,F) for j in (1,2,3))
    check(decide(cases[0])=="full")
    check(not decide("01000010"+cases[0]))
    x,y,z = 0,1,2
    test((F,x),(V(x),(x,K(V(x)))))
    test((F,K(x)),K(x))
    test(((V(x),y),z),(x,(y,z)))
    test((V(x),K(y)),K((x,y)))
    test((F,F),K((F,a)))
    test((F,a),K((a,(F,b))))
    test((F,b),K((b,(a,c))))
    test(((a,K(x)),y),(F,x))
    test(((b,(a,c)),x),(a,(F,(c,x))))

source202 = "01000110000101101101000011000000001111100111010"
D = ((0,K(V(0))),)
G = (((0,D),0),)

def opening():
    # A word is a tuple, F/G are represented by strings, V(w) by w
    # itself, K(w) by a singleton list.
    f,g = ("f",),("g",)
    def pos(w):
        return all(type(a)==tuple for a in w)
    def lower(w):
        check(pos(w))
        return sum(w,())
    def match(w):
        if not pos(w): return False
        d = lower(w)
        i = len(d)
        while i and type(d[i-1])==tuple:
            i-=1
        if i<5 or i==len(d) or d[i-5:i:2]!=("f","f","f"):
            return False
        u,t = d[i-4],d[i-2]
        r = d[i:]
        return (type(u)==type(t)==tuple and pos(t) and pos(lower(r))
                and pos(lower(lower(r))))
    class Found(Exception): pass
    def app(x,y):
        if type(x)==list: return x[0]
        if len(x)>1:
            return app(x[:1],app(x[1:],y))
        if x==f:
            if type(y)==list: return y[0]
            if match(y): raise Found
            return app(y,[(y,)])
        if x==g:
            return app(app(y,f),y)
        a=x[0]
        check(type(a)==tuple)
        if type(y)==list: return [app(a,y[0])]
        return a+y
    try:
        app(f,g)
    except Found:
        return True
    return False

if __name__=="__main__":
    verify()
    for name in ("round219/remaining47_242","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
