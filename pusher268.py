"""Source and finite reduction checks for the pusher rules in note 268."""
from blc import encode
from extra234 import lift, reduces
from induction import apply
from lift219 import read, check
from search260 import numeral, D, DIAGONAL, L


def push(*args):
    return (apply(0,[lift(a,1) for a in args]),)


def spine(t,*args):
    return apply(t,args)


def verify():
    sources = {}
    a = push(D)
    q = push(a)
    x,y = 0,1
    b = push(L,L)
    sources[48,532] = ((0,push(0,0)),),L
    check(reduces(sources[48,532],(L,b)))
    check(reduces((L,b),((L,(L,L)),b)))

    f = (((0,D),push(push(0))),)
    sources[50,3657] = DIAGONAL,f
    p = push(q,q,q,q)
    check(reduces((f,f),spine(f,(f,a),a,a)))
    check(reduces((f,a),p))
    check(reduces((f,p),spine(D,q,q,q,q,push(push(p)))))
    check(reduces(spine(D,q,q,q),spine(D,D,D,D,D)))
    check(reduces((push(push(p)),a),(D,p)))
    check(reduces(spine(D,p,a),spine(a,*([q]*8))))

    f = ((0,push(D,push(0))),)
    sources[50,4136] = DIAGONAL,f
    b = push(D,push(f))
    q = push(a,a,a,a)
    check(reduces((f,f),spine(f,(f,a),D,a,b,b,b)))
    check(reduces((f,a),q))
    check(reduces((f,q),spine(D,a,a,a,a,q,q,q,a,a)))
    check(reduces(spine(b,D,D),spine(D,f,f,f,f)))

    f = ((0,push(push(D,0))),)
    sources[50,4306] = DIAGONAL,f
    b = push(D,f)
    c = push(D,D)
    check(reduces((f,f),spine(f,b,b,b,b)))
    check(reduces((f,b),spine(f,D,b,D,b)))
    check(reduces((f,D),push(c,c)))
    check(reduces(spine(b,c,c,D),spine(numeral(16),f,c,D)))
    check(reduces((f,push(D,D)),spine(D,D,push(D,D),D,push(D,D))))
    check(reduces((f,push(D,x)),spine(x,D,push(D,x),D,push(D,x))))
    t = push(push(D,x),push(D,x))
    check(reduces((f,t),spine(D,D,t,x,push(D,x))))
    for n in range(1,6):
        N = numeral(n)
        check(reduces(((N,push(x,y)),D),spine(D,*([x,y]*n))))
        check(reduces((f,N),push(*([push(D,N)]*n))))
    for (n,i),t in sources.items():
        check(int(read(f"archive50/remaining{n}")[encode(t)]["row"])==i)
    return {key:("halt" if key==(50,3657) else "head") for key in sources}


if __name__=="__main__":
    print(verify())
