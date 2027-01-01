"""Finite entrance tests for the two composition cases in report 308."""

from blc import parse

# Word letters are H or boxes (tuples of letters). Empty word is identity.
H = "H"
F = parse("00011000000111100111010")
assert F == ((0, (((2, (1, 0)),),)),)
Omega = parse("010001101000011010")
S = (((0, ((0,),)), Omega),)
left = ((((0, (0, 0)),), F), S)
right = (((((0, 0), 0),), F), S)


def act(word, y):
    for c in reversed(word):
        y = act(y, (y,)) if c == H else c + y
    return y


def strip(word):
    assert H not in word
    return sum(word, ())


def profile(word):
    r = s = 0
    for c in word:
        need, gain = (0, 1) if c == H else profile(c)
        r = max(r, need + (c != H) - s)
        s += gain
    return r, s


def entrance(t):
    # F(F F) or (F F)F applied to S. Compute up to the last F on
    # the spine, substituting the special S identity in the inner call.
    h = (H,)
    ff = act(h, h)
    w = act(h, ff) if t == left else act(ff, h)
    assert w[0] == H
    k = len(w) - 1 - w[::-1].index(H)
    assert k > 0
    a = strip(w[k + 1 :])
    d = strip(a)
    y = act(w[1:k], d + d)
    one = (H,)
    two = (one,)
    assert y == ((H, H, H, two) * 2 if t == left else (H, one, H, one, H))
    i, j = [i for i, c in enumerate(y) if c == H][-2:]
    p, q, r = y[:i], y[i + 1 : j], y[j + 1 :]
    u, d = strip(q), strip(strip(r))
    assert all(profile(z)[0] == 0 for z in [p, u, d, y])
    assert profile(y)[1] >= 2


def composition(t):
    if t != left and t != right:
        return False
    entrance(t)
    return True
