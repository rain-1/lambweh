"""Renewing left actions. Note 245."""
from blc import parse
from refine import beta, lift, bounded

SOURCE = "01000110100001011000000101111001100011100011010"
F = parse(SOURCE)[1]


def K(t):
    return (lift(t,1),)


def H(t):
    return ((( (lift(t,2), (0,K(1))), K(0)),),)


def A(t,u):
    return (( (lift(t,1), (0,K(lift(u,1)))), K(0)),)


def split(t):
    s=[]
    while type(t) is tuple and len(t)==2:
        t,b=t
        s.append(b)
    return t,s[::-1]


def step(t):
    h,s = split(t)
    if type(h) is int or not s:
        return None
    t=beta(h[0],s[0])
    for a in s[1:]:
        t=t,a
    return t


def prefix(t,u,limit=24):
    for _ in range(limit):
        if t is None or not bounded(t):
            return False
        p=t
        while type(p) is tuple and len(p)==2:
            if p==u:
                return True
            p=p[0]
        t=step(t)
    return False


def decide(bits):
    t = parse(bits)
    mode="head"
    for _ in range(24):
        if t is None or not bounded(t):
            break
        f,s=split(t)
        if type(f) is int:
            break
        if f==F and s and prefix((s[0],-1),(F,-1)):
            return mode
        if not s:
            mode="full"
            t=f[0]
        else:
            t=step(t)
    return None


def verify():
    t,u,x=0,1,2
    assert step((F,t))==((t,H(t)),t)
    assert step((H(t),u))==A(t,u)
    assert step((A(t,u),x))==((t,(x,K(u))),K(x))
    assert step((K(t),u))==t
    assert decide(SOURCE)=="head"
    assert decide("00"+SOURCE)=="full"
    assert decide("01000010"+SOURCE) is None



def milestones(limit=14):
    """Residual head replay for the related pair in note 230."""
    terms, ids = [], {}

    def node(*t):
        if t not in ids:
            ids[t] = len(terms)
            terms.append(t)
        return ids[t]

    def app(a,b):
        u,v = terms[a],terms[b]
        if a==b==g:
            return d
        if a==g and v[0]=="H":
            return node("B",v[1])
        if a==g and v[0]=="A":
            return node("C",v[1],b)
        if u[0]=="H":
            return node("A",u[1])
        if u[0]=="A":
            return node("B",u[1])
        if u[0]=="B":
            return node("C",u[1],b)
        if u[0]=="C":
            return app(u[1],app(b,u[2]))
        return node("@",a,b)

    g,d=node("G"),node("D")
    t,s,q=g,[d],d
    ticks=0
    for j in range(1,limit+1):
        q=node("C",node("B",q),g)
        target=[g,node("B",q)]
        while t!=g or s[-2:]!=target:
            u=terms[t]
            if u[0]=="@":
                t=u[1]
                s.append(u[2])
                continue
            ticks+=1
            if ticks>524288:
                raise RuntimeError("replay cap")
            a=s.pop()
            if t==g:
                t=a
                s.extend([a,node("H",a)])
            elif t==d:
                t=g
                s.append(app(a,g))
            else:
                t=app(t,a)
        yield j,ticks,len(s)

if __name__=="__main__":
    from lift219 import read
    verify()
    print(list(milestones()))
    for b,r in read("round219/remaining47_242").items():
        if v:=decide(b):
            print(r["row"],v)
