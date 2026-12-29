"""Parametric arities with a zero case at every abstraction. Note 213."""
from functools import cache

from algebra import free
from blc import parse
from refine import beta, bounded, simplify
from nf_table import advance

INF = (-1, 0)
ZERO = (0, 0)


class Limit(Exception):
    pass


def verdict(t, p=1, q=1, weak=False, budget=16000):
    """Prove zero grade. False on failure to derive or exceeding the budget."""
    if type(p) is not int or type(q) is not int or min(p, q) < 1:
        raise ValueError("positive weights required")

    def add(a, k):
        return a[0], a[1] + k

    @cache
    def slots(t):
        return free(t)

    def check(t, env, n):
        if type(t) is int:
            a, k = env[t]
            return a != -1 and a & n[0] == a and k <= n[1]
        if len(t) == 1:
            used = slots(t)
            env = tuple(env[j] if j in used else INF for j in range(max(used, default=-1)+1))
            # Remove independent parameters from the target allowance.
            support = 0
            for mask, k in env:
                if mask != -1:
                    support |= mask
            n = n[0] & support, n[1]
        return run(t, env, n)

    @cache
    def run(t, env, n):
        if run.cache_info().misses > budget:
            raise Limit
        if len(t) == 2:
            f, a = t
            return check(f, env, ZERO) or (check(f, env, add(n, p)) and
                                           check(a, env, add(n, q)))

        # Zero is possible precisely when the constant offset vanishes.
        if n[1] == 0:
            if weak:
                return False
            fixed = tuple((a & ~n[0], k) if a != -1 else INF for a, k in env)
            if not check(t[0], (INF,) + fixed, ZERO):
                return False
            if n == ZERO:
                return True

        # A lower bound m for max(0,n-p). Cover output allowances m and
        # m+1+s with a fresh independent natural-number parameter s.
        m = add(n, -p) if n[1] >= p else ZERO
        if not check(t[0], (add(m, q),) + env, m):
            return False
        support = 0
        for mask, k in env:
            if mask != -1:
                support |= mask
        nxt = m[0] | (1 << support.bit_length()), m[1]+1
        return check(t[0], (add(nxt, q),) + env, nxt)

    try:
        return check(t, (INF,)*(max(free(t), default=-1)+1), ZERO)
    except (Limit, RecursionError):
        return False
    finally:
        slots.cache_clear()
        run.cache_clear()


def develop(t):
    if type(t) is int:
        return t
    if len(t) == 2 and type(t[0]) is tuple and len(t[0]) == 1:
        u = beta(develop(t[0][0]), develop(t[1]))
    else:
        u = tuple(map(develop, t))
    if not bounded(u):
        raise Limit
    return u


def variants(t, broad=False):
    for policy in (("parallel", "develop", "head", "mixed") if broad else ("parallel",)):
        u = t
        for i in range(14):
            if not bounded(u):
                break
            yield policy, i, u
            try:
                if policy == "parallel":
                    u = simplify(u)
                elif policy == "develop":
                    u = develop(u)
                else:
                    u = advance(u, 1, True)
                    if policy == "mixed" and i % 2:
                        u = simplify(u)
            except (ValueError, RecursionError, Limit):
                break


def search(bits, broad=False):
    seen = set()
    for policy, i, t in variants(parse(bits), broad):
        if t in seen:
            continue
        seen.add(t)
        for p, q in ((1, 1), (1, 2), (1, 3), (2, 1), (2, 3), (3, 2), (1, 4)):
            if verdict(t, p, q, budget=100000 if broad else 8000):
                head = policy in ("parallel", "develop") and verdict(t, p, q, True, 100000)
                return (policy, i, p, q, "diverge" if head else "unknown")
