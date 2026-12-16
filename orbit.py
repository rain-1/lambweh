"""Discover finite orbits that cancel an unbounded stack. See note 30."""

from algebra import free
from demand import contract
from indexed import X, Y, atoms, trace
from induction import apply, split
from refine import beta, bounded
from relay import replace


def head(t):
    for step, u in trace(t, 48):
        if type(u) == int or len(u) == 1:
            return step, u


def returns(f, a, suffix, rest):
    # Check F a S^j E(y) ->* y for every j >= 2. The inner loop is a
    # finite orbit on operators. The outer loop has already chosen a.
    seen = {}
    checks = []
    u = apply((f, a), suffix * 2)
    for j in range(24):
        r = head(u)
        if not r:
            return
        cost, op = r
        if op in seen:
            return [checks, cost, seen[op]]
        seen[op] = j
        hits = head(apply(op, rest))
        if not hits or hits[1] != Y:
            return
        checks.append([cost, hits[0]])
        u = apply(op, suffix)


def orbit(f, h, suffix):
    # H(y) = y A E(y). The probe A and suffix S are independent of y.
    root, args = split(h)
    if root != Y or not args or atoms(args[0]) or any(atoms(s) for s in suffix):
        return
    probe, *rest = args
    seen = {}
    path, checks = [], []
    for m in range(32):
        if m >= 2:
            if probe in seen:
                return {"orbit": path, "repeat": seen[probe], "returns": checks}
            seen[probe] = m
            proof = returns(f, probe, suffix, rest)
            if not proof:
                return
            checks.append(proof)
        result = head(replace(h, Y, probe))
        if not result:
            return
        cost, probe = result
        path.append(cost)


def infer(f):
    for outer, v in trace((f, X)):
        op, args = split(v)
        if op != X or not args:
            continue
        for inner, w in trace((args[0], Y)):
            op, xs = split(w)
            if op != X or not xs or atoms(xs[0]) != {Y}:
                continue
            p = orbit(f, xs[0], xs[1:])
            if p:
                return dict(p, outer=outer, inner=inner)


def search(t, full=False):
    if not free(t) <= {0}:
        return
    t = beta(t, -10)
    for cut in range(10):
        if not bounded(t):
            return
        f, args = split(t)
        if type(f) == int:
            return
        if not args:
            if not full:
                return
            t = beta(f[0], -10)
            continue
        if f == args[0] and not free(f) and (p := infer(f)):
            return dict(p, rule="orbit", cut=cut)
        t = contract(t)
