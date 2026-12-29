"""Reverse composition compiler for note 251. Run on Python 3.10+."""
from functools import cache
from lift219 import read, blc

B, R, N, F = -1, -2, -3, -4


def run(mode, bits, rounds, analyze=None):
    b = ((((1, (2, 0)),),),)
    f = ((0,(0,0)),) if mode==232 else ((0,(0,((0,b),0))),)
    expected = (((0,((0,b),0)),), f) if mode==232 else (((0,0),),f)
    assert blc.parse(bits)==expected
    words = []

    @cache
    def u(w):
        words.append(w)
        return len(words)-1

    def tower(n,w):
        for _ in range(n):
            w = (u(w),)
        return w

    a = (B,)
    d = a*3 + tower(2,a)
    macro = (F,u(a),B) if mode==232 else (F,u(a*2))+tower(5,d)+a*2

    # Compile the finite closed opening without assuming a macro.
    def apply(w,x):
        for c in reversed(w):
            if c==F:
                y = apply(x,x) if mode==232 else apply(x,apply(apply(x,a),x))
                x = apply(x,y)
            elif c==B:
                x = (u(x),)
            else:
                assert c>=0
                x += words[c]
        return x

    @cache
    def factor(w):
        out = ()
        while w:
            if w[0]==F:
                assert w[:len(macro)]==macro
                out += (R,)
                w = w[len(macro):]
            else:
                c = w[0]
                out += (c if c<0 else u(factor(words[c])),)
                w = w[1:]
        return out

    def copy(x):
        if mode==232:
            p = (u(x),B)
            return (u((u(p),)+x),)+x
        p = tower(2,x)+tower(4,d)+a*2
        y = p+x+tower(2,d)+tower(1,a)
        for _ in range(2):
            y = tower(2,y)+tower(3,d)+tower(1,x)
        return y

    f0 = (F,)
    root = apply(f0,apply(apply(f0,a),f0)) if mode==232 else apply(f0,f0)
    for probe in (a, (N,), (B,N), root):
        assert apply(macro,probe)==copy(probe)
    start = factor(root)

    @cache
    def mass(w):
        return sum(mass(words[c]) if c>=0 else int(c==R) for c in w)

    # A neutral records its argument as an independent obligation.
    def children(w):
        x = (N,)
        for c in reversed(w):
            if c==N:
                yield x
                x = (N,)
            elif c==B:
                x = (u(x),)
            elif c==R:
                x = copy(x)
            else:
                x += words[c]
        yield x

    @cache
    def names(w):
        return sum(names(words[c]) if c>=0 else int(c==N) for c in w)

    if analyze is not None:
        return analyze(start, words, u, mass, children, names)

    beam = [start]
    best = (0,0)
    for i in range(rounds+1):
        best = max(best,(max(names(w) for w in beam).bit_length(),i))
        if i==rounds:break
        pool = dict.fromkeys(y for w in beam for y in children(w) if mass(y))
        if not pool:break
        beam = sorted(pool,key=mass,reverse=True)[:(1 if mode==232 else 32)]
    expected = (113,600,(847,600)) if mode==232 else (600,5000,(78,3733))
    assert (mass(start),i,best)==expected
    print(mode, "initial macros",mass(start),"peak name bits and depth",best)


if __name__=="__main__":
    if not __debug__:
        raise ValueError("assertions required")
    seen = []
    for bits,row in read("round219/remaining47_247").items():
        if int(row['row']) in (232,547):
            mode = int(row['row'])
            seen.append(mode)
            run(mode,bits,600 if mode==232 else 5000)
    assert sorted(seen)==[232,547]
