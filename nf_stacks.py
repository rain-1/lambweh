"""Check the hypotheses of the five stack inductions in note 12."""

from balance import X, Y, reaches, reductions
from blc import parse
from refine import simplify


def K(x):
    return (x,)


def drop(x):
    return K(K(x))


def normal(t):
    """Compare tiny finite beta-conversions via explicit common reducts."""
    for _ in range(40):
        u = simplify(t)
        if t == u:
            return t
        t = u
    raise OverflowError


def check_rungs(f):
    # S x _ y = y (x y), R(x) y = y (x y).
    S = ((((0, (2, 0)),),),)
    if f != (((0, (0, S)), 0),):
        return

    def R(x):
        return ((0, (x, 0)),)

    c = R(S)
    d = R(c)
    e = R(d)
    p = ((0, c),)
    b = R(f)
    # The two infinite products are deliberately excluded here.
    pairs = [((f, S), p), ((f, p), e), ((f, (S, f)), b), ((b, c), e), ((f, e), R(e))]
    if not all(normal(a) == normal(z) for a, z in pairs):
        raise ValueError("conversion")
    return "rungs"


def prove(bits):
    for i, t in reductions(parse(bits), 5):
        if len(t) != 2 or t[0] != t[1]:
            continue
        f = t[0]

        def T(x):
            return (((x, 0), (1,)),)

        # Only use negative symbols or closed terms as arguments to templates.
        # K y inside the abstraction over y contains index one.
        if reaches((f, X), ((X, drop(X)), T(X))) and reaches((T(X), Y), ((X, Y), K(Y))):
            return {"rule": "stack", "lemma": "two_drops", "start": i}

        def U(x):
            return (((x, 0), ((2,),)),)

        if reaches((f, X), (X, (X, K(U(X))))) and reaches((U(X), Y), ((X, Y), drop(Y))):
            return {"rule": "stack", "lemma": "parity", "start": i}
        for swap in [False, True]:
            # B and T are templates. T(x) y = x (B(y)).
            def B(x, swap=swap):
                return (((x, ((2,),)), 0),) if swap else (((0, drop(x)), 0),)

            # Lift the reference to y when embedded in B(y).
            by = (((1, ((2,),)), 0),) if swap else (((0, ((3,),)), 0),)
            v = ((X, by),)
            if reaches((f, X), (X, v)) and reaches((v, Y), (X, B(Y))):
                return {
                    "rule": "stack",
                    "lemma": "duplicate" if swap else "cancel",
                    "start": i,
                }
        if check_rungs(f):
            return {"rule": "stack", "lemma": "rungs", "start": i}
