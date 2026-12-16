"""Event-driven bounded-stack divergence search inspired by mxdys' CTL.

See reports/35-ctl.md. A resource limit or a possible final state is inconclusive.
"""

from collections import defaultdict, deque
from functools import cache

from algebra import free
from blc import encode

RIGID = (-1, 0)
MAX_FACTS = 200000


class Unknown(Exception):
    pass


def compile_term(t):
    """Number occurrences in preorder. Rigid free variables use one outer binder."""
    code = []

    def visit(v):
        i = len(code)
        code.append(None)
        code[i] = v if type(v) == int else tuple(visit(u) for u in v)
        return i

    visit(t)
    return code


def discover(t, full):
    """Try direct variable forwarding and ordinary thunks. Prefer small proofs."""
    for forward, depth, limit in (
        (True, 4, 6000),
        (True, 3, 100000),
        (False, 3, 100000),
        (True, 4, 100000),
        (True, 6, 100000),
    ):
        p = search(t, full, depth=depth, limit=limit, forward=forward)
        if p:
            return p


def search(t, full, stack=1, depth=3, limit=50000, forward=False):
    if not (1 <= stack <= 8 and 1 <= depth <= 8 and 1 <= limit <= MAX_FACTS):
        raise ValueError("bad CTL bound")
    if free(t) - ({0} if full else set()):
        return
    code = compile_term((t,) if free(t) else t)
    envs = []
    seen = set()
    pending = deque()
    # Two incremental joins. Revisit old obligations whenever their alternatives grow.
    lifts, reads = defaultdict(set), defaultdict(set)
    pops, returns = defaultdict(set), defaultdict(set)
    work = 0

    @cache
    def intern(e):
        if len(envs) >= limit:
            raise Unknown
        envs.append(e)
        return len(envs) - 1

    @cache
    def project(i, d):
        if i <= 0:
            return i
        if not d:
            return -1
        return intern(tuple((x, project(a, d - 1)) for x, a in envs[i]))

    def reach(x, e, q, s):
        nonlocal work
        work += 1
        if work > 40 * limit:
            raise Unknown
        state = x, e, q, s
        if state not in seen:
            if len(seen) >= limit:
                raise Unknown
            seen.add(state)
            pending.append(state)

    def resume(value, frame, parent):
        x, a, q = frame
        if value is None:
            reach(x, a, True, parent)
        else:
            body, e = value
            # Passing a variable can reuse its original binding. Its lift
            # was recorded when the binding was first installed.
            if forward and type(code[x]) is int:
                reach(body, intern((envs[a][code[x]],) + envs[e]), q, parent)
                return
            binding = (x, project(a, depth - 1))
            if a not in lifts[binding]:
                lifts[binding].add(a)
                for mode, tail in reads[binding]:
                    reach(x, a, mode, tail)
            reach(body, intern((binding,) + envs[e]), q, parent)

    def finish(value, s):
        if not s:
            raise Unknown
        if value not in returns[s]:
            returns[s].add(value)
            for parent in pops[s]:
                resume(value, s[0], parent)

    try:
        reach(0, intern(()), full, ())
        while pending:
            x, e, q, s = pending.popleft()
            u = code[x]
            if type(u) == int:
                b = envs[e][u]
                if b == RIGID:
                    finish(None, s)
                elif (q, s) not in reads[b]:
                    reads[b].add((q, s))
                    for actual in lifts[b]:
                        reach(b[0], actual, q, s)
            elif len(u) == 1:
                if q:
                    reach(u[0], intern((RIGID,) + envs[e]), True, s)
                else:
                    finish((u[0], e), s)
            else:
                f, a = u
                new = ((a, e, q),) + s[: stack - 1]
                if s not in pops[new]:
                    pops[new].add(s)
                    for v in returns[new]:
                        resume(v, new[0], s)
                reach(f, e, False, new)
        return {
            "rule": "ctl",
            "term": encode(t),
            "full": full,
            "stack": stack,
            "depth": depth,
            "forward": forward,
            "envs": [[list(pair) for pair in row] for row in envs],
            "states": [[x, e, q, [list(f) for f in s]] for x, e, q, s in sorted(seen)],
        }
    except Unknown:
        return
    finally:
        intern.cache_clear()
        project.cache_clear()
