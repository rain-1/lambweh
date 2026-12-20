"""A finite may-analysis for full normalization. See note 11."""

from collections import defaultdict

# A value is either (lambda site, environment) or a normalizable neutral.
N = (-1, ())
FRESH = (-1, ())


def analyze(term, k, limit=5000, mode=0):
    return _saturate(term, k, limit, mode)


def _saturate(
    term, k, limit, mode, partition=None, diagnostic=None, record=None, pump=None
):
    if diagnostic is not None:
        diagnostic.update(status="budget")
    syntax = []
    code = []

    def build(t):
        i = len(code)
        code.append(None)
        if partition is not None:
            syntax.append(t)
        code[i] = t if type(t) == int else tuple(map(build, t))
        return i

    root = (build(term), (), ())
    values = defaultdict(set)
    normal = set()
    pending = [(0, root, None), (1, root, None)]
    active = set()
    need = set()
    edges = defaultdict(set)
    calls = defaultdict(set)
    follow = defaultdict(set)
    values[FRESH].add(N)

    def link(src, dst):
        if dst in edges[src]:
            return
        edges[src].add(dst)
        pending.extend((2, dst, v) for v in values[src])
        if len(src) == 3:
            pending.append((0, src, None))

    def implies(src, dst, as_value):
        if (dst, as_value) in follow[src]:
            return
        follow[src].add((dst, as_value))
        pending.append((1, src, None))
        if src in normal:
            pending.append((2 if as_value else 3, dst, N))

    def transfer(site, v):
        i, e, c = site
        f, s = v
        arg = (code[i][1], e, c)
        operand = code[arg[0]]
        suffix = ((i,) + c)[:k]
        a = (f, suffix)
        if mode and type(operand) == int:
            a = e[operand]
        elif partition is not None:
            a = (f, (suffix, partition(syntax[arg[0]], e)))
            if record is not None:
                record(a, syntax[arg[0]], e)
        elif mode == 2:
            a = (f, ((i,) + (s[0][1] if s else ()))[:k])
        elif mode == 3:
            a = (f, ((i,) + tuple(x[1][0] if x[1] else -1 for x in s + e) + c)[:k])
        return arg, a, (code[f][0], (a,) + s, suffix)

    def call(site, v):
        if v == N:
            i, e, c = site
            implies((code[i][1], e, c), site, True)
        else:
            arg, a, body = transfer(site, v)
            link(arg, a)
            link(body, site)

    def body_of(v):
        f, s = v
        return (code[f][0], (FRESH,) + s, (-1,)[:k])

    def quote(site, v):
        if v == N:
            pending.append((3, site, N))
        else:
            implies(body_of(v), site, False)

    for _ in range(limit):
        if root in normal:
            if diagnostic is not None:
                diagnostic.update(status="possible")
            return
        if not pending:
            break
        action, site, v = pending.pop()
        if action == 0:
            if site in active:
                continue
            active.add(site)
            i, e, c = site
            if pump and i in pump:
                link((pump[i], e, c), site)
            t = code[i]
            if type(t) == int:
                link(e[t], site)
            elif len(t) == 1:
                pending.append((2, site, (i, e)))
            else:
                fn = (t[0], e, c)
                calls[fn].add(site)
                pending.append((0, fn, None))
                for val in values[fn]:
                    call(site, val)
        elif action == 1:
            if site in need:
                continue
            need.add(site)
            pending.append((0, site, None))
            for val in values[site]:
                quote(site, val)
        elif action == 2:
            if v in values[site]:
                continue
            values[site].add(v)
            pending.extend((2, d, v) for d in edges[site])
            for caller in calls[site]:
                call(caller, v)
            if site in need:
                quote(site, v)
        else:
            if site in normal:
                continue
            normal.add(site)
            pending.extend((2 if is_v else 3, d, N) for d, is_v in follow[site])
    else:
        return

    # Check all obligations on the final sets, irrespective of how reached.
    def check(ok):
        if not ok:
            raise ValueError("invalid closure")

    check(root in need and root not in normal and need <= active and N in values[FRESH])
    for site in active:
        i, e, c = site
        if pump and i in pump:
            src = (pump[i], e, c)
            check(src in active and values[src] <= values[site])
        t = code[i]
        if type(t) == int:
            check(values[e[t]] <= values[site])
        elif len(t) == 1:
            check((i, e) in values[site])
        else:
            fn = (t[0], e, c)
            check(fn in active)
            for v in values[fn]:
                if v == N:
                    a = (t[1], e, c)
                    check(a in need and (a not in normal or N in values[site]))
                else:
                    arg, address, body = transfer(site, v)
                    check(
                        arg in active
                        and body in active
                        and values[arg] <= values[address]
                        and values[body] <= values[site]
                    )
        if site in need:
            for v in values[site]:
                if v == N:
                    check(site in normal)
                else:
                    b = body_of(v)
                    check(b in need and (b not in normal or site in normal))
    if diagnostic is not None:
        diagnostic.update(status="proved")
    return {
        "rule": "nf_flow",
        "k": k,
        "mode": mode,
        "sites": len(active),
        "quotes": len(need),
        "facts": sum(map(len, values.values())),
    }


def find(t, depth=6, budget=3000):
    for k in range(depth + 1):
        for m in (0, 1):
            p = analyze(t, k, budget, m)
            if p:
                return p
