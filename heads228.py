"""Three live operands in a composition family. See note 228."""
from blc import parse, encode
from refine import bounded
from induction import split
from search222 import head_step

F = ((0, (((2, (1, 0)),),)),)
Q = (((0,),),)
D = F, F
P = F, D


def decide(bits):
    t = parse(bits)
    mode = "head"
    for _ in range(16):
        if not bounded(t):
            break
        f, args = split(t)
        if type(f) is int:
            break
        if f == F and args and (args[0] == P or
                                (len(args) >= 2 and args[0] == D and args[1] == Q)):
            return mode
        if args:
            t = head_step(t)
        else:
            t = t[0]
            mode = "full"
    return None


def verify():
    from refine import lift
    def H(x): return (((lift(x,2), (1,0)),),)
    def R(x): return (((F, ((lift(x,2),1),0)),),)
    def L(x): return H(M), x
    def A(x): return H(R(L(x)))
    def B(x): return H((D,L(x)))
    def C(x,a,b): return H(R(((x,a),b)))
    def app(f,*args):
        for a in args:
            f = f,a
        return f
    def reduces(t, target, fuel=60):
        if t==target:
            return True
        if not fuel or type(t) is int:
            return False
        if type(target) is tuple and len(t)==len(target):
            if all(reduces(a,b,fuel-1) for a,b in zip(t,target)):
                return True
        if len(t)==1:
            return False
        u=head_step(t)
        return u is not None and reduces(u,target,fuel-1)

    M = R(H(D))
    s,x,y,z = range(4)
    assert head_step((F,x)) == (x,H(x))
    assert reduces((D,x),(F,R(x)))
    assert reduces((D,(0,)),(F,H(F))) and reduces(D,(F,H(F)))
    assert reduces((P,s),(F,(D,L(s))))
    assert reduces((P,s),(F,(F,(D,app(s,A(s),B(s))))))
    assert reduces((P,Q),(F,(F,(F,H(F)))))
    assert reduces(app(H(P),x,y), (P,(x,y)))
    assert reduces(app(C(s,x,y),0,1,2),(F,app(s,x,y,(0,1),2)))
    assert reduces(app(A(s),x,y,z),(F,(F,(D,app(s,(x,y),z)))))
    assert reduces(app(B(s),x,y),(F,(F,(D,app(s,A(s),(x,y))))))
    assert decide(encode((F,P)))=="head"
    assert decide(encode(P)) is None


if __name__=="__main__":
    from lift219 import read
    verify()
    for folder in ("round219/remaining46_227", "round219/remaining47"):
        for bits,r in read(folder).items():
            if v:=decide(bits):
                print(folder,r['row'],v)
