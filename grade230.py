"""A total value algebra, and two equivalent weak-head goals. Note 230."""
from functools import cache
from lift219 import read, blc, check
from search222 import head_step

F, N = 'F', 'N'


def C(x, y):
    return 'C', x, y


def U(x):
    return 'U', x


@cache
def call(x, y):
    # All neutrals coalesce here. This checks only the exposed shape.
    if x == N:
        return N
    if x == F:
        return U(y)
    if x[0] == 'C':
        return call(x[1], call(x[2], y))
    check(x[0] == 'U')
    t = x[1]
    return call(t, call(t, C(t, y)))


def prefix(x):
    d = 0
    while x[0] == 'U':
        d += 1
        x = x[1]
    return d, x[0]


def verify():
    by_id = {int(r['row']): blc.parse(b)
             for b,r in read('round219/remaining47').items()}
    f = (((1,(1,((2,(1,0)),))),),)
    g = (( (0, (((( (4,(0,1)),),),),)), 0),)
    check(f == OP)
    check(recognize(blc.encode(by_id[91]))==(69052,0))
    check(recognize(blc.encode(by_id[123]))==(535,0))
    check(by_id[91] == (((((0,0),0),0),), f))
    check(by_id[123] == ((((0,(0,0)),0),), f))
    check(by_id[170] == ((((0,0),0),), g))
    check(by_id[264] == (((0,(0,0)),), g))
    w = head_step(by_id[170])
    for _ in range(6):
        w = head_step(w)
    check(w == head_step(by_id[264]))
    check(head_step(head_step(((f,0),1))) == (0,(0,((1,(2,0)),))))
    for row, v in [(91,call(call(call(F,F),F),F)),
                   (123,call(call(F,call(F,F)),F))]:
        print(row, prefix(v), prefix(call(v, N)))


OP = (((1,(1,((2,(1,0)),))),),)


def weight(v):
    if v == F:
        return 1
    if v[0] == "U":
        return 3*weight(v[1])+1
    check(v[0]=="C")
    return weight(v[1])+weight(v[2])


def recognize(bits):
    # A finite prefix of beta reductions followed by a pure application
    # tree over OP. Count only unused outer binders.
    from refine import bounded
    def tree(t):
        if t==OP:
            return F
        if type(t) is tuple and len(t)==2:
            a,b = map(tree,t)
            if a and b:
                return call(a,b)
    t = blc.parse(bits)
    pads = 0
    for _ in range(8):
        if not bounded(t):
            break
        if type(t) is tuple and len(t)==1 and t != OP:
            pads+=1
            t=t[0]
            continue
        try:
            if len(blc.encode(t))<=180 and (v:=tree(t)):
                return weight(v),pads
        except RecursionError:
            return None
        t=head_step(t)
        if t is None:
            break
    return None


if __name__ == '__main__':
    verify()
