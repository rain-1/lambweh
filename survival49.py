"""An erasure budget for powers of a self-applied operation. Note 208b."""
import blc
from induction import split, apply
from refine import beta, bounded


def arity(t):
    """Recognize b or lambda z. b^r z, with b the innermost variable."""
    if t == 0:
        return 1
    if type(t) is int or len(t) != 1:
        return 0
    v, r = t[0], 0
    while type(v) is tuple and len(v) == 2 and v[0] == 1:
        v, r = v[1], r+1
    return r if v == 0 else 0


def match(f):
    if type(f) is int or len(f) != 1 or type(f[0]) is int or len(f[0]) != 1:
        return
    a, args = split(f[0][0])
    if a != 1 or len(args) < 3 or args[1] != 1:
        return
    v, s = args[0], 0
    while type(v) is tuple and len(v) == 1:
        v, s = v[0], s+1
    if v != s:
        return
    for j, tail in enumerate(args[2:], 2):
        if j >= s and type(tail) is tuple and len(tail) == 2 and tail[0] == 0:
            r = arity(tail[1])
            if r:
                return s, len(args)-1, j, r


def detect(bits):
    t = blc.parse(bits)
    for i in range(13):
        if not bounded(t):
            return
        f, args = split(t)
        if type(f) is int:
            return
        if args == [f]:
            law = match(f)
            if law:
                return (i, *law)
        if not args:
            t = beta(f[0], 0)  # fresh rigid, with free names identified
        else:
            t = apply(beta(f[0], args[0]), args[1:])
