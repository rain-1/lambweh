"""An obstruction in nonerasing binary composition, note 246b."""
from functools import cache
from blc import parse
from lift219 import read, check
from layers236 import lam, X, Y, Z, T
from search222 import head_step


def L(b,c):
    return lam(T,(b,(T,c)))


def G(a):
    w=L(Y,Z)
    return lam(Y,lam(Z,(a,(a,w))))


F=lam(X,(X,G(X)))


def witness():
    # Keep neutral children, caching only completed applications.
    nodes=[('N',),('F',)]
    neutral,f=0,1

    class Hit(Exception):
        pass

    @cache
    def new(*t):
        if len(nodes)>100000:
            raise TimeoutError
        nodes.append(t)
        return len(nodes)-1

    @cache
    def app(x,y):
        tag,*a=nodes[x]
        if tag=='N':
            return new('N',x,y)
        if tag=='F':
            if nodes[y][:2]==('B',f) and nodes[nodes[y][2]][:2]==('B',f):
                w=nodes[nodes[nodes[y][2]][2]]
                if w[0]=='L':
                    _,b,z=w
                    if nodes[z][0]=='G' and nodes[nodes[z][1]]==('B',new('G',f),b):
                        raise Hit(len(nodes),y,b,z)
            return app(y,new('G',y))
        if tag=='G':
            return new('B',a[0],y)
        if tag=='B':
            b,c=a
            return app(b,app(b,new('L',c,y)))
        check(tag=='L')
        b,c=a
        return app(b,app(y,c))

    @cache
    def norm(x):
        tag,*a=nodes[x]
        if tag=='N':
            for y in a:
                norm(y)
        else:
            norm(app(x,neutral))

    import sys
    old=sys.getrecursionlimit()
    try:
        sys.setrecursionlimit(max(old,10000))
        norm(app(f,f))
    except Hit as e:
        return e.args
    finally:
        sys.setrecursionlimit(old)
    raise ValueError("no obstruction")


def decide(bits):
    t=parse(bits)
    while type(t) is tuple and len(t)==1:
        t=t[0]
    if t in ((F,F),(((0,0),),F)):
        return "full"


def verify():
    a,x,y=-10,-11,-12
    H=G(F)
    p=L(a,x)
    def M(v,w):
        return G(L(v,w)),w

    def inside(t,u):
        return t==u or (type(t) is tuple and any(inside(v,u) for v in t))

    def exposes(t,u):
        @cache
        def search(t,d):
            if inside(t,u):
                return True
            if type(t) is int or not d:
                return False
            v=head_step(t)
            return ((v is not None and search(v,d-1))
                    or any(search(c,d-1) for c in t))
        check(search(t,16))

    v=M((H,p),y)
    u=y,(y,x)
    for b in (u,v):
        exposes(((H,p),b),(M(p,b),x))
        exposes((M(p,b),x),((b,(b,x)),x))
    exposes(((H,(H,p)),y),((H,p),v))
    from extra234 import reduces
    check(reduces((M(a,y),x),(a,((a,u),y))))
    reduces.cache_clear()
    check(head_step((L(a,x),y))==(a,(y,x)))
    check(head_step(head_step(((G(a),x),y)))==(a,(a,L(x,y))))
    print("394",witness())


if __name__=="__main__":
    verify()
    for s,r in read("round219/remaining47_242").items():
        if decide(s):
            print(r["row"])
