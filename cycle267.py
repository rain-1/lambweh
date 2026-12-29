"""Finite proof checks for the 48-bit three-step numerical cycle, note 267."""
from blc import encode, parse
from extra234 import lift, reduces, iterate
from lift219 import read, check
from search260 import numeral, D, DIAGONAL


def R(t):
    x = lift(t,1)
    return (((x,0),x),)


F = (((0,D),R(0)),)
SOURCE = DIAGONAL,F
V = ((0,(0,D)),)


def repeat(x,n,t):
    return iterate(lambda a:(x,a),n,t)


def block(x,n):
    return (repeat(lift(x,1),n,0),)


def verify():
    b = encode(SOURCE)
    check(len(b)==48 and parse(b)==SOURCE)
    for n,z,i in [(48,b,798),(50,"00"+b,848)]:
        check(int(read(f"archive50/remaining{n}")[z]["row"])==i)
    x,y = 0,1
    check(reduces((F,x),((x,D),R(x))))
    check(reduces((R(x),y),((x,y),x)))
    check(reduces(R(D),V))
    check(reduces(SOURCE,repeat(V,4,R(F))))
    check(reduces((V,R(F)),(R(F),(R(F),D))))
    check(reduces((V,x),(x,(x,D))))
    for n in range(2,6):
        N = numeral(n)
        check(reduces((R(N),x),repeat(x,n,N)))
        check(reduces((N,D),numeral(2**n)))
        check(reduces(((N,R(x)),y),repeat(R(x),n,y)))
        for s in range(1,5):
            p = block(x,s)
            check(reduces((p,y),repeat(x,s,y)))
            check(reduces((N,p),block(x,s*n)))
            check(reduces((R(N),p),repeat(x,s*n,N)))
    for n,a in ((2,2),(2,1),(3,1)):
        check(reduces((R(numeral(n)),numeral(a)),numeral(n**(a**n))))
    return {(48,798):"halt",(50,848):"halt"}


if __name__=="__main__":
    print(verify())
