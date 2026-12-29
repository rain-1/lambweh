"""Infer a sufficient projection for a recurring head call. Note 227."""
from blc import parse, subst
from refine import bounded
from lift219 import check, read
from collections import Counter


def expose(t, stack):
    while type(t) is tuple and len(t) == 2:
        t, a = t
        stack.append(a)
    return t


def replay(f, args, live, period):
    # Negative integers stand for arbitrary closed terms. The older suffix
    # isn't supplied, so any attempt to inspect it invalidates this proof.
    s = [a if i in live else -i-1 for i,a in enumerate(args)][::-1]
    t = f
    for _ in range(period):
        if not s or type(t) is int or not bounded(t):
            return False
        t = expose(subst(t[0], s.pop()), s)
    return (t == f and len(s) >= len(args)
            and all(s[-1-i] == args[i] for i in live))


def prove(t, steps=80):
    s, history = [], {}
    for i in range(steps):
        t = expose(t, s)
        if not s or type(t) is int or not bounded(t) or not bounded(s[-1]):
            return None
        past = history.setdefault(t, [])
        for j, args in reversed(past[-5:]):
            if len(s)<len(args):
                continue
            live = {k for k,a in enumerate(args) if s[-1-k] == a}
            if replay(t,args,live,i-j):
                return j, i-j, len(args), sorted(live)
        past.append((i,s[::-1]))
        t = subst(t[0],s.pop())
    return None


if __name__ == "__main__":
    d = ((( (1,1), (1,0) ),),)
    ident = (0,)
    check(prove(((d,d),ident)) == (0,2,2,[0]))
    check(not prove(((ident,), (d,d))))
    for name in ("sweep/open46","reconcile46/ledger","round219/remaining46_227","round219/remaining47"):
        stats=Counter()
        for row,(bits,r) in enumerate(read(name).items(),1):
            hit=prove(parse(bits))
            if hit:
                check(r["head"]!="halt")
                stats["proper" if len(hit[3])<hit[2] else "all"]+=1
                if len(hit[3])<hit[2]:
                    print(name,r.get("row",row),hit,bits)
        print(name,stats)
