"""Finite checks for the exact size formula and hierarchy bounds in note 264b."""
from blc import encode, parse
from extra234 import iterate, reduces
from lift219 import check, read
from search260 import D, numeral


X = (((((1,D),0),1),),)
A = (iterate(lambda y:(0,y),4,D),)
SOURCE = "010001011010100000010101110000001110011101010110"


def count_check(q,r,n):
    """Run the exact encoding recurrence with small artificial q,r,n."""
    b = (iterate(lambda y:(0,y),q,A),)
    c = ((iterate(lambda x:(A,x),r,0),b),)
    check(len(encode(b)) == 4*q+36)
    y = 0
    size = 2
    for _ in range(n):
        old = y
        for _ in range(r):
            f = y
            y = iterate(lambda t:(f,t),4,D)
        y = (y,b)
        check(reduces((c,old),y))
        size = 4**r*(size+8)+4*q+30
        check(len(encode((y,))) == 2+size)


def verify():
    src = parse(SOURCE)
    check(read("archive50/remaining48")[SOURCE]["row"] == "404")
    check(src == ((((0,0),0),),X))
    x4 = iterate(lambda t:(X,t),4,D)
    check(reduces(src,(x4,X)))
    check(reduces((D,D),numeral(4)))
    check(reduces((X,D),A))
    check(len(encode(D)) == 16 and len(encode(A)) == 34)
    for args in [(1,1,2),(2,2,2),(5,1,3)]:
        count_check(*args)

    q = iterate(lambda n:n*n,4,2)
    d = q+1
    check(d == 65537 and q%4 == 0)
    check(2*(q//4) == 32768)
    check(1 + 3*d*(d+1) + 10 < 20_000_000_000)
    check(20_000_000_000+2 < 2**64)


if __name__=="__main__":
    verify()
    print("404 source, composition counts and hierarchy indices checked")
