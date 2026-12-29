"""Independent finite tests of the layer equations of note 231."""
from lift219 import read, check, blc
from search222 import head_step
from identity231 import I, X, instantiate, certify, kind, templates, decide
from refine import bounded


def power(x,n):
    for _ in range(n):
        x=(x,)
    return x


def head(t):
    for _ in range(500):
        v=head_step(t)
        if v is None:
            return t
        check(bounded(v))
        t=v
    raise ValueError("control budget")


def controls():
    for src,row in read("round219/remaining47").items():
        if not decide(src):
            continue
        f=blc.parse(src)[1]
        name=kind(f)
        print(row["row"], name)
        check(name and decide("00"+src)=="full/"+name)
        if name=="identity":
            check(certify(f) is not None)
        else:
            a=f
            for n in range(3):
                if name in ("threshold","offset"):
                    c=2**n if name=="threshold" else 2**(n+1)-1
                    for extra in range(3):
                        check(head((a,power(X,c+extra)))==power(X,extra))
                else:
                    check(name=="pairs")
                    if n:
                        from induction import split
                        op,args=split(head((a,X)))
                        check(op==X and len(args)==n+1)
                a=instantiate(next(g for g in templates(f[0]) if g!=I),a)
    for t in (I, (I,), ((0,0),), ((0,I),)):
        check(not decide(blc.encode(t)))


if __name__=="__main__":
    controls()
