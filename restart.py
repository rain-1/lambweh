"""A closed family of projected calls, with a restart case. Note 45."""

from algebra import free
from indexed import X, Y, reaches, trace
from induction import split
from nonerasing import app, nonerasing
from suffix_orbit import Machine, entry


def law(f):
    """F x -> x (T x) x and T x y -> x (lambda a b. y (a b))."""
    for outer, u in trace((f, X)):
        h, args = split(u)
        if h == X and len(args) == 2 and args[1] == X:
            inner = reaches((args[0], Y), (X, (((Y, (1, 0)),),)))
            if inner:
                return [outer, inner]


def sites(t, path=""):
    if app(t) and t[0] == t[1] and not free(t[0]):
        yield path, t[0]
    if type(t) == tuple:
        for i, c in enumerate(t):
            yield from sites(c, path + str(i))


def search(t):
    if not nonerasing(t):
        return
    for cut, u in trace(t, 6):
        for site, f in sites(u):
            laws = law(f)
            if not laws:
                continue
            actions, w = entry()
            m = Machine()
            if m.project(w) == (0, m.intern(((1, m.identity),))):
                return dict(rule="restart", cut=cut, site=site, laws=laws, actions=actions)
