"""A certified lower bound on finite weak-head cost for row 345, note 253b."""
from functools import cache
from heads245 import parse

SOURCE = "01000110100001011000000111100000011110011011010"


def witness(exponent=4096):
    vbody = (((2,(0,1)),),)
    hbody = (((2,vbody),),)
    fbody = (((0,hbody),0),)
    assert parse(SOURCE)==(((0,0),),fbody)
    nodes = [('F',)]
    f = 0

    @cache
    def node(*t):
        nodes.append(t)
        return len(nodes)-1

    @cache
    def app(x,y):
        a,*t = nodes[x]
        if a=='H': return node("D",t[0])
        if a=='V': return node("C",t[0],y)
        if a=='D': return app(t[0],node("V",y))
        if a=='C': return app(t[0],app(y,t[1]))
        return node("@",x,y)

    # Explicit continuation frames avoid native stack growth in the head search.
    todo = [(app(f,f),None,0)]
    memo = {}
    while todo:
        x,q,j = todo.pop()
        if x in memo:
            continue
        if nodes[x][0]!="@":
            memo[x] = x,0
            continue
        _,y,z = nodes[x]
        if y not in memo:
            todo.extend(((x,None,0),(y,None,0)))
            continue
        if q is None:
            op,j = memo[y]
            if op==f:
                q = app(app(z,node("H",z)),z)
            else:
                q = app(op,z)
        if q not in memo:
            todo.extend(((x,q,j),(q,None,0)))
            continue
        result,k = memo[q]
        cost = j+1+k
        if cost.bit_length()>exponent:
            return len(nodes),len(memo),cost.bit_length()
        memo[x] = result,cost
    raise AssertionError("source returned before target")


if __name__=="__main__":
    print(witness())
