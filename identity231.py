"""Inductive probes for a family of strict operators. Note 231."""
from functools import lru_cache

from blc import parse, encode
from refine import beta, bounded
from induction import split, apply

I = (0,)
A, B, X = -1, -2, -3


def step(t):
    if type(t) is int:
        return None
    if len(t)==2:
        f,x = t
        if type(f) is tuple and len(f)==1:
            return beta(f[0],x)
        if f in (A,B):
            if x==I:
                return I
            if type(x) is tuple and len(x)==1:
                v = beta(x[0], -4)
                if v == beta(x[0], -5):
                    return v
    for i, a in enumerate(t):
        u = step(a)
        if u is not None:
            return t[:i]+(u,)+t[i+1:]
    return None


def reaches(t, *goals, strict=False):
    for _ in range(32):
        if t is None or not bounded(t):
            break
        if t in goals:
            return True
        if strict and split(t)[0]==X:
            return True
        t = step(t)
    return False


def probes(t):
    return (reaches((t,I),I) and reaches((t,(X,)),X) and
            reaches((t,X),(A,X),strict=True))


def templates(t, d=0):
    if type(t) is int:
        return
    if len(t)==1:
        def close(u,k):
            if type(u) is int:
                if u<k:
                    return u
                if u==k+d:
                    return A
                raise ValueError
            return tuple(close(v,k+(len(u)==1)) for v in u)
        try:
            yield close(t,0)
        except ValueError:
            pass
    for u in t:
        yield from templates(u,d+(len(t)==1))


def instantiate(t, value):
    if type(t) is int:
        return value if t==A else t
    return tuple(instantiate(u,value) for u in t)


@lru_cache(maxsize=256)
def certify(f):
    try:
        if parse(encode(f))!=f or not probes(f):
            return None
        for g in templates(f[0]):
            if (probes(g) and reaches((f,B),(B,instantiate(g,B)))
                    and reaches((g,B),(B,(A,B)),(A,B))):
                return g
    except (ValueError,RecursionError):
        pass
    return None


def kind(f):
    g = certify(f)
    if g is not None:
        return "identity"
    # Three additional schemata, checked with rigid variables only.
    try:
        if parse(encode(f))!=f:
            return None
        for g in templates(f[0]):
            if not (reaches((f,(X,)),X)
                    and reaches((f,B),(B,instantiate(g,B)))):
                continue
            if (g == ((A, ((A,(1,)),0)),) and reaches((f,I),I)
                    and reaches((f,X),(X,((X,I),instantiate(g,X))))
                    and reaches((f,X),strict=True)):
                return "threshold"
            z = ((I,),)
            if (g == ((A, (((A,(1,)),z),0)),)
                    and reaches((f,X),(X,instantiate(g,X)))
                    and reaches((f,I),((0,0),))):
                return "offset"
            if (g == ((((A,(1,)),((A,1),)),I),) and reaches((f,I),((0,I),))
                    and reaches((f,X),(X,instantiate(g,X)))):
                return "pairs"
    except (ValueError,RecursionError):
        pass
    return None


def decide(bits):
    t = parse(bits)
    mode = "head"
    for _ in range(12):
        if not bounded(t):
            break
        f,args = split(t)
        if type(f) is int:
            break
        if not args:
            t = f[0]
            mode = "full"
        else:
            if f == args[0] and (label := kind(f)):
                return mode+"/"+label
            t = apply(beta(f[0],args[0]),args[1:])
    return None


if __name__=="__main__":
    from lift219 import read
    for bits,r in read("round219/remaining47").items():
        ans = decide(bits)
        if ans:
            print(r["row"],ans)
