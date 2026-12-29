"""Full normal-order costs. Combine shared heads with Church Growth report 476.

Input uses Lambweh's zero-based de Bruijn syntax. Count unshared BLC bits and
leftmost-outermost beta contractions. Resource exhaustion gives no verdict.
"""
from functools import cache

from blc import encode
from normal_size import Limit, Size


def require(test, message):
    if not test:
        raise ValueError(message)


def weighted(t, limit=35000, *, weights=200000):
    """Like normal_size.trees, with a separate table for occurrence weights."""
    # Internally 0 is rigid, positive indices are bound and node IDs start
    # above every source index. Substitution cannot raise any bound index.
    try:
        first = len(encode(t)) + 1
    except RecursionError as err:
        raise Limit from err
    nodes = [None] * first
    need = list(range(first))
    visits = 0

    def pay():
        nonlocal visits
        visits += 1
        if visits > 20*limit + 4*weights:
            raise Limit

    # In the weight tree zero means empty, -m is a multiplicity m at a leaf.
    # A binder has the body on the left and nothing on the right.
    branches = [(0, 0)]
    totals = [0]

    @cache
    def node(f, a=-1):
        if len(nodes) >= limit:
            raise Limit
        need.append(max(0, need[f]-1) if a == -1 else max(need[f], need[a]))
        nodes.append((f, a))
        return len(nodes)-1

    def pack(v, depth=0):
        if type(v) is int:
            require(0 <= v < depth, "open input")
            return v+1
        require(isinstance(v, tuple) and len(v) in (1, 2), "term")
        return node(*(pack(x, depth+(len(v) == 1)) for x in v))

    @cache
    def sub(v, a, d=1):
        pay()
        if need[v] < d:
            return v
        if v < first:
            require(v <= d, "open closure")
            return a if v == d else v
        f, z = nodes[v]
        if z == -1:
            return node(sub(f, a, d+1))
        return node(sub(f, a, d), sub(z, a, d))

    def total(w):
        return -w if w < 0 else totals[w]

    @cache
    def pair(u, v):
        if not (u or v):
            return 0
        if len(branches) > weights:
            raise Limit
        branches.append((u, v))
        totals.append(total(u)+total(v))
        return len(branches)-1

    @cache
    def add(u, v):
        pay()
        if not u or not v:
            return u or v
        if u < 0:
            require(v < 0, "weight alignment")
            return u+v
        require(v > 0, "weight alignment")
        a, b = branches[u]
        c, d = branches[v]
        return pair(add(a, c), add(b, d))

    @cache
    def pull(v, w, d=1):
        # Split the output weights of sub(v, a, d) between v and a.
        # The argument itself is unnecessary. Its copies are aligned by position.
        pay()
        if not w or need[v] < d:
            return w, 0
        if v < first:
            require(v == d, "weight on an unbound index")
            return 0, w
        require(w > 0, "branch")
        f, z = nodes[v]
        left, right = branches[w]
        if z == -1:
            a, b = pull(f, left, d+1)
            require(not right, "binder")
            return pair(a, 0), b
        a, b = pull(f, left, d)
        c, e = pull(z, right, d)
        return pair(a, c), add(b, e)

    @cache
    def head(v):
        # Expose an abstraction or a variable spine, retaining raw operands.
        if v == 0:
            return 0, 0
        f, z = nodes[v]
        if z == -1:
            return v, 0
        h, k = head(f)
        if h and nodes[h][1] == -1:
            result, more = head(sub(nodes[h][0], z))
            return result, k+1+more
        return node(h, z), k

    @cache
    def back(v, w):
        # Pull a weight tree on head(v) back to one on v. Same head may
        # have different uses, hence both parts of the cache key matter.
        pay()
        if not w or v == 0:
            return w
        f, z = nodes[v]
        if z == -1:
            return w
        h, _ = head(f)
        if h and nodes[h][1] == -1:
            body = nodes[h][0]
            prev, arg = pull(body, back(sub(body, z), w))
            return pair(back(f, pair(prev, 0)), arg)
        left, right = branches[w]
        return pair(back(f, left), right)

    @cache
    def profile(v):
        h, k = head(v)
        if h == 0:
            return 2, k, back(v, -1)
        f, z = nodes[h]
        if z == -1:
            b, n, w = profile(sub(f, 0))
            old, fresh = pull(f, w)
            require(fresh <= 0, "binder weights")
            return b+2+total(old), k+n, back(v, pair(old, 0))
        b, n, left = profile(f)
        c, m, right = profile(z)
        return b+c+2, k+n+m, back(v, pair(left, right))

    try:
        bits, steps, w = profile(pack(t))
        require(not w, "free variable")
        return Size(bits, steps)
    except RecursionError as err:
        raise Limit from err
    finally:
        for fn in (node, sub, pair, add, pull, head, back, profile):
            fn.cache_clear()
