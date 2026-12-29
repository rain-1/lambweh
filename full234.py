"""Recognize constant-reset arithmetic and compute output recurrences. Note 234."""
from blc import parse
from normal_size import trees
from refine import bounded, beta
from induction import split, apply
from lift219 import read, check


def iterate(f, n, a):
    for _ in range(n):
        a = f(a)
    return a


def family(i,j):
    step = lambda t:(1,t)
    body = iterate(step, i, (((1, (2,)),0), iterate(step,j,0)))
    return ((body,),)


FAMILY = {family(i,j):(i,j) for i in range(1,6) for j in range(6-i)}


def word(t):
    if t in FAMILY:
        return FAMILY[t]
    if type(t) is tuple and len(t)==2:
        f=word(t[0])
        if f and f==word(t[1]):
            return f


def index(t,d):
    if t in FAMILY:
        return 0
    return index(t[1],d) + d**index(t[0],d)


def recognize(bits):
    t = parse(bits)
    for _ in range(9):
        if not bounded(t):
            break
        if w:=word(t):
            return w,t
        h,args = split(t)
        if type(h) is int:
            break
        t = apply(beta(h[0],args[0]),args[1:]) if args else h[0]


def decide(bits):
    return "halt" if recognize(bits) else None


# Triples (bits, free z, holes) for open normal forms. Each free
# occurrence at zero binder depth initially costs two bits.
def app(a,b):
    return (2+a[0]+b[0],a[1]+b[1],a[2]+b[2])


def score(i,j,n):
    if n==0:
        return 4
    c=(6,1,1)
    y=(2,0,1)
    for k in range(n):
        s,z,m=c
        def put(v):
            return (s+m*(v[0]-2),z+m*v[1],m*v[2])
        kt=(5,1,0) if not k else (s+2*z+4,z,0)
        c=iterate(put,i,app(app(put(kt),y),iterate(put,j,y)))
    return c[0]+c[1]+4


def logscore(i,j,n,up):
    """Directed rounding on nonnegative counts, retaining 80 significant bits."""
    class Num:
        def __init__(self,a,b=0):
            r=max(0,a.bit_length()-80)
            self.m=(a+((1<<r)-1 if up else 0))>>r
            self.e=b+r

        def __add__(self,other):
            if type(other)==int:
                other=Num(other)
            if self.e<other.e:
                return other+self
            if not self.m:
                return other
            if not other.m:
                return self
            r=self.e-other.e
            q=-((-other.m)>>r) if up else other.m>>r
            return Num(self.m+q,self.e)

        def __mul__(self,other):
            if type(other)==int:
                other=Num(other)
            return Num(self.m*other.m,self.e+other.e)

        __rmul__=__mul__
        __radd__=__add__

    # Store size minus two to eliminate all subtraction.
    c=(Num(4),Num(1),Num(1))
    y=(Num(0),Num(0),Num(1))
    for k in range(n):
        s,z,m=c
        def put(v):
            return (s+m*v[0],z+m*v[1],m*v[2])
        kt=(Num(3),Num(1),Num(0)) if not k else (s+2*z+4,z,Num(0))
        v=app(app(put(kt),y),iterate(put,j,y))
        c=iterate(put,i,(v[0]+4,v[1],v[2]))
    total=c[0]+c[1]+6
    return total.m.bit_length()-1+total.e


def controls():
    for i,j in [(1,0),(2,0),(1,1),(1,2)]:
        f=family(i,j)
        for n in range(4):
            t=(iterate(lambda x:(f,x),n,0),)
            check(trees(t).bits==score(i,j,n))
            if n:
                check(logscore(i,j,n,False)==score(i,j,n).bit_length()-1)
        check(trees((f,f)).bits==score(i,j,i+j+1))
    check(not word((family(1,1),family(2,0))))


if __name__=="__main__":
    controls()
    for name in ("round219/remaining47_232","round218/remaining49"):
        for bits,r in read(name).items():
            hit=recognize(bits)
            if hit:
                (i,j),t=hit
                n=(1+i+j)**index(t,1+i+j)
                print(name,r["row"],i,j,n,bits)
                lo=logscore(i,j,n,False)
                check(lo==logscore(i,j,n,True))
                print("floor log2 unpadded",lo)
