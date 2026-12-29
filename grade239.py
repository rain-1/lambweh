"""Suffix pumping for composition. Note 239."""
from functools import cache
from blc import encode, parse
from lift219 import check

D = ((0,0),)
I = (0,)
NAMES = {
    497:'01000110100001100101100000000001100111111011010',
    550:'01000110100001100110010110001000000111001111010',
    452:"01000110100001100001110000001111001111100111010",
    455:"01000110100001100001110000001111100111100111010",
}


def operator(row):
    if row==497:
        return ((0,((0,(((((0,(4,1)),),),),)),0)),)
    if row==550:
        return ((0,(0,((0,I),(((1,(2,0)),),)))),)
    v = (2,(3,(1,0))) if row==452 else (3,(2,(1,0)))
    return ((0,((1,((v,),)),)),)


def doubling():
    """Symbolic application checks using beta and eta contraction.
    P is arbitrary, so P(z) remains opaque inside the tree."""
    f, p, i = 'F', 'P', 'I'
    def R(v):
        return ('R',v)

    def call(x,y):
        if x==i:
            return y
        if x==p and y==i:
            return i  # induction hypothesis
        if isinstance(x,tuple) and x[0]=='R':
            return x[1] if y==i else ('C',y,x[1])
        if isinstance(x,tuple) and x[0]=='C':
            return call(x[1],call(x[2],y))
        return ('app',x,y)

    def expand(v):
        return call(v,call(v,call(call(v,i),R(v))))

    check(expand(i)==R(i))  # R(I) eta contracts to I after beta
    check(expand(p)==call(p,call(p,R(p))))
    for a in (p,f):
        s=R(R(a))
        check(expand(R(a)) == ('C',('C',call(a,s),a),a))
        w=expand(s)
        check(w == ('C',('C',('C',R(s),a),R(a)),R(a)))
        check(call(w,i) == ('C',('app',a,('C',a,a)),s))
    return 'doubling'


def relay():
    from blc import subst
    f=operator(497)
    def H(v):
        return (((0,(v,1)),),)
    def J(v):
        return ((0,v),)
    def K(v):
        return (v,)
    def steps(t):
        for _ in range(500):
            yield t
            s=[]
            while type(t) is tuple and len(t)==2:
                s.append(t[1])
                t=t[0]
            if not s or type(t) is int:
                return
            t=subst(t[0],s.pop())
            while s:
                t=t,s.pop()
    a,b=-1,-2
    check((a,((a,K(K(H(a)))),a)) in steps((f,a)))
    check(J((a,b)) in steps((H(a),b)))
    check(J((J(a),a)) in steps((f,J(a))))
    check((a,a) in steps((J(a),a)))
    check((a,a) in steps((J(a),J(a))))
    check(a in steps((f,K(a))))
    check((f,((f,K(K(H(f)))),f)) in steps((f,f)))
    return 'rigid relay'


class Found(Exception):
    pass


@cache
def witness(row):
    check(encode((D,operator(row)))==NAMES[row])
    if row==550:
        return doubling()
    if row==497:
        return relay()
    F,N=0,1
    nodes=[('F',),('N',)]

    @cache
    def new(*a):
        nodes.append(a)
        return len(nodes)-1

    @cache
    def word(t):
        tag,*a=nodes[t]
        if tag=='C':
            return word(a[0])+word(a[1])
        return (t,)

    def starts(t):
        w=word(t)
        i=len(w)-1
        while i>=0 and nodes[w[i]][0]=='U':
            i-=1
        return i>=0 and w[i]==F

    @cache
    def app(x,y):
        if x==F:
            z=nodes[word(y)[-1]]
            if z[0]=='U' and starts(y) and starts(z[1]):
                raise Found(len(nodes), y, openings)
            return app(y,new('H',y))
        if x==N:
            return N
        tag,v,*a=nodes[x]
        if tag=='U':
            return new('C',v,y)
        if tag=='C':
            return app(v,app(a[0],y))
        check(tag=='H')
        pair=(v,y) if row==455 else (y,v)
        return app(v,new('U',new('C',*pair)))

    try:
        openings=0
        v=app(F,F)
        for openings in range(1,5):
            v=app(v,N)
    except Found as e:
        return e.args
    raise ValueError("no pump")


def decide(bits):
    t=parse(bits)
    while type(t) is tuple and len(t)==1:
        t=t[0]
    for row in NAMES:
        f=operator(row)
        if t in ((D,f),(f,f)) and witness(row):
            return "full"


def verify():
    for row,src in NAMES.items():
        check(decide(src)=="full")
        check(decide("00"+src)=="full")
        check(not decide("01000010"+src))
        print(row,witness(row))


if __name__=="__main__":
    verify()
