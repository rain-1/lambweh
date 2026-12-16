"""Universal blocks of exponents for D F, F x = x (λy. y^p ((y^k I) x))."""


def family(p, k):
    if min(p, k) < 1:
        raise ValueError("positive exponents required")
    u = (0,)
    for _ in range(k):
        u = (0, u)
    u = (u, 1)
    for _ in range(p):
        u = (0, u)
    return (((0, 0),), ((0, (u,)),))


class Unproved(Exception):
    """No uniform trace has been established."""


class Cycle(Exception):
    pass


def block(p, k, dp=0, dk=0):
    """Cover (p+i*dp,k+j*dk) for every i,j >= 0, or raise Unproved."""
    if min(p, k) < 1 or min(dp, dk) < 0:
        raise ValueError
    known = {}
    active = []
    periods = set()
    visited = set()

    def repeat(y, start, n, stride):
        v = start
        seen = {}
        for i in range(n):
            if v in seen:
                period = i - seen[v]
                if stride % period == 0:
                    periods.add(period)
                    for _ in range((n - i) % period):
                        v = app(y, v)
                    return v
            seen[v] = i
            v = app(y, v)
        if stride:
            if v not in seen or stride % (n - seen[v]):
                raise Unproved
            periods.add(n - seen[v])
        return v

    # Value codes: 0 is I, 1 is F, x+2 is G(x). No bottom label here.
    def app(f, y):
        pair = (f, y)
        if pair in known:
            return known[pair]
        if pair in active:
            raise Cycle(active[active.index(pair) :])
        if len(active) > 64:
            raise Unproved
        active.append(pair)
        visited.add(pair)
        if f == 0:
            v = y
        elif f == 1:
            v = app(y, y + 2)
        else:
            a = repeat(y, 0, k, dk)
            b = app(a, f - 2)
            v = repeat(y, b, p, dp)
        active.pop()
        known[pair] = v
        return v

    try:
        result = app(1, 1)
        cycle = []
    except Cycle as e:
        result = None
        cycle = e.args[0]
    return {
        "p": p,
        "k": k,
        "dp": dp,
        "dk": dk,
        "result": result,
        "cycle": cycle,
        "periods": sorted(periods),
        "pairs": len(visited),
    }


def classes(first, period=12):
    return [(n, 0 if n < first else period) for n in range(1, first + period)]


def halts(p, k):
    if min(p, k) < 1:
        raise ValueError
    if p == 1:
        return k <= 2
    if p % 6 == 1:
        return k % 3 == 2
    if p % 6 == 3:
        return k % 3 != 1
    if p % 6 == 5:
        return k % 12 in (0, 3, 5, 8, 9, 11)
    return False


def verify():
    # Singletons 1,2,3 and twelve tails partition the positive integers.
    for p, dp in classes(4):
        for k, dk in classes(4):
            proof = block(p, k, dp, dk)
            if (proof["result"] is not None) != halts(p, k):
                raise ValueError(proof)
            yield proof


if __name__ == "__main__":
    import json

    for row in verify():
        print(json.dumps(row))
