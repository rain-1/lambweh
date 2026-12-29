"""Generate and validate necessary subproblems of a normalization. Note 211."""
from algebra import free
from blc import encode, parse
from induction import apply, split
from nf_reduce import shrink
from refine import beta, bounded
from eta_transfer import contract


def prune(t, d=0):
    """Erase operands on spines headed by an external variable."""
    if type(t) is int:
        return t
    if len(t) == 1:
        return (prune(t[0], d+1),)
    f = prune(t[0], d)
    if type(f) is int and f >= d:
        return f
    return f, prune(t[1], d)


def variants(b):
    # All open states have at most one external name. Treat it as rigid.
    u = parse(b)
    for i in range(24):
        if not bounded(u):
            return
        if i in (0, 1, 2, 3, 5, 8, 12, 16, 23):
            for mode in ('plain', 'prune'):
                v = contract(shrink(prune(u) if mode == 'prune' else u))
                while type(v) is tuple and len(v) == 1:
                    v = beta(v[0], 0)
                if type(v) is tuple:
                    core = encode((v,) if free(v) else v)
                    if 25 <= len(core) <= 135 and core != b:
                        yield core, i, mode
        f, args = split(u)
        if type(f) is int:
            if not args:
                return
            u = max(args, key=lambda a:len(encode(a)))
        elif not args:
            u = beta(f[0], 0)
        else:
            u = apply(beta(f[0], args[0]), args[1:])


def select(b):
    seen = {}
    for c, i, mode in variants(b):
        seen.setdefault(c, (i, mode))
    if not seen:
        return []
    cs = list(seen)
    c = min(cs, key=lambda p: (len(p), -seen[p][0]))
    picks = [c]
    # Prefer a distinct reduct with a later visible call.
    if len(cs) > 1:
        picks.append(min((q for q in cs if q != c),
                         key=lambda q:(len(q)-2*min(seen[q][0], 10), len(q))))
    return [(v, *seen[v]) for v in picks]


if __name__ == '__main__':
    import sys
    for v in sorted({c for b in sys.stdin.read().split() for c, _, _ in select(b)}):
        print(v)
