"""Relay block compiler and compressed lower bound for case 32. Note 224."""
from functools import cache
from heads46 import relay32

# Hash-consing preserves literal term equality even when trees are huge.
nodes, refs = [], {}

def node(*a):
    if a not in refs:
        refs[a] = len(nodes)
        nodes.append(a)
    return refs[a]

def k(v):
    return node("K", v)

def h(v):
    return node("H", v)

def ap(a, b):
    if nodes[a][0] == "K":
        return nodes[a][1]
    if a == f and nodes[b][0] == "K":
        return nodes[b][1]
    if nodes[a][0] == "@":
        _, p, y = nodes[a]
        if nodes[p][0] == "H":
            v = nodes[p][1]
            return ap(ap(v, ap(v, k(b))), y)
    return node("@", a, b)

def run(op, *args, goal, prefix=None):
    s = list(reversed(args))
    credit = 0
    for i in range(2500):
        while nodes[op][0] == "@":
            _, op, t = nodes[op]
            s.append(t)
        if op == goal and (not prefix or s[::-1][:len(prefix)] == prefix):
            return i, s[::-1], credit
        tag, *a = nodes[op]
        credit += 2 if tag == "H" else 1
        b = s.pop()
        if tag == "F":
            op = b
            s.append(ap(b, h(b)))
        elif tag == "K":
            op = a[0]
        elif tag == "H":
            op = a[0]
            z = s.pop()
            s.extend((b, ap(op, k(z))))
        else:
            raise ValueError
    raise ValueError("no relay")


f,x,y = node('F'),node('x'),node('y')
j=h(f);w=h(j);v=h(w); t=h(ap(w,v))
g=lambda z:ap(ap(f,v),ap(j,k(z)))
def law(a):
    return run(a, x, y, goal=y)

ticks, block, weight = law(t)
start, init, first = run(f, f, goal=t)

@cache
def contains_x(u):
    return u == x or any(map(contains_x, nodes[u][1:]))


def drive(limit, cut=None):
    if cut is not None:
        if not 1 <= cut <= len(block) or any(map(contains_x, block[:cut])):
            raise ValueError("projection requires a prefix independent of x")
        prefix = block[:cut]
    peak = 0
    seen = set()
    stack = [(init, 0, None)]
    op = t
    elapsed = start if cut is None else first
    def pop():
        nonlocal peak
        if not stack:
            raise ValueError(("insufficient prefix", hits))
        m = stack.pop()
        if type(m) is int:
            return m
        buf, i, env = m
        if env and i+1 > peak:
            peak = i+1
            if cut and (peak >= 23 or peak == cut):
                print("prefix", peak, "after", hits)
        if i+1 < len(buf):
            stack.append((buf, i+1, env))
        return sub(buf[i], env)
    @cache
    def sub(v, env):
        if env is None:
            return v
        if v==x:return env[0]
        if v==y:return env[1]
        tag,*a=nodes[v]
        if tag=='@':
            return ap(sub(a[0],env), sub(a[1],env))
        return node(tag,*(sub(b,env) for b in a))
    hits=0
    while hits<limit:
        tag,*args=nodes[op]
        if op==t:
            a,b=pop(),pop()
            if cut is None:
                stack.append((block,0,(a,b)))
            else:
                if b in seen:
                    return "diverge"
                seen.add(b)
                stack[:] = [(prefix,0,(x,b))]
            op=b
            elapsed += ticks if cut is None else weight
            hits+=1
            if hits in [10,100,1000,10000,100000]:
                print(hits,elapsed,len(nodes),len(stack),flush=True)
            sub.cache_clear()
        elif tag=="@":
            op,b=args
            stack.append(b)
        elif tag=="H":
            a,b=pop(),pop()
            op=args[0]
            stack.extend((a,ap(op,k(b))))
            elapsed += 1 if cut is None else 2
        elif tag=="F":
            op=pop()
            stack.append(ap(op,h(op)))
            elapsed+=1
        elif tag=="K":
            pop()
            op=args[0]
            elapsed+=1
        else: raise ValueError
    return elapsed


if __name__ == "__main__":
    if not __debug__:
        raise ValueError("assertions required")
    relay32()
    assert (ticks, len(block), start, len(init)) == (2178, 846, 2206, 857)
    assert block[4] == k(k(y))
    print("relay ticks and length", ticks, len(block))
    import sys
    if "--cut" in sys.argv:
        print("credits", first, weight)
        assert (first,weight) == (3161,3121)
        assert drive(100000, 38) == 323076125
    else:
        assert drive(100000) == 226406317
