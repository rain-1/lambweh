"""On the orbit of operators fixing I, application multiplies exponents. Note 103."""

I = (0,)
D = ((0, 0),)
# λx.(λy.x y)x. Contracting inside its binder gives D (note 106).
EXPANDED_D = ((((1, 0),), 0),)


def app(t):
    return type(t) == tuple and len(t) == 2


def lam(t):
    return type(t) == tuple and len(t) == 1


def search(t):
    if not app(t) or t[0] not in (D, EXPANDED_D) or not lam(t[1]):
        return
    a = t[1][0]
    r = 0
    while app(a) and a[0] == 0:
        r += 1
        a = a[1]
    if not r or not lam(a) or not lam(a[0]):
        return
    body = a[0][0]
    q = used = identities = 0

    def fold(u, operator=False, final=False):
        nonlocal q, used, identities
        if final and u == 0:
            return u
        if not final and u == 1:
            q += 1
            used += int(operator)
            return u
        if not final and not operator and u == I:
            identities += 1
            return I
        if not app(u):
            raise ValueError
        f = fold(u[0], True)
        x = fold(u[1], False, final)
        if f == I:
            return x
        if f == 1 and x == I:
            return I
        return f, x

    try:
        v = fold(body, final=True)
    except ValueError:
        return
    m = 0
    while app(v) and v[0] == 1:
        m += 1
        v = v[1]
    if not m or v != 0:
        return
    return dict(
        rule="fixed_iterate", r=r, m=m, copies=q, applied=used, identities=identities
    )


def size(p, limit=4096):
    """Return (number of A iterations, full bits) if the iteration fits."""
    r, m = p["r"], p["m"]
    n = 1
    for _ in range(r):
        if m > 1 and r * n >= limit.bit_length():
            return
        n = m ** (r * n)
        if n > limit:
            return
    q, h, a = p["copies"], p["identities"], p["applied"]
    # B_1 under the outer binder. A y z has q+h applications.
    base = 4 + 5 * q + 6 * h
    bits, u = base, q
    for _ in range(n - 1):
        bits = base + a * (bits - 9) + (q - a) * (bits + u - 3)
        u *= q
    return n, bits + 2
