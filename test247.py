"""Cross-check note 245 on open syntax and audit the transferred relay tables."""
from layers236 import lam, K, X, Y, Z
from extra234 import reduces
from lift219 import read, check
from blc import parse
from relay246 import synthesize, family, head_step


def arities():
    def B(a):
        return lam(Y, lam(Z, (a,(Z,Y))))
    def H(a):
        return K(B(a),2)
    g=lam(X,((X,H(X)),X))

    def R(n,a):
        if not n:
            return g,a
        u=-100-n
        return lam(u,R(n-1,((u,a),g)))

    for s,r in read("round219/remaining47_242").items():
        if int(r["row"]) in (170,264):
            check(parse(s)[1]==g)
    q=g,g
    for n in range(5):
        check(reduces((q,X),R(n,(X,g))))
        nxt=lam(Y,(B(q),(Y,g)))
        if n:
            check(reduces(((g,B(q)),g),R(n-1,((g,R(n,nxt)),g))))
        if n>=2:
            t=R(n,X)
            v=R(n-1,(((g,X),X),g))
            check(reduces((g,t),R(n-2,R(n-2,((g,v),g)))))
        q=nxt
    reduces.cache_clear()


def transfer():
    cores=set()
    count=0
    for s,r in read("round219/hits247").items():
        if r["proof"]!="full/246":
            continue
        t=parse(s)
        for _ in range(6):
            if len(t)==2 and t[0]==t[1] and synthesize(t[0]):
                check(family(t[0]))
                cores.add(t[0])
                count+=1
                break
            t=t[0] if len(t)==1 else head_step(t)
        else:
            raise ValueError("missed relay proof")
    check((count,len(cores))==(14,7))
    print("relay hits and distinct operators", count,len(cores))


if __name__=="__main__":
    arities()
    transfer()
