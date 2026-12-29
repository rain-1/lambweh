"""Synthesize a two-type table for self-generating binary layers."""
from functools import lru_cache
from blc import encode, parse
from refine import beta, bounded
from induction import split, apply
from search222 import head_step
from lift219 import check, read

PASS, RELAY, ARG = -1,-2,-3


def surface(t):
    for _ in range(24):
        if not bounded(t):
            break
        f,args=split(t)
        if type(f) is int or not args:
            return f,args
        t=head_step(t)
    return None,[]


def prove(f,e):
    """Show e ARG passive with a protected occurrence of f ARG."""
    def tests(t,goal,level,require_passive):
        if level>14:
            return False
        for _ in range(24):
            if not bounded(t):
                return False
            h,args=split(t)
            if not require_passive:
                if h==goal or (goal==(f,ARG) and h==f and args and surface(args[0])==(ARG,[])):
                    return True
            if type(h) is int:
                if h==PASS:
                    children=args
                elif h==RELAY and args:
                    children=[(f,args[0])]+args[1:]
                else:
                    return False
                return any(tests(c,goal,level+1,False) for c in children)
            if not args:
                v=-10-level
                b=beta(h[0],v)
                if require_passive:
                    return (tests(b,v,level+1,True) and
                            tests(b,goal,level+1,True))
                return tests(b,goal,level+1,False)
            t=head_step(t)
        return False
    return tests((e,ARG),(f,ARG),0,True)


def G(f,a):
    return beta(f[0][1],a)


def pair(f,a):
    return G(f,G(f,a))


def infer(f,t,table):
    if not bounded(t):
        return None
    h,args=split(t)
    if h==PASS or (h==RELAY and args):
        return PASS
    if len(args)==1:
        for a in (f,RELAY):
            if h==pair(f,a):
                k=infer(f,args[0],table)
                if (a,k) in table:
                    return RELAY
    if h==f and args and type(args[0]) is tuple and len(args[0])==1:
        v=beta(args[0][0],-19)
        if v==beta(args[0][0],-20):
            return infer(f,apply(v,args[1:]),table)
    return None


def find(f,t,table,op):
    # Find a required call under binders. A relay call on u exposes F u.
    for _ in range(24):
        if not bounded(t):
            break
        h,args=split(t)
        if h==op and len(args)==1 and infer(f,args[0],table)==RELAY:
            return True
        if type(h) is int:
            break
        if not args:
            t=beta(h[0],PASS if op==f else -4)
        else:
            t=head_step(t)
    return False


@lru_cache(maxsize=256)
def synthesize(f):
    if type(f) is int or len(f)!=1 or type(f[0]) is int or len(f[0])!=2 or f[0][0]!=0:
        return None
    try:
        if parse(encode(f))!=f:
            return None
    except (ValueError,RecursionError):
        return None
    g=G(f,ARG)
    if type(g) is int or len(g)!=1 or type(g[0]) is int or len(g[0])!=1:
        return None
    table=set()
    for a in (f,RELAY):
        for t in (PASS,RELAY):
            if prove(f,(pair(f,a),t)):
                table.add((a,t))
    if (find(f,(f,f),table,f) and
        find(f,(f,G(f,RELAY)),table,RELAY)):
        return tuple(sorted(('F' if a==f else 'A','T' if t==PASS else 'A') for a,t in table))


def family(f):
    """Recognize the unbounded corollary, ignoring arbitrary trailing operands."""
    if type(f) is int or len(f)!=1 or type(f[0]) is int or len(f[0])!=2 or f[0][0]!=0:
        return False
    try:
        if parse(encode(f))!=f:
            return False
    except (ValueError,RecursionError):
        return False
    t=f[0][1]
    for _ in range(2):
        if type(t) is int or len(t)!=1:
            return False
        t=t[0]
    if type(t) is int or len(t)!=2 or t[0]!=2:
        return False
    t=t[1]
    m=0
    while type(t) is tuple and len(t)==2 and t[0]==1:
        t=t[1]
        m+=1
    h,args=split(t)
    return bool(m and h==2 and args and args[0]==(1,))


def decide(bits):
    t=parse(bits)
    for _ in range(6):
        if type(t) is int or not bounded(t):
            break
        if len(t)==2 and t[0]==t[1] and (family(t[0]) or synthesize(t[0])):
            return "full"
        if len(t)==1:
            t=t[0]
        else:
            t=head_step(t)
            if t is None:
                break


def verify():
    sources=read("round219/remaining47_242")
    for s,r in sources.items():
        if int(r["row"]) in (392,393):
            f=parse(s)[1]
            table=synthesize(f)
            print(r["row"],table)
            check(table==(('A','A'),('A','T'),('F','A'),('F','T')))
            check(decide(s)==decide("00"+s)=="full")
            check(not decide("01000010"+s))
    # A long chain with a diverging operand and all three captured variables.
    t=apply(2,[(1,),(((0,0),),((0,0),)),2,1,0])
    def wrap(b):
        return ((0,(((2,b),),)),)
    check(not family(wrap(t)))
    for _ in range(64):
        t=1,t
        check(family(wrap(t)))
    check(not family(wrap((1,(2,(0,))))))
    check(not synthesize(((0,0),)))
    check(not synthesize(((0,((0,),)),)))


if __name__=="__main__":
    verify()
