"""Finite proof checks for note 265. Work on source rows before filtering."""
from blc import encode, parse
from extra234 import K, iterate, reduces
from induction import apply
from refine import lift
from lift219 import read, check
from search260 import numeral, D

HEAD = {2100, 2152, 2568, 2700, 2732, 3742}
FULL = {3309}
HALT = {1851, 3203}


def a(x, *xs):
    return apply(x, xs)


def power(x, n, z):
    return iterate(lambda t:(x,t), n, z)


def check265():
    panel = {int(r['row']):parse(b) for b,r in read('archive50/remaining50').items()}
    m = ((0,0),)
    x,y = 0,1

    def prove(t, u):
        if not reduces(t, u):
            raise ValueError((t,u))

    f = ((a(1,D,0,0),),)
    prove(panel[1851], a(f,K(f),f))
    prove(a(f,K(f),f), a(power(f,4,f),f))
    prove(a(f,x,y), a(x,D,y,y))
    for n in range(1,9):
        nf = (power(0,n,0),)
        prove((a(numeral(n),0,0),), nf)
        check(len(encode(nf)) == 4*n+4)

    g = ((0,a(0,D,0)),)
    prove(panel[2100], (g,g))
    prove((g,g), (g,a(g,D,g)))

    f = ((a(D,(1,0),K(0)),),)
    prove(panel[2152], a(f,f,f))
    prove(a(f,x,y), a(x,y,a(x,y,K(y))))
    prove((f,K(K(x))), K(x))
    prove(a(f,K(x),y), (x,(x,K(y))))
    xs = [iterate(lambda w:(f,K(w)),j,f) for j in range(3)]
    for i in range(2):
        prove((xs[i],K(K(x))), K(x))
        prove((xs[i],K(x)), (f,K(x)))
        for j in range(2):
            prove((xs[i],xs[j]), (f,xs[i+j]))
    prove(a(f,f,f), a(f,f,xs[1]))

    u = (a(0,D,m,K(0)),)
    prove(panel[2568], (u,u))
    prove((u,u), a(power(m,3,D),m,K(u)))

    u = (a(0,D,(0,D),0),)
    prove(panel[2700], (u,K(u)))
    prove((u,K(u)), a(u,u,K(u)))
    prove((u,u), a((u,D),(u,D),u))

    f = (K((0,a(0,D,0,0))),)
    prove(panel[3309], (f,f))
    prove((f,f), K((f,a(D,a(D,D,D,D),f))))
    prove((f,K(x)),K(x))

    f = (K(a(0,D,(0,0),0)),)
    prove(panel[3203], (f,f))
    prove((f,f), K(a(D,D,(D,D),D,f)))
    b = a(1,D,(1,1),1)
    for n in range(1,4):
        t = K(((b,),))
        prove(K((power(f,n,0),)), t)
        check(len(encode(t)) == 39*3**(n-1)+4*(n-1)*3**(n-1)//3+3)
        b = a(b,b,K(b))

    def wrap(t):
        return (a(0,D,lift(t,1)),)

    u = (a(0,0,wrap(0)),)
    c = [iterate(wrap,n,K(u)) for n in range(4)]
    prove(panel[2732], (u,c[0]))
    for i in (0,1):
        prove((u,c[i]), (u,c[i+1]))
    prove((u,c[2]), a(u,*([D,c[0]]*3),c[3]))
    prove(a(u,D,c[0]), a(u,*([D]*7)))
    prove(a(u,*([D]*7)), a(D,*([D]*13)))

    u = (a(0,wrap(0),K(0)),)
    prove(panel[3742], (u,u))
    prove((u,u), a(u,wrap(u),K(u)))
    prove((u,wrap(u)), a(u,*([D,u]*4),K(wrap(u))))
    prove((u,K(wrap(u))), wrap(u))


if __name__ == "__main__":
    check265()
    print("50 bits, head divergence",sorted(HEAD),"full-only",sorted(FULL),"normal",sorted(HALT))
