"""Counter recurrences, neutral towers and strict contexts, report 244."""
from functools import cache
from blc import parse
from lift219 import check

STRICT="01000101101010000001110010111001110011101000110"
NEUTRAL="01000110011001101000000001100101011110110111010"
NAMES={
    537:"01000110100001100110000001111001110000111000110",
    529:"01000110100001100110000001100111100101100010110",
}
D=((0,0),)
I=(0,)


def operator(row):
    if row==537:
        body=(2,(1,((1,(1,)),)))
    elif row==529:
        body=(0,(2,((0,I),1)))
    else:
        raise ValueError(row)
    return ((0,(0,((body,),))),)


class Witness(Exception):
    pass


@cache
def renewal():
    # bottom-up contextual beta steps in the nonerasing calculus
    nodes=[('F',),('I',)]
    F,i=0,1

    @cache
    def new(*args):
        nodes.append(args)
        return len(nodes)-1

    def index(x):
        k=0
        while nodes[x][0]=='H':
            x=nodes[x][1]
            k+=1
        return k if x==F else -1

    @cache
    def call(x,y):
        check(len(nodes)<1000)
        if x==F:
            return call(y,call(y,new('H',y)))
        if x==i:
            return y
        tag,d,*rest=nodes[x]
        if tag=='H':
            return new('J',d,y)
        b,=rest
        if b==i and index(d)>=5 and nodes[y][0]=='J':
            _,a,z=nodes[y]
            if index(a)>=0 and index(z)==index(d)+1:
                raise Witness(index(d)-1,index(a))
        return call(y,call(d,call(call(y,i),b)))

    try:
        call(F,F)
    except Witness as w:
        return w.args
    raise ValueError("No renewal")


def prefix():
    # Symbolic reductions. Keep F^m(U t) as a literal spine.
    f,t='f','t'
    def H(x):
        return ('h',x)
    def K(x):
        return ('k',x)
    def U(x):
        return x if x[0]=='k' else ('u',x)

    def call(x,y):
        if x==f:
            if y[0]=='k':
                return y[1]
            return ('f',y)
        if x[0]=='h':
            if y[0]=='k':
                return K(call(x[1],y[1]))
            return ('j',x[1],y)
        if x[0]=='j':
            return call(x[1],call(x[2],U(y)))
        if x[0]=='u':
            return call(x[1],K(y))
        if x[0]=='k':
            return x[1]
        raise ValueError(x)

    def expand(x):
        return call(x,call(x,H(x)))

    def power(m,x):
        for _ in range(m):
            x=call(f,x)
        return x

    a=expand(H(f))
    check(expand(f)==power(2,H(f)))
    b=call(H(H(f)),U(U(H(a))))
    check(call(a,H(a))==power(2,b))
    check(call(a,K(t))==call(f,call(H(f),t)))

    def L(z):
        return power(2,call(H(f),z))

    check(L(K(t))==power(2,t))
    check(call(b,t)==K(L(U(t))))
    c=call(H(f),U(H(b)))
    check(call(c,t)==K(L(U(U(t)))))
    check(expand(b)==K(power(4,c)))
    v=U(U(H(c)))
    check(call(v,t)==K(K(power(2,t))))
    x=call(H(f),v)
    check(call(x,t)==K(power(2,U(t))))
    check(expand(c)==K(power(4,x)))
    check(expand(x)==K(power(3,U(H(x)))))
    return 6,1


def neutral():
    """Replay the finite abstract application derivation for 254."""
    nodes=[('F',),('N',)]
    f,n=0,1

    @cache
    def new(*args):
        nodes.append(args)
        return len(nodes)-1

    @cache
    def app(x,y):
        tag,*args=nodes[x]
        if x==f:
            if y==n:
                return new('Q',1)
            if nodes[y][0]=='Q':
                return new('Q',nodes[y][1]+1)
            return new('H',y)
        if x==n:
            quote(y)
            return n
        if tag=='Q':
            quote(y)
            return new('P',args[0])
        if tag=='P':
            quote(y)
            z=n
            for _ in range(args[0]):
                z=app(y,z)
            return z
        if tag=='H':
            return new('J',args[0],y)
        check(tag=='J')
        a,b=args
        return app(y,app(app(app(a,b),a),y))

    @cache
    def quote(v):
        if v!=n:
            quote(app(v,n))

    quote(app(f,app(f,app(f,f))))
    return len(nodes), max(t[1] for t in nodes if t[0]=='Q'), app.cache_info().currsize, quote.cache_info().currsize


def decide(bits):
    t=parse(bits)
    while type(t) is tuple and len(t)==1:
        t=t[0]
    g=(( (1,((1,(1,(1,0))),(1,))), ),)
    if t in (((((0,0),0),),g),((g,g),g)):
        return 'full'
    f=((((0,(((2,1),2),0)),),),)
    if t in ((((0,(0,(0,0))),),f),(f,(f,(f,f)))):
        neutral()
        return 'halt'
    for row in NAMES:
        f=operator(row)
        if t in ((D,f),(f,f)):
            if row==529:
                renewal()
            else:
                prefix()
            return 'full'


def verify():
    check(decide(STRICT)=='full')
    check(decide(NEUTRAL)=='halt')
    print(254,neutral())
    for row,bits in NAMES.items():
        check(decide(bits)=='full')
        check(decide("00"+bits)=='full')
        check(not decide("01000010"+bits))
        print(row,renewal() if row==529 else prefix())


if __name__=="__main__":
    verify()
