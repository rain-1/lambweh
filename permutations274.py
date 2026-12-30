"""Finite full-normalization algebra and controller checks for note 274.

With BLC arguments, classify trees of C_n, H_alpha A and X_beta B.
The numeral lists may be empty. A,B must be recursively built data.
No arguments replays the finite checks. No resource cap is a verdict.
"""
import sys

from blc import encode, parse
from normal_size import trees, Limit

DATA = ('1', '+', '!')
FAIL = 'bot'
STATES = (*DATA, *(b + k for b in (*DATA, '*') for k in ('s', 'm')), FAIL)


def tag(x):
    return '!' if x[0] == '*' else x[0]


def app(x, y):
    """Tags for D, W and the absorbing obstruction."""
    if FAIL in (x, y):
        return FAIL
    if y in DATA:
        return y if x in DATA else tag(x)
    if x in DATA:
        if x == '!' == tag(y):
            return FAIL
        amplify = (tag(y) if x == '!' else x) == '+'
        return y[0] + 'm' if amplify else y
    if x[0] == '!' == tag(y):
        return FAIL
    return tag(y) if x[1] == 's' else tag(x)


def numeral(n):
    v = 0
    for _ in range(n):
        v = (1, v)
    return ((v,),)


def op(kind, *indices):
    x, y = (0, 1) if kind == 'H' else (1, 0)
    v = x
    for n in indices:
        v = (v, numeral(n))
    return ((((v, y), x),),)


def num(t):
    if type(t) != tuple or len(t) != 1 or type(t[0]) != tuple or len(t[0]) != 1:
        return 0
    v, n = t[0][0], 0
    while type(v) == tuple and len(v) == 2 and v[0] == 1:
        v = v[1]
        n += 1
    return n if v == 0 else 0


def kernel(t):
    if type(t) != tuple or len(t) != 1 or type(t[0]) != tuple or len(t[0]) != 1:
        return None
    v = t[0][0]
    if type(v) != tuple or len(v) != 2 or v[1] not in (0, 1):
        return None
    v, h = v
    if type(v) != tuple or len(v) != 2 or v[1] != 1-h:
        return None
    v, empty = v[0], True
    while type(v) == tuple and len(v) == 2 and num(v[1]):
        v, empty = v[0], False
    return ('X' if h else 'H', empty) if v == h else None


def classify(t):
    """None means outside the language. Input syntax uses blc.parse."""
    n = num(t)
    if n:
        return '1' if n == 1 else '+'
    if type(t) != tuple or len(t) != 2:
        return None
    f, a = t
    y = classify(a)
    if y is None:
        return None
    k = kernel(f)
    if k:
        # Also allows arbitrary certified subexpressions returning D as seeds.
        if y not in DATA:
            return None
        kind, empty = k
        if kind == 'H':
            return '!' if empty else y
        return ('*' if not empty and y == '!' else y) + 's'
    x = classify(f)
    return None if x is None else app(x, y)


def refine():
    """Partitions by survival in contexts of increasing depth."""
    p = {x: x == FAIL for x in STATES}
    while True:
        ids = {}
        q = {}
        for x in STATES:
            key = p[x], tuple((p[app(x,y)], p[app(y,x)]) for y in STATES)
            q[x] = ids.setdefault(key, len(ids))
        yield len(ids)
        if len(set(p.values())) == len(ids):
            return
        p = q


def replay():
    c, d = numeral(1), numeral(2)
    u, v, h = op('H'), op('X'), op('H', 2)
    empty = (u, c)
    w = (v, empty)
    assert classify((empty, w)) == FAIL and classify((c, w)) == '!s'
    assert classify((w,w)) == FAIL
    guard = (op('X',1), empty)
    assert classify((guard,guard)) == '!'
    assert classify((((0,0),), ((0,0),))) is None
    assert classify((u, numeral(0))) is None
    a, b = (((0,h),0),), (((0,0),),h)
    assert len(encode(a)) == len(encode(b)) == 43
    for t in (a,b):
        print('controller', encode(t))
    # j=0: the two controllers add 2 and 4 levels, respectively.
    for t, n in [(a,2), (b,4)]:
        expected = d
        for _ in range(n):
            expected = h, expected
        assert trees((t,d), witness_bits=256)[1] == trees(expected, witness_bits=256)[1]
    # Compute the two row-one shifts through the separate block recurrences.
    r10, f12 = 1, 2
    for _ in range(2 ** 2):
        r10 *= 2
        f12 **= 2
    l11 = 1
    for _ in range(r10):
        l11 *= 2
    assert l11 == f12 == 65536
    bases = [c,d,empty,(op('H',1,2),d)]
    leaves = bases + [(op('X',*ns),t) for ns in [(),(1,)] for t in bases]
    examples = {}
    for t in leaves + [(x,y) for x in leaves for y in leaves]:
        z = classify(parse(encode(t)))
        assert z in STATES
        examples.setdefault(z,t)
    assert set(examples) == set(STATES)
    print('context refinement',list(refine()))
    ok = trap = capped = 0
    for x, f in examples.items():
        for y, t in examples.items():
            r = classify((f,t))
            assert r == app(x,y)
            try:
                trees((f,t), limit=5000)
            except (RecursionError, Limit):
                if r == FAIL:
                    trap += 1
                else:
                    capped += 1
            else:
                assert r != FAIL
                ok += 1
    print('direct normal forms',ok,'capped successes',capped,'predicted obstructions',trap)


if __name__ == '__main__':
    if len(sys.argv) > 1:
        for s in sys.argv[1:]:
            print(classify(parse(s)) or 'outside')
    else:
        replay()
