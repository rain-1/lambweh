"""Compile layer equations to finite returns and counter tables. Notes 236/a."""
from functools import cache
from blc import encode, parse
from induction import split, apply
from refine import beta, bounded
from lift219 import read, check

X,Y,Z,T = -1,-2,-3,-4


def lam(v,t):
    def bind(u,n):
        if type(u) is int:
            return n if u==v else u
        return tuple(bind(a,n+(len(u)==1)) for a in u)
    return (bind(t,0),)


def K(x,n=1):
    for _ in range(n):
        x=(x,)
    return x


I = (0,)


def L(case,b):
    if case==359:
        return lam(Z,(b,K(Z,2)))
    if case==489:
        return lam(Z,(b,lam(T,(Z,K(T)))))
    if case==488:
        return lam(Z,(b,lam(T,(T,K(Z)))))
    if case==429:
        return lam(Z,(b,K(lam(T,(T,Z)))))
    if case in (430,459):
        r=b,(b,K(Z))
        return lam(Z,r if case==430 else (r,K(Z)))
    raise ValueError(case)


def G(case,a):
    if case==352:
        body=(a,K(Y)),(a,(Y,Y))
    elif case==408:
        body=((a,K(Y)),I),(a,(Y,Y))
    elif case==409:
        body=((a,K(Y)),Y),(a,(Y,I))
    elif case==360:
        body=a,(a,(a,K(Y,2)))
    elif case==480:
        body=a,(Y,lam(Z,lam(T,((a,T),K(T)))))
    elif case==426:
        body=(a,K(lam(Z,(Y,K(Z))))),(a,Y)
    elif case==399:
        body=(((a,K(a)),Y),K(Y)),K(Y)
    elif case==412:
        body=((a,K(a)),Y),lam(Z,(Z,K(Y)))
    elif case in (359,488,489):
        body=a,(a,L(case,Y))
    elif case==429:
        body=(a,L(case,Y)),a
    elif case==430:
        body=(a,L(case,Y)),K(Y)
    elif case==459:
        body=a,L(case,Y)
    else:
        raise ValueError(case)
    return lam(Y,body)


def seed(case):
    u=X,G(case,X)
    if case in (352,359,360):
        u=u,X if case==359 else I
    return lam(X,u)


CASES = (352,359,360,399,408,409,412,426,429,430,459,480,488,489)
SEEDS = {seed(i):i for i in CASES}


@cache
def capacity(case,w):
    if not w:
        return 1
    n=capacity(case,w[:-1])
    if w[-1]=="G":
        return n+1
    if w[-1]=="L":
        return 2*n-(case==430)
    check(w[-1]=="R" and case==459)
    return n-1


def transition(case,p,m,b):
    """P (K^m B) to a demanded prefix. Outermost letter on right."""
    check(0<=m<capacity(case,p) and capacity(case,b)>0)
    if not p:
        return b,0,b+"G"
    a,tag=p[:-1],p[-1]
    c=capacity(case,a)
    check(c>0)
    if tag=="R":
        return a,m+1,b
    if tag=="G":
        if m==0:
            return a,0,b+"L"
        if case==430:
            return (b,m+1,b) if m==c else (a,m,b)
        return (a,0,b+"R") if m==1 else (a,m-1,b)
    if m+1==2*c:
        check(case==459)
        return b,2*c,b
    return a,(m+1)%c,b


def loop(case):
    s="",0,""
    seen={}
    for i in range(500):
        if s in seen:
            return seen[s],i,s
        seen[s]=i
        s=transition(case,*s)
    raise ValueError("no loop")


def decide(bits):
    t=parse(bits)
    mode="head"
    for _ in range(24):
        if not bounded(t):
            break
        f,args=split(t)
        if type(f) is int:
            break
        if not args:
            t=f[0]
            mode="full"
        elif f==args[0] and f in SEEDS:
            case=SEEDS[f]
            if case in (430,459):
                loop(case)
            return mode+"/"+str(case)
        else:
            t=apply(beta(f[0],args[0]),args[1:])
    return None

def tables(n):
    table=[0]
    for _ in range(n):
        k=table[0]
        table=([k+1]+table[1:]+table)[k:]
        check(table and max(table)<=1)
    return len(table)


def scan(case,n):
    word=""
    for i in range(n):
        costs=[2 if case==359 else 1]
        for tag in word:
            c=costs[-1]
            costs.append(2*c if tag=="G" else
                         c-2 if case==359 else c-(tag=="R"))
            check(costs[-1]>0)
        check(costs[-1]>=(2*i+2 if case==359 else 1+i*(i+1)//2))
        m=0
        nxt=word+"G"
        for tag,c in reversed(list(zip(word,costs))):
            if tag=="G":
                if m==0:
                    nxt+="L"
                elif m>=c:
                    m-=c
            elif case==359:
                m+=2
            elif tag=="L":
                if m==0:
                    nxt+="R"
            else:
                m+=1
            check(0<=m<c)
        check(not m)
        word=nxt
    return word


def verify():
    from search222 import head_step
    for f,case in SEEDS.items():
        check(parse(encode(f))==f)
        check(decide(encode((f,f)))=="head/"+str(case))
        check(decide(encode((((0,),),(f,f)))) is None)
    for case in [430,459]:
        print(case,loop(case))
    for case in [359,489]:
        print(case,len(scan(case,40)))
    print("binary table",tables(16))
    for case in (352,408,409,426):
        a=seed(case)
        for n in range(4):
            t=a,X
            for _ in range(45):
                op,args=split(t)
                if op==X:
                    break
                t=head_step(t)
            check(op==X and len(args)==(1 if case==426 else 2 if case==352 else n+1))
            a=G(case,a)


if __name__=="__main__":
    verify()
    for b,r in read("round219/remaining47_232").items():
        if v:=decide(b):
            print(r["row"],v)
