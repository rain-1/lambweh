"""Finite checks for the binary application theorems of note 264."""
from functools import cache

from blc import parse
from extra234 import reduces, iterate
from lift219 import read, check

D = (((1,(1,0)),),)
F = ((((0,(1,0)),1),),)
X = (((((1,D),0),1),),)
Q = ((((1,(0,D)),1),),)
Y = ((0,(X,0)),)
Z = ((0,(Q,0)),)

T = (
    (0, 0, 0, 0, 0, 0, 0),
    (3, 1, 4, 3, 4, 3, 6),
    (6, 3, 5, 6, 5, 6, 6),
    (0, 1, 0, 0, 3, 3, 0),
    (6, 6, 6, 6, 6, 6, 6),
    (0, 0, 5, 0, 5, 0, 0),
    (0, 3, 5, 0, 0, 0, 0),
)


def state(t):
    if t == D:
        return 1
    if t == F:
        return 2
    if type(t) is tuple and len(t) == 2:
        i, j = map(state,t)
        if i is not None and j is not None:
            return T[i][j]


def table():
    for x in range(7):
        check(T[0][x]==0 and T[1][x]>0 and T[2][x]>0)
        for y in range(7):
            check(T[x][T[x][y]] in {0,T[T[1][x]][y]})
            check(T[T[y][T[x][y]]][x] in {0,T[T[2][x]][y]})


def power(f, n, x):
    return iterate(lambda t:(f,t),n,x)


def equations():
    a,b = 0,1
    check(reduces(((D,a),b),power(a,2,b)))
    check(reduces(((F,a),b),((b,(a,b)),a)))
    check(reduces(((X,a),b),(((a,D),b),a)))
    check(reduces(((Q,a),b),((a,(b,D)),a)))
    for f,g in [(Y,X),(Z,Q)]:
        check(reduces((f,a),(a,(g,a))))
    c = X,Y
    check(reduces((Y,Y),(c,(X,c))))
    check(reduces((c,a),(power((X,D),2,a),Y)))
    check(reduces(((X,D),a),power(a,4,D)))
    check(reduces((c,(X,a)),(((X,D),power((X,a),4,D)),Y)))
    u = Q,Z
    h = (u,(D,D)),u
    check(reduces((Z,Z),((Z,h),Z)))
    check(reduces((u,(Q,a)),((Z,((a,(D,D)),a)),Z)))
    check(reduces(((X,X),X),(power(X,4,D),X)))


def row(i,j):
    """Predicted power index for x_i(x_j) or x_i(P_j), 0 denotes numeral."""
    if i == 1:
        return j-1 if j%4 == 3 else 0
    if i%4 == 1:
        return 0
    if i%4 == 2:
        return (i-1 if j == 0 else 0 if j%4 == 1 else j-1)
    if i%4 == 3:
        return i-1
    return i-1 if j%2 == 0 else 0


@cache
def orbit(i,j):
    # Abstract a power with an even exponent at least four.
    x = iterate(lambda z: row(i,z),4,j)
    check(row(i,row(i,x)) == x)
    return x


def compute(i,j):
    # Evaluate x_i y = (x_{i-1} D) y x_{i-1} symbolically.
    if i == 1:
        return orbit(j,0) if j else 0
    k = row(i-1,0)
    if k == 0:
        return orbit(j,i-1) if j else i-1
    u = orbit(k,j)
    return orbit(u,i-1) if u else i-1


def decisions():
    table()
    equations()
    for i in range(1,33):
        for j in range(33):
            check(compute(i,j)==row(i,j))
    q = 2
    for _ in range(4):
        q = q**2
    check(q==65536 and orbit(q+1,1)==0 and orbit(2,0)==0)
    terms = {297:((F,D),F),355:((F,F),D),1161:((F,F),D),
             404:((X,X),X),891:(Y,Y),948:(Z,Z)}
    src = {int(r['row']):parse(b) for b,r in read('archive50/remaining48').items()}
    for i,t in terms.items():
        if i in (891,948):
            g = X if i==891 else Q
            f = ((0,g[0]),)
            check(reduces(src[i],(f,f)) and reduces(t,(f,f)))
        else:
            check(reduces(src[i],t))
    for i in [297,355,1161]:
        check(state(terms[i])==0)
    return {i:"halt" if i==404 else "head" for i in terms}


if __name__ == "__main__":
    print(decisions())
