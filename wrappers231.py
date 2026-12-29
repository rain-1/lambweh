"""Two ways to move a constant through a self-application. Note 231b."""
from blc import encode, parse
from refine import bounded, lift, beta
from induction import split, apply
from lift219 import check


def K(x, d=1):
    for _ in range(d):
        x = (lift(x,1),)
    return x


def R(x, d):
    return ((lift(x,1), K(0,d)),)


def G(a, d):
    v = lift(a,1)
    left,right = (R(0,d),0) if d==2 else (K(0),R(0,d))
    return ((v, ((v,left),right)),)


def seed(d):
    return ((0,G(0,d)),)


seeds = {seed(1):476, seed(2):474}


def decide(bits):
    t = parse(bits)
    mode = "head"
    for _ in range(16):
        if not bounded(t):
            break
        f,args = split(t)
        if type(f) is int:
            break
        if not args:
            t = f[0]
            mode = "full"
        else:
            if f==args[0] and f in seeds:
                return mode+"/"+str(seeds[f])
            t = apply(beta(f[0],args[0]),args[1:])
    return None


def pointer_round(table):
    n=len(table)
    newer=table[1:]+[n-1]+table
    m=table[0]
    if m is not None:
        check(m+1<n and table[m+1] is None and newer[m] is None)
    if m==0:
        newer=newer[1:]
    check(newer[-1] is None)
    for i,k in enumerate(newer):
        if k is not None:
            check(i+k+1<len(newer) and newer[i+k+1] is None)
    return newer


def even_round(word):
    # Inner to outer, F implicit, 1 for G and -1 for R.
    costs=[1]
    for v in word:
        c=costs[-1]
        costs.append(2*c+1 if v==1 else c-2)
        check(costs[-1]>0)
    k=m=0
    for v,c in reversed(list(zip(word,costs))):
        if v==-1:
            m+=2
        elif m==0:
            k+=1
        elif m>c:
            m-=c+1
        check(m%2==0 and m<c)
    check(m==0 and k<=word.count(1))
    return word+[1]+[-1]*k, costs[-1]


def verify():
    for d, row in [(1,476),(2,474)]:
        f=seed(d)
        check(decide(encode((f,f)))=="head/"+str(row))
        check(decide(encode((((0,),),(f,f)))) is None)
        a,b=0,1
        check(beta(f[0],a)==(a,G(a,d)))
        check(beta(R(a,d)[0],b)==(a,K(b,d)))
        check(beta(G(a,d)[0],b)==(a,((a,K(b)),R(b,d)) if d==1
                                 else ((a,R(b,d)),b)))
        for j in range(1,8):
            op,arg=R(K(a,j),d)[0]
            check((beta(op[0],arg),)==K(a,j))
    w=[]
    t=[None]
    for i in range(16):
        w,c=even_round(w)
        check(c==[1,3,5][i] if i<3 else c>=2*i+3)
        print(i, c, len(t), t[0])
        t=pointer_round(t)


if __name__=="__main__":
    verify()
