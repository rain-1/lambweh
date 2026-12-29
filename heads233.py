"""Five infinite orbits of self-application. Note 233."""
from blc import parse
from refine import bounded, lift
from induction import split
from search222 import head_step

SOURCES = ("01000101101010000001010110000110111000100111010",
           "01000101101010000001011001100010000110011110110",
           "01000101101010000001011010000101111001100010110",
           "01000101101010000001011001101100001011101000110",
           "01000101100000101000000101011101100110011011010")
A, B, C, E, G = [parse(b)[1] for b in SOURCES]
I = (0,)


def delta(x):
    return ((0, lift(x,1)),)


def height(t, f):
    n = 0
    while t != f:
        if type(t) is int or len(t) != 2 or t[0] != f:
            return -1
        n += 1
        t = t[1]
    return n


def K(x):
    return (lift(x,1),)


def wrap(x):
    return (((lift(x,1),0),K(0)),)


def towers(a,b):
    if a==b==E:
        return True
    payload, x = a, wrap(K(E))
    while type(payload) is tuple and len(payload)==1:
        payload = payload[0]
        x = wrap(K(x))
        if (type(b) is int or len(b)!=1 or type(b[0]) is int or len(b[0])!=2
                or type(b[0][0]) is int or len(b[0][0])!=2):
            return False
        t=b[0][0][0]
        # Here we only need closed literal parameters.
        if wrap(t)!=b:
            return False
        b=t
        if payload==x and type(b) is tuple and len(b)==1:
            return type(b[0]) is tuple and len(b[0])==2 and b[0][0]==E
    return False

def decide(bits):
    t = parse(bits)
    mode = "head"
    for _ in range(24):
        if not bounded(t):
            return None
        f, args = split(t)
        if f == A and len(args)>=2 and args[0]==A and height(args[1],A)>=0:
            return mode
        if (f == B and len(args)>=2 and height(args[0],B)>=0
                and (height(args[1],B)>=1 or args[:2]==[B,B])):
            return mode
        if f == G and len(args)>=2 and args[1]==G:
            u = args[0]
            while type(u) is tuple and len(u)==2 and u[0]==G:
                u = u[1]
            if u==(I,):
                return mode
        if f == E and len(args)>=2 and towers(args[0],args[1]):
            return mode
        if f == C and len(args)>=2 and args[0]==C:
            u = args[1],args[1]
            for _ in range(32):
                if u == (C,C):
                    return mode
                if u is None or not bounded(u):
                    break
                u = head_step(u)
        if type(f) is int:
            break
        if args:
            t = head_step(t)
        else:
            t = f[0]
            mode = "full"
    return None


def verify():
    def reduces(t, target, fuel=60):
        if t==target:
            return True
        if type(t) is int or not fuel:
            return False
        if type(target) is tuple and len(t)==len(target):
            if all(reduces(a,b,fuel-1) for a,b in zip(t,target)):
                return True
        if len(t)==1:
            return False
        u=head_step(t)
        return u is not None and reduces(u,target,fuel-1)

    a,b = 0,1
    assert head_step(head_step(((A,a),b))) == (((b,delta(a)),I),(a,b))
    assert head_step(head_step(((B,a),b))) == ((b,(b,I)),delta((a,b)))
    assert head_step((delta(a),b)) == (b,a)
    assert reduces(((A,a),I),(a,(a,I)))
    assert reduces(((A,a),delta(b)), (((b,a),I),(a,delta(b))))
    assert reduces(((A,delta(A)),I),(A,A))
    assert reduces(((B,a),I),delta((a,I)))
    assert reduces((delta(a),delta(a)),(a,a))
    assert reduces((delta(I),delta(a)),a)
    j = B,I
    assert reduces((j,j),delta(I))
    assert reduces(((B,a),delta(b)), ((b,b),delta((a,delta(b)))))
    def H(a,b):
        return (((lift(a,1),(0,I)),lift(b,1)),)
    assert head_step(head_step(((C,a),b))) == ((b,b),H(a,b))
    assert reduces((H(I,b),H(I,b)),(b,b))
    p = H(C,b)
    assert reduces((p,I),((b,b),H(I,b)))
    assert reduces((p,p),((b,b),H((p,I),b)))
    assert reduces((H(a,b),H(a,b)),((a,(H(a,b),I)),b))
    assert head_step(head_step(((E,a),b))) == ((b,(b,a)),wrap(b))
    assert reduces(((E,a),K(b)),(b,wrap(K(b))))
    assert reduces((wrap(K(a)),b),(a,K(b)))
    u,v = wrap(K(E)),K((E,I))
    for i in range(1,8):
        u,v = wrap(K(u)),wrap(v)
        arg = u
        for _ in range(i):
            arg = K(arg)
        assert towers(arg,v)
    assert head_step(head_step(((G,a),b))) == (((a,a),(b,(b,a))),b)
    assert reduces((((I,),a),b),b)
    for src in SOURCES:
        assert decide(src)=="head" and decide("00"+src)=="full"
        assert decide("01000010"+src) is None


if __name__=="__main__":
    from lift219 import read
    verify()
    for folder in ("round219/remaining46_227", "round219/remaining47"):
        for bits,r in read(folder).items():
            if v:=decide(bits):
                print(folder,r['row'],v)
