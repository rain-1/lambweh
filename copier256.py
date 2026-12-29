"""Regular languages for reverse composition. See note 256."""
from functools import cache
from reverse251 import run, N, B, R
from lift219 import blc

SOURCE = "01000110010110000000011100111101010000110011010"
ENTRY = (1,0,0,0,2,2,1,0,4,0,2)
LAP = (0,0,0,2,0,0,0,2,0,5,0,4,0,2)
ANY, MIX, BOX, RELAY = -5,-6,-7,-8


def certificate(start, words, u, *_):
    def mixed(c):
        return c>=0 or c in (R,MIX,BOX,RELAY)

    def relay(c):
        return c==RELAY or (c>=0 and all(map(mixed,words[c])))

    def widen(w):
        out = []
        block = []
        for c in w+(N,):
            if mixed(c):
                block.append(c)
                continue
            if len(block)>14 and out[-1:]==[N] and c==B and block[-2]==R:
                block = [MIX]+block[-14:]
            j = 0
            while j<len(block):
                k = j
                while k<len(block) and relay(block[k]):
                    k += 1
                if k-j>8:
                    block[j:k] = block[j:j+4]+[RELAY]+block[k-4:k]
                    k = j+9
                j = k+1
            out.extend(block)
            out.append(c)
            block = []
        return tuple(out[:-1])

    @cache
    def project(w, depth, wide):
        if not depth:
            return (ANY,)
        if N in w:
            w = w[:w.index(N)]+(N,)+w[len(w)-w[::-1].index(N):]
        if wide:
            w = widen(w)
        return tuple(c if c<0 else u(project(words[c],depth-1,wide)) for c in w)

    def step(w, index):
        assert any(c>=0 or c in (B,R) for c in w)
        x = (N,)
        for c in reversed(w):
            if c==ANY:
                x = (ANY,)
            elif c==MIX:
                x = (BOX,)+x+(ANY,)
            elif c==BOX:
                x += (ANY,)
            elif c==RELAY:
                x += (MIX,)
            elif c==B:
                x = (u(x),)
            elif c==R:
                x = (u((u((u(x),B)),)+x),)+x
            else:
                assert c>=0
                x += words[c]
        cuts = [-1]+[i for i,c in enumerate(x) if c==N]+[len(x)]
        return x[cuts[index]+1:cuts[index+1]]

    @cache
    def holes(w):
        return sum(holes(words[c]) if c>=0 else int(c==ANY) for c in w)

    w = project(start,9,False)
    assert holes(w)==16
    for k in ENTRY+3*LAP:
        w = project(step(w,k),9,False)
    w = project(w,9,True)
    seen = {}
    for i in range(25):
        if w in seen:
            assert holes(w)==40810
            return seen[w],i
        seen[w] = i
        for k in LAP:
            w = project(step(w,k),9,True)
    raise AssertionError("no inductive cycle")


def decide(bits):
    t = blc.parse(bits)
    while type(t)==tuple and len(t)==1:
        t = t[0]
    if t==blc.parse(SOURCE):
        return "full"


def verify():
    if not __debug__:
        raise ValueError("assertions required")
    result = run(232,SOURCE,0,certificate)
    assert result==(13,14)
    assert decide(SOURCE)==decide("00"+SOURCE)=="full"
    assert not decide("01000010"+SOURCE)
    return result


if __name__=="__main__":
    print(verify())
