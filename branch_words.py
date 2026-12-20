"""Two sufficient tests for infinite branches under rigid heads. Notes 98–99."""

from algebra import free
from indexed import X, Y, Z, trace, reaches
from induction import split


def rigid(t):
    for steps, u in trace(t):
        head, _ = split(u)
        if type(head) == int and head >= 0:
            return steps


def skips(f):
    # F x -> x (H x), H x y -> x (K y) (x y) R1 ... Rs
    for outer, u in trace((f, X)):
        h, args = split(u)
        if h != X or len(args) != 1:
            continue
        for inner, v in trace((args[0], Y)):
            op, vs = split(v)
            if op != X or len(vs) < 3:
                continue
            pop = reaches((vs[0], Z), Y)
            copy = reaches(vs[1], (X, Y))
            pads = [rigid(z) for z in vs[2:]]
            if pop and copy is not None and None not in pads:
                return dict(
                    lemma="skips",
                    outer=outer,
                    inner=inner,
                    pop=pop,
                    copy=copy,
                    pads=pads,
                )


def padovan(f):
    # F x y -> x y (x (λz a.z (x a))) ... . Extra operands stay to the right.
    for steps, u in trace(((f, X), Y)):
        h, args = split(u)
        if h == X and args[:2] == [Y, (X, (((1, (X, 0)),),))]:
            return dict(lemma="padovan", steps=steps, extra=len(args) - 2)


def search(t):
    if not free(t) <= {0}:
        return
    for cut, u in trace(t, 10):
        h, args = split(u)
        if args and h == args[0] and (p := skips(h)):
            # Skips gives a rigid head and survives any trailing stack.
            return dict(rule="branch_words", cut=cut, **p)
        # Right-associated chain of at least two copies, no trailing stack.
        copies = 1
        while type(u) == tuple and len(u) == 2 and u[0] == h:
            copies += 1
            u = u[1]
        if copies >= 2 and u == h and (p := padovan(h)):
            return dict(rule="branch_words", cut=cut, copies=copies, **p)


# Concrete nested-word calculation for checking the recurrence against reduction.
# F is 0. A tuple w denotes the single letter H(w).
def reverse_payloads(w):
    return tuple(v for a in reversed(w) if a != 0 for v in a)


def step(w):
    prefix, last = w[:-1], w[-1]
    if 0 not in prefix:
        raise ValueError("no F in prefix")
    h = prefix[len(prefix) - prefix[::-1].index(0) :]
    r = reverse_payloads(prefix)
    b = (last,) + reverse_payloads(h)
    child = reverse_payloads(r) + reverse_payloads((last,)) + b + (b,)
    arity = prefix.count(0) + r.count(0) + int(last == 0)
    return arity, child


def arities():
    # Unpadded F F only.
    yield 2
    a, b, c = 1, 2, 2
    while True:
        yield a
        a, b, c = b, c, a + b
