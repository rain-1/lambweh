"""Right-spine pumping for composition. Note 235."""
from functools import cache
from blc import parse
from lift219 import read, check

BLC_B = ((( (2, (1, 0)),),),)
F,B,N=0,1,2


class Pump(Exception):
    pass


def search(mode):
    nodes = [('F',),('B',),('N',)]

    @cache
    def new(*node):
        if len(nodes)>100000:
            raise TimeoutError
        nodes.append(node)
        return len(nodes)-1

    def right(x):
        while nodes[x][0]=='C':
            x=nodes[x][2]
        return x

    @cache
    def unary(x):
        tag,*a=nodes[x]
        return tag=='U' or (tag=='C' and all(map(unary,a)))

    @cache
    def wraps(x):
        # x t gives a nonempty composition prefix, each letter beginning with U.
        tag,*a=nodes[x]
        if tag=='U':
            return unary(a[0])
        return tag=='C' and all(map(wraps,a))

    def test(v):
        # v = A o (D o tail) where A ends at F, and D o tail wraps.
        while nodes[v][0]=='C':
            _,a,b=nodes[v]
            if right(a)==F and wraps(b):
                raise Pump(len(nodes),v,openings)
            v=b

    def U(t):
        return new('U',t)

    def C(a,b):
        return new('C',a,b)

    if mode==1:
        L=U(U(F))
        A=C(L,C(L,F))
        seed=U(C(U(A),U(C(U(A),U(B)))))

    @cache
    def app(x,y):
        if x==F:
            if mode==1 and y==seed:
                raise Pump(len(nodes),y,openings)
            z=app(y,B)
            test(z)
            v=app(y,app(z,y))
            if mode==0:return v
            if mode==1:return app(v,y)
            return app(y,v)
        if x==B:return new('U',y)
        if x==N:return N
        tag,v,*a=nodes[x]
        if tag=='U':return new('C',v,y)
        return app(v,app(a[0],y))
    try:
        openings=0
        v=app(F,F)
        for i in range(1000):
            openings+=1
            v=app(v,N)
    except Pump as e:return e.args
    except (TimeoutError,RecursionError):pass



@cache
def certified(mode):
    import sys
    old=sys.getrecursionlimit()
    try:
        sys.setrecursionlimit(max(old,10000))
        return search(mode)
    finally:
        sys.setrecursionlimit(old)


def decide(bits):
    t = parse(bits)
    while type(t) is tuple and len(t)==1:
        t=t[0]
        if type(t) is int:return None
    b = ((0,BLC_B),0)
    core = ((0,0),)
    for i, body in [(1,((0,b),0)),(2,(0,(0,b)))]:
        if t == (core, (body,)) and certified(i):
            return "full"


if __name__=='__main__':
    for s,r in read('round219/remaining47').items():
        if decide(s):
            print(r['row'],s,certified(1),certified(2))
    check(certified(2))
