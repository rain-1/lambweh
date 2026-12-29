"""An exponentially growing constant budget. See note 254."""
from extra234 import step, parse, lift, split, K, iterate, bounded, reduces, check
from blc import encode

SOURCE = "01000110100000011100001111001010111100011011010"


def G(t,z):
    a = lift(t,1)
    return ((a,(((a,K(0)),lift(z,1)),0)),)


F = (((1,G(1,0)),),)
H = ((F,(0,0)),)


def U(z):
    return G(H,z)


def unbind(t):
    # Reject occurrences of the removed variable even under a binder.
    a = lift(t,-1)
    return a if lift(a,1)==t else None


def level(t):
    i = 0
    while type(t)==tuple and len(t)==1:
        a, args = split(t[0])
        if len(args)!=1:
            break
        b, ys = split(args[0])
        if b!=a or len(ys)!=3 or ys[0]!=K(0) or ys[2]!=0:
            break
        v, z = unbind(a), unbind(ys[1])
        if v is None or z is None or G(v,z)!=t:
            break
        if v==H:
            return i
        i += 1
        t = v
    return -1


def budget(t,x):
    i = level(t)
    if i<0:
        return False
    k = 0
    while type(x)==tuple and len(x)==1:
        m = level(x)
        if m>=0:
            return m>=i and k<4*(2**i)-1
        x = unbind(x[0])
        k += 1
    return False


def decide(bits):
    t = parse(bits)
    opened = False
    for _ in range(12):
        if not bounded(t):
            return
        h,args = split(t)
        if type(h) is int:
            return
        if args and h==F and args[0]==F:
            return 'full' if opened or len(args)<4 else 'head'
        if len(args)>=2 and budget(h,args[0]):
            return 'full' if opened else 'head'
        if args:
            t = step(t)
        else:
            t = h[0]
            opened = True


def verify():
    check(step(parse(SOURCE))==(F,F))
    check(decide(SOURCE)=='full')
    check(not decide('01000010'+SOURCE))
    z,x,y = 0,1,2
    u = U(z)
    check(reduces(((F,F),x),(F,H)))
    check(iterate(step,3,((F,H),z))==(F,(u,u)))
    check(iterate(step,2,((F,(u,u)),y))==((u,u),G((u,u),y)))
    w = ((x,G(x,z)),x)
    check(reduces((u,x),(F,(w,w))))
    def call(k):
        v = iterate(K,k,x)
        q = ((v,G(v,z)),v)
        return ((q,q),G((q,q),y))
    check(reduces(call(0),((w,w),G((w,w),y))))
    a = x,K(x)
    check(reduces(call(1),((a,a),G((a,a),y))))
    check(reduces(call(2),((x,x),G((x,x),y))))
    check(reduces(call(3),(x,G(x,y))))
    check(reduces(call(4),x))
    t = U((0,))
    for i in range(4):
        n = 4*2**i
        check(level(t)==i)
        check(budget(t,iterate(K,n-2,t)))
        check(not budget(t,iterate(K,n-1,t)))
        if i:
            check(not budget(t,u))
        if i<2:
            check(decide(encode(((t,iterate(K,n-2,t)),(0,))))=='head')
        t = G(t,(0,))


if __name__=="__main__":
    verify()
    print("constant budget laws verified")
