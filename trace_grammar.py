"""Grow a regular tree grammar from a finite head prefix."""

import nf_flow
import nf_reduce
from algebra import free
from flow import _saturate
from nf_table import advance
from refine import bounded, simplify


def contexts(t):
    """Preorder intervals whose connecting path consists entirely of applications."""
    pos = 0
    pairs = []

    def visit(t, path):
        nonlocal pos
        i = pos
        pos += 1
        pairs.extend((i, j) for j in path)
        if type(t) != int:
            for child in t:
                visit(child, (*path, i) if len(t) == 2 else ())

    visit(t, ())
    return pairs


def check(t, full, k, m, jumps, budget):
    if full:
        return nf_flow._saturate((t,), k, budget, m, pump=jumps)
    return _saturate(t, k, budget, m, None, pump=jumps)


def prove(t, full, cut, opt, k, m, pairs):
    p = check(t, full, k, m, dict(pairs), 60000)
    if p:
        return dict(
            p,
            rule="nf_trace_grammar" if full else "trace_grammar",
            cut=cut,
            simplify=opt,
            mode=m,
            jumps=pairs,
        )


def grow(t, full, cut, opt, k, m):
    jumps = []
    seen = set()
    # Full mode has an extra wrapper lambda, so adjust preorder numbers.
    for i, j in contexts((t,) if full else t)[:96]:
        if i not in seen and prove(t, full, cut, opt, k, m, [*jumps, [i, j]]):
            jumps.append([i, j])
            seen.add(i)
    if jumps:
        return prove(t, full, cut, opt, k, m, jumps)


def prefixes(t, full, opt, limit=12):
    for i in range(1, limit + 1):
        try:
            t = advance(t, 1, full)
            if not bounded(t):
                return
            if opt:
                t = (nf_reduce.simplify if opt == 1 else simplify)(t)
            if not bounded(t):
                return
        except (RecursionError, ValueError):
            return
        yield i, t


def search(t, full=False):
    if free(t) - ({0} if full else set()):
        return
    seen = set()
    for opt in (2, 0, 1):
        for cut, u in prefixes(t, full, opt):
            if u in seen:
                continue
            seen.add(u)
            for k, m in ((0, 0), (1, 0), (2, 0), (3, 0), (1, 2), (2, 2)):
                if check(u, full, k, m, None, 20000) and (
                    p := grow(u, full, cut, opt, k, m)
                ):
                    return p


def validate(t, p):
    full = p.get("rule") == "nf_trace_grammar"
    cut, opt, k, m, pairs = (
        p.get(x) for x in ("cut", "simplify", "k", "mode", "jumps")
    )
    if (
        free(t) - ({0} if full else set())
        or type(cut) != int
        or not 1 <= cut <= 12
        or type(opt) != int
        or opt not in range(3)
        or type(k) != int
        or not 0 <= k <= 4
        or type(m) != int
        or m not in range(4)
    ):
        return False
    if type(pairs) != list or not 1 <= len(pairs) <= 96:
        return False
    for i, u in prefixes(t, full, opt, cut):
        if i == cut:
            legal = set(contexts((u,) if full else u))
            if any(
                type(x) != list
                or len(x) != 2
                or any(type(a) != int for a in x)
                or tuple(x) not in legal
                for x in pairs
            ):
                return False
            return (
                len(dict(pairs)) == len(pairs)
                and prove(u, full, cut, opt, k, m, pairs) == p
            )
    return False
