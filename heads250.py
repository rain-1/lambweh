"""Finite bridge checks for the unbounded profile proof, note 250."""
from heads245 import split, step, bounded, parse

SOURCES = ("01000101101010000101100000000001111110011011010",
           "01000110011010000101100000000001111110011011010")
G = parse(SOURCES[0])[1]


def bridge(depth):
    """0: from G D to J(Q3). 1,2: from G R1^depth(x) to an x prefix."""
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
    x=node("x")
    q=d
    for _ in range(3):
        q=node("C",node("B",q),g)
    arg=x
    for _ in range(depth):
        arg=node("R",arg)
    t,s=g,[arg if depth else d]
    for i in range(512):
        if (depth and t==x) or (not depth and t==g and s[-3:]==[g,q,q]):
            return i
        u=terms[t]
        if u[0]=="@":
            t=u[1]
            s.append(u[2])
            continue
        a=s.pop()
        if t==g:
            t=a
            s.extend([a,node("H",a)])
        elif t==d:
            t=g
            s.append(app(a,g))
        elif u[0]=="R":
            t=g
            s.append(app(app(a,u[1]),g))
        else:
            t=app(t,a)
    raise AssertionError("no bridge")


def decide(bits):
    t=parse(bits)
    mode="head"
    for _ in range(24):
        if t is None or not bounded(t):
            return None
        h,s=split(t)
        if h==G and s and s[0]==(G,G):
            return mode
        if type(h) is int:
            return None
        if not s:
            mode="full"
            t=h[0]
        else:
            t=step(t)
    return None


def verify():
    h=(4,(0,1))
    for _ in range(4):
        h=(h,)
    assert step((G,0))==((0,h),0)
    for b in SOURCES:
        assert decide(b)=="head"
        assert decide("00"+b)=="full"
    assert decide("01000010"+SOURCES[0]) is None
    return tuple(map(bridge,range(3)))


if __name__=="__main__":
    from lift219 import read
    print(verify())
    for b,r in read("round219/remaining47_247").items():
        if v:=decide(b):
            print(r["row"],v)
