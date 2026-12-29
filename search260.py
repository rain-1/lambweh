"""Depth-three replay and three 50-bit comparisons. See note 260."""
from archive_bounds import Actions, Miss, classify, numeral as positive
from blc import encode, parse
from extra234 import lift, K, iterate, reduces, step
from induction import split
from lift219 import check, read
from refine import bounded


class Orbit8(Actions):
    """Distinguish exact positive counts up to seven, then use residue mod four."""

    @staticmethod
    def count(n):
        return n if n < 8 else 8 + n%4

    def call(self, f, a):
        if f[0] == 'iter' and f[2] < 8:
            for _ in range(f[2]):
                self.pay()
                a = self.call(f[1], a)
            return a
        return super().call(f, a)


def orbit8(t):
    if not bounded(t):
        return None
    engine = Orbit8()
    try:
        engine.normal(engine.read(t, ()))
        return engine.depth, 3000-engine.budget
    except (Miss, RecursionError):
        return None


def numeral(n):
    return ((iterate(lambda x: (1,x), n, 0),),)


D = numeral(2)


def V(t):
    return (((0,lift(t,1)),D),)


def U(t):
    return K(V(t))


F = ((0,(0,U(0))),)
DIAGONAL = ((0,0),)
MELO_VARIANT = encode((DIAGONAL,F))


def variant():
    x,y = 0,1
    check(reduces((F,U(x)),V(x)))
    check(reduces((V(x),y),((y,x),D)))
    check(reduces((F,V(x)), iterate(lambda t: (V(x),t),3,D)))
    check(reduces((F,F), (F,V(F))))
    check(reduces((F,D),U(D)))
    check(reduces((V(F),D),V(D)))
    check(reduces((V(F),V(D)),numeral(16)))
    check(reduces((V(F),numeral(16)),iterate(lambda t: (F,t),16,D)))
    for n in range(1,8):
        check(reduces((F,numeral(n)),U(numeral(n))))
        check(len(encode(U(numeral(n))))==5*n+32)


def witness(t):
    if type(t)!=tuple or len(t)!=1:
        return None
    s=r=a=0
    v=t[0]
    while type(v)==tuple and len(v)==2 and v[0]==0:
        s+=1;v=v[1]
    while type(v)==tuple and len(v)==2 and v[1]==0:
        a+=1;v=v[0]
    while type(v)==tuple and len(v)==2 and v[0]==0:
        r+=1;v=v[1]
    if not (a and r and (s or a>=2) and type(v)==tuple and len(v)==1):
        return None
    if n:=positive(v[0]):
        if s or a%2==1:
            return s,r,a,'K',n
    b=v[0]
    if type(b)==tuple and len(b)==2 and b[0]==0 and (n:=positive(b[1])):
        if s or a%2==0 or (r==1 and a==3):
            return s,r,a,'L',n
    if type(b)==tuple and len(b)==2 and b[0]==0:
        q=b[1]
        if type(q)==tuple and len(q)==2 and q[0]==0 and (n:=positive(q[1])):
            if s or a%2==0:
                return s,r,a,'V',n


def loop(t, fuel=8, mode='head'):
    if not bounded(t):
        return None
    while fuel>0:
        fuel-=1
        op,args=split(t)
        if type(op)==int:
            for a in args:
                if loop(a,fuel,'full'):
                    return 'full'
            return None
        if not args:
            t=op[0]
            mode='full'
        elif (p:=witness(op)) and args[0]==op:
            return mode
        elif p:
            # Drop a strict operator and look for another loop on its argument.
            if loop(args[0],fuel,'head')=='head':
                return mode
            t=step(t)
        else:
            t=step(t)
        if not bounded(t):
            return None

L = (((0,D),0),)
J = (((0,(0,D)),0),)
A = ((0,L),)
B = ((0,J),)
C = ((0,(0,L)),)
SPINE = (((0,0),0),)
RETURN = {
    1959: ((((0,(0,0)),0),), A),
    2474: (SPINE, B),
    2554: (SPINE, C),
}


def decide(bits):
    t = parse(bits)
    if bits==MELO_VARIANT:
        return 'halt'
    if t in RETURN.values():
        return 'head'
    return loop(t)


def verify():
    sources = list(read('rankings/remaining50'))
    for i, original, expected in ((4326,5,(3,2267)),(4332,4,(3,419))):
        t = parse(sources[i-1])
        check(classify(t)==original and orbit8(t)==expected)
    check(sources[4792]==MELO_VARIANT)
    variant()
    for i,t in RETURN.items():
        check(sources[i-1]==encode(t))
    check(reduces(RETURN[1959],(((L,L),L),A)))
    check(reduces((L,A),(L,(L,A))))
    check(reduces(RETURN[2474],((J,J),B)))
    check(reduces((J,B),((J,(J,J)),B)))
    check(reduces(RETURN[2554],((C,(C,L)),C)))
    check(reduces((L,C),iterate(lambda t:(L,t),4,C)))
    x = ((0,((0,K(D)),0)),)
    check(loop((x,x))=='head')
    check(loop((((0,),),(x,x))) is None)
    # A full-only failure under a lambda can be erased on application.
    safe = K(K((0,)))
    y = (((0,(x,x)),safe),)
    check(loop(y)=='full')
    check(loop((x,y)) is None and reduces((x,y),safe))


if __name__ == '__main__':
    verify()
    print('4326 and 4332 verified at depth three, 4793 equations checked')
