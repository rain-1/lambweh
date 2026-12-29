"""Search a comparison table on two layers. Replay four other inductions."""
from itertools import product
from functools import lru_cache

from blc import parse, encode
from induction import split, apply
from refine import beta, bounded
from layers236 import lam, K, I, X, Y, Z, T
from lift219 import read, check
from search222 import head_step


def B(a):
    return lam(Z,lam(T,(a,(Z,T))))


def J(a):
    return lam(T,(T,a))


def R(a):
    return lam(T,(a,K(T)))


def layer(row,a):
    if row==353:
        body = Y,K(B(a))
    if row==397:
        body = apply(Y,[K(Y),K(a),K(I),Y])
    if row==416:
        body = (Y,B(a)),K(Y)
    if row==447:
        body = Y,lam(Z,(a,(Z,R(Y))))
    if row==477:
        body = a,((a,(Y,I)),J(Y))
    return lam(Y,body)


def seed(row):
    t = X,layer(row,X)
    return lam(X,(t,X) if row==353 else t)


# Different rigid atoms even where the mathematical indices might coincide.
P,Q,H = -11,-12,-13  # predecessor of i, j, i
ATOMS = (P,Q,H)


def output(code,x):
    return (I,x,K(x),K(x,2))[code]


def run(t,goal,table=None,leq=None,reset=False,prefix=False):
    for _ in range(40):
        if t==goal:
            return True
        f,args = split(t)
        if prefix and any(apply(f,args[:i])==goal for i in range(len(args))):
            return True
        if not args or not bounded(t):
            break
        if type(f) is int:
            if f not in ATOMS or type(args[0]) is int or len(args[0])!=1:
                break
            v=args[0][0]
            if reset and v==I:
                r=I
            elif table and v in ATOMS and (f,v) in leq:
                r=output(table[int(leq[f,v])],v)
            else:
                break
            t=apply(r,args[1:])
        else:
            t=apply(beta(f[0],args[0]),args[1:])
    return False


@lru_cache(maxsize=256)
def synthesize(f):
    # F x = x G(x). Require closed syntax before instantiating the body.
    if type(f) is int or len(f)!=1 or type(f[0]) is int or len(f[0])!=2 or f[0][0]!=0:
        return None
    try:
        if parse(encode(f))!=f:
            return None
    except (ValueError,RecursionError):
        return None
    g=beta(f[0][1],P)
    if not (run((f,K(I)),I) and run((g,K(I)),I,reset=True)):
        return None
    # table[0] for i>j, table[1] for i<=j. Induct on i+j.
    for table in product(range(4),repeat=2):
        if not run((f,K(Q)),output(table[1],Q)):
            continue
        if not all(run((g,K(Q)),output(table[int(low)],Q),table,
                       {(Q,P):not low, **({(P,Q):True} if low else {})},True)
                   for low in (False,True)):
            continue
        if run((g,Q),(P,Q),table,{(Q,Q):True,(Q,P):False},True,True):
            return table
    return None


ROWS = (353,397,416,447,477)
FIXED = {seed(r):r for r in ROWS if r!=397}


def decide(bits):
    t=parse(bits)
    mode="head"
    for _ in range(12):
        if not bounded(t):
            break
        f,args=split(t)
        if type(f) is int:
            break
        if not args:
            mode="full"
            t=f[0]
        elif args[0]==f and (f in FIXED or synthesize(f)):
            return mode
        else:
            t=head_step(t)


def opening(row):
    # After the second binder of B, simplify a freshly created constant call.
    f=seed(row)
    p=B(f)
    v=B(p)
    q=layer(row,p),p
    goal=((layer(row,v),v),q) if row==353 else (p,p)
    t=f,f
    for i in range(120):
        h,args=split(t)
        if h==f and args[0]==goal:
            return i
        t=head_step(t)
        if len(args)>=2 and type(h[0]) is tuple and len(h[0])==1:
            a=beta(beta(h[0],X)[0],Y)
            if type(a) is tuple and len(a)==2 and h==B(a[0]):
                v,w=args[:2]
                if type(v) is tuple and len(v)==1 and beta(v[0],X)==beta(v[0],Y):
                    check(head_step(t)==apply(a[0],[(v,w)]+args[2:]))
                    t=apply(a[0],[beta(v[0],w)]+args[2:])
    raise ValueError("opening failed")


def verify():
    from identity231 import step
    def reduces(t,u):
        for _ in range(300):
            if t==u:
                return True
            if t is None:
                break
            t=step(t)
        return False

    f=seed(477)
    h=layer(477,f)
    p=I
    for i in range(7):
        if i:
            check(reduces((f,p),I))
        check(reduces((h,p),I))
        p=J(p)
    a=I
    for n in range(6):
        check(reduces((a,Y),K(Y,n)))
        a=R(a)
    for row in (353,416):
        print("opening",row,opening(row))
    for r in ROWS:
        f=seed(r)
        check(decide(encode((f,f)))=="head")
        check(decide(encode(((f,f),)))=="full")
        check(not decide(encode((((0,),),(f,f)))))
    check(synthesize(seed(397))==(2,1))
    check(not synthesize(((0,0),)))
    # Erasing and divergent controls are insufficient on their own.
    # Mutate the last payload of G to a rigid identity.
    g=layer(397,X)
    check(not synthesize(lam(X,(X,( (g[0][0],I), )))))
    print("397 comparison",synthesize(seed(397)))


if __name__=="__main__":
    verify()
    for b,r in read("round219/remaining47_237").items():
        if decide(b):
            print(r["row"],decide(b))
