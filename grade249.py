"""Report 249, two proofs of failure to normalize beneath binders."""
from functools import cache
from blc import parse
from lift219 import check

SOURCES={
    523:"01000110100001100110000000010111110011110101110",
    503:"01000110100001100101100000000111110011110100010",
    258:"01000110011010000000010111010010111100011110110",
    391:"01000110100001100000011110010111100111000001010",
}
D=((0,0),)
TRIPLE=((0,(0,0)),)
F258=(((( (1,0),((2,(3,)),1) ),),),)
F391=((0,(( (2,((2,(1,((0,),))),0)),),)),)


def cycle():
    # The marker means a term headed by the cycling redex, possibly
    # with a nonempty argument stack. No stack argument is scrutinized.
    f,i,z,loop,free=range(5)
    nodes=[('f',),('i',),('z',),('loop',),('free',)]

    @cache
    def new(*node):
        nodes.append(node)
        return len(nodes)-1

    def h(v):
        return new('h',v)

    @cache
    def app(x,y):
        if x==f:
            if nodes[y]==('j',f,h(i)):
                return loop
            return app(y,h(y))
        if x==i:
            return y
        if x==z:
            return i
        if x==loop:
            return loop
        tag,v,*a=nodes[x]
        if tag=='h':
            return new('j',v,y)
        check(tag=='j')
        return app(v,app(app(v,app(a[0],z)),y))

    check(app(app(f,f),free)==loop)
    return app.cache_info().currsize


def descent(n):
    """Check the two countdowns of 258 on a given positive index."""
    check(n>=1)
    # Integers are r_i. Strings name R, pending arguments and p_(n+1).
    # Ordered pairs are applications.
    y=(n,n+1)
    x=(y,'R')
    stack=[]
    for step in range(60*n+100):
        if type(x)==tuple:
            x,b=x
            stack.append(b)
        elif x=='p':
            return step,len(stack)
        elif x=='R':
            b,c=stack.pop(),stack.pop()
            x=((b,c),(y,b))
        elif x==-1:
            check(stack.pop()==n+1)
            b,c=stack.pop(),stack.pop()
            x=((b,c),('p',b))
        else:
            check(type(x)==int and x>=0)
            b,c=stack.pop(),stack.pop()
            x=((b,c),(x-1,b))
    raise ValueError('no renewal')


def composition():
    """Symbolic replay for 503. Keep the arguments of F opaque on request."""
    f,i,t='f','i','t'

    def h(v):
        return ('h',v)

    def k(v):
        return ('k',v)

    def c(v,w):
        if w[0]=='k':
            return k(app(v,w[1]))
        return ('c',v,w)

    def word(*args):
        v=args[-1]
        for x in reversed(args[:-1]):
            v=c(x,v)
        return v

    def app(x,y):
        if x==f:
            if y[0]=='k':
                return y[1]
            return ('app',x,y)
        if x[0]=='h':
            return k(c(x[1],y))
        if x[0]=='c':
            return app(x[1],app(x[2],y))
        if x[0]=='k':
            return x[1]
        return ('app',x,y)

    a=h(f)
    b=word(f,f,h(a))
    d=c(a,h(b))
    e=c(b,h(d))
    g=word(f,f,d,f,d,h(e))
    j=word(a,e,h(g))
    u=word(b,g,h(j))
    def expand(x):
        return app(x,app(app(x,h(x)),i))
    check(expand(a)==k(b))
    check(app(b,t)==app(f,c(a,t)))
    check(app(d,t)==k(k(app(f,c(b,t)))))
    check(app(e,t)==k(word(f,d,t)))
    check(expand(e)==k(word(f,d,f,d,h(e))))
    check(app(d,k(app(f,e)))==k(k(app(b,app(f,e)))))
    check(app(d,k(expand(e)))==k(k(k(g))))
    check(app(b,k(k(g)))==k(k(app(f,g))))
    check(app(g,t)==app(b,app(b,c(e,t))))
    check(app(j,t)==k(k(k(app(f,word(b,g,t))))))
    check(app(u,t)==k(k(app(f,app(f,app(f,word(f,d,j,t)))))))


def decide(bits):
    t=parse(bits)
    while type(t)==tuple and len(t)==1:
        t=t[0]
    f=((0,((0,((((3,(2,0)),),),)),(0,))),)
    g=((0,(0,(((((3,(2,0)),2),),),))),)
    if t in ((D,g),(g,g)):
        return 'full'
    if t in ((D,f),(f,f)):
        composition()
        return 'full'
    if t in ((D,F391),(F391,F391)):
        cycle()
        return 'full'
    if t in ((TRIPLE,F258),(F258,(F258,F258))):
        descent(1)
        return 'full'


def verify():
    for row,bits in SOURCES.items():
        check(decide(bits)=='full')
        check(decide('00'+bits)=='full')
        check(not decide('01000010'+bits))
    for n in range(1,129):
        check(descent(n)==(29*n+47,4*n+7))
    print(391,cycle(),258,descent(128))


if __name__=='__main__':
    verify()
