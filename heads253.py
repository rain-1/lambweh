"""Accelerated stack-certificate replay for row 527. See note 253."""
from functools import cache
from heads245 import split, step, bounded, parse

SOURCE = "01000110100001100110000001011110011100011000110"
F = ((0, (0, ((((2, (1, (1,))), (1,)),),))),)


def decide(bits):
    t = parse(bits)
    mode = "head"
    for _ in range(12):
        if t is None or not bounded(t):
            return None
        h, s = split(t)
        if h == F and s and s[0] == F:
            return mode
        if type(h) is int:
            return None
        if s:
            t = step(t)
        else:
            t = h[0]
            mode = "full"


def replay(open_case):
    nodes = []

    @cache
    def node(*t):
        nodes.append(t)
        return len(nodes)-1

    def a(x,y):
        return nodes[x][1] if nodes[x][0]=="K" else node("@",x,y)

    def k(x,depth=1):
        for _ in range(depth):
            x = node("K",x)
        return x

    def h(x): return node("H",x)
    def u(x): return node("U",x)
    def j(x): return a(x,h(x))
    def yval(x): return a(a(x,j(x)),k(h(u(x)),2))
    def v(x): return a(a(a(x,j(x)),k(yval(x),2)),k(x,2))
    def b(x,d): return a(h(h(p)),k(x,d))

    p = node("P")
    m = h(u(h(p)))
    t = h(u(b(b(h(b(m,7)),9),6)))
    x = node("X") if open_case else b(t,10)
    goal = b(x,7) if open_case else x
    stack = [node("Z"),k(x,4),k(m,5)] if open_case else [j(p)]
    head = p
    jumps = []
    for i in range(600):
        if head == p:
            if len(stack)>=3 and stack[-2:]==[k(goal,4),k(m,5)]:
                return i, jumps
            if open_case and stack[-1]==k(x,5):
                stack[-1] = k(t,8)
                stack[-2] = node("unknown",i)
                jumps.append(i)
                continue
        op,*args = nodes[head]
        if op=="@":
            head, arg = args
            stack.append(arg)
            continue
        arg = stack.pop()
        if op=="P":
            head = arg
            stack.extend([k(arg),j(v(arg)),k(arg,2),k(yval(arg),2),j(arg)])
        elif op=="U":
            head = args[0]
            stack.extend([k(arg,2),j(head)])
        elif op=="H":
            head = args[0]
            snd = k(stack.pop())
            stack.extend([snd,a(arg,snd)])
        elif op=="K":
            head = args[0]
        else:
            raise AssertionError("demanded an opaque parameter")
    raise AssertionError("target not found")


def verify():
    assert parse(SOURCE)==(((0,0),),F)
    assert decide(SOURCE)=="head"
    assert decide("00"+SOURCE)=="full"
    assert decide("01000010"+SOURCE) is None
    traces = replay(False), replay(True)
    assert traces==((483,[]),(182,[17,82,147]))
    return traces


if __name__=="__main__":
    print(verify())
