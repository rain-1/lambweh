"""Universal normalization checks and a cut after duplication. Notes 68 and 69."""

import argparse
from collections import deque
import json
import tempfile

from algebra import free
from blc import parse
from fragile import A, A_BODY, F, K, X, Y, box, call, compose, graph, source
from head_normal import expose
from nonerasing import COMP, nonerasing
from refine import lift as shift
import word_cover as wc
from word_counts import count_trees


def chain(first, *rest):
    """Right-associated composition of one or more nonempty words."""
    if not rest:
        return first
    return compose(first, chain(*rest))


def blues(t, n=1):
    for _ in range(n):
        t = "H", t
    return t


def context(t):
    return blues(box(t))


def lift(t):
    return chain(A, box(t))


P = blues(chain(A, A, box(lift(X))))
BASE = chain(lift(P), lift(X))


def layer(t):
    return chain(X, lift(P), lift(t))


def z(n):
    t = X
    for _ in range(n):
        t = layer(t)
    return t


def g(t):
    return blues(chain(A, A, box(lift(t))), 2)


def j(t):
    return blues(chain(lift(P), lift(t)))


def delta(t):
    return call(A, call(A, lift(layer(t))))


def middle_cut(part):
    """Make a single contiguous cut in just the middle copy of E.

    Keep even adjacent rigid names in the other copies. Here Y marks
    inherited occurrences, as in note 67. Use the ordinary proof mode.
    """
    source(part, mark_y=True)  # check the route from the actual split
    d = chain(P, lift(P), Y)
    u = chain(lift(P), lift(d))
    h = chain(P, lift(P), Y, X, u)
    e = context(chain(X, X, u, X, u, box(chain(X, u))))
    middle = context(chain(X, box(h)))
    return context(chain(lift(e), lift(chain(middle, lift(e)))))


def uniform(exe, t):
    """Prove N(t) for arbitrary SN inputs K and SN-preserving inputs Y."""
    if t in (X, F, K, Y):
        return 0
    proof = wc.run(exe, "uniform", [graph(t)])
    return None if proof is None else proof[0]


def templates(exe):
    # Distinct from middle_cut. Here the names K and Y are type assumptions.
    goals = {
        "A_preserves_endomorphisms": call(call(A, Y), K),
        "base": BASE,
        "base_preserves_endomorphisms": call(call(BASE, Y), K),
        "one_B_preserves_endomorphisms": call(call(blues(BASE), Y), K),
        "base_four_blues": call(blues(BASE, 4), K),
        "arbitrary_suffix": g(layer(chain(X, K))),
        "endomorphism": delta(chain(X, Y)),
        "extra_B": j(blues(z(1))),
    }
    return {name: uniform(exe, t) for name, t in goals.items()}


def expand(t):
    """Ordinary de Bruijn syntax over one free variable, for the negative tests."""
    if t == A:
        return A_BODY
    if t == X:
        return 0
    match t:
        case ("B", u):
            return COMP, expand(u)
        case ("H", u):
            return (COMP, expand(u)), COMP
        case ("@", u, v):
            return expand(u), expand(v)
    raise ValueError("unexpected constructor")


DOUBLE = ((0, 0),)


def lambdas(n, body):
    for _ in range(n):
        body = (body,)
    return body


def probe(k):
    """Two normal operands. The first uses free X, the second is closed."""
    r = ((0, DOUBLE),)
    if k == 0:
        m = lambdas(2, ((3, 1), (0, 0)))  # under the parameter of the probe
    elif k == 1:
        m = lambdas(4, (((0, 3), 2), (1, 1)))
    else:
        raise ValueError("no probe")
    return (((0, r), m),)


def omega_below(t, path):
    """A sufficient negative check for nonerasing terms with at most one free X."""
    if not nonerasing(t):
        return False
    value = t, (-1,)
    depth = 0
    for i in path:
        step = expose(value, 10000, depth)
        if not step or not 0 <= i < len(step[1]):
            return False
        head, children = step
        depth += head.binders
        value = children[i]
    if type(value) is int:
        return False
    body, env = value
    match body:
        case (int(a), int(b)) if a == b and 0 <= a < len(env):
            return type(env[a]) is tuple and env[a][0] == DOUBLE
    return False


def branch(k):
    return (0,) * 12 + (1,) + ((0,) * 4 + (1,)) * 8 + (0,) * k


def counterexample(k):
    return omega_below((expand(blues(BASE, k)), probe(k)), branch(k) + (1 + k,))


def ordered_probe(arity):
    """A closed normal probe using the copiers from note 64."""
    def copier(p):
        inside = (3, 1), (shift(p, 4), (2, 0))
        return lambdas(2, (1, lambdas(2, inside)))

    r = lambdas(2, (1, copier((3, 0))))
    if arity < 0:
        raise ValueError("negative arity")
    p = arity
    for i in reversed(range(arity)):
        p = p, i
    m = lambdas(arity, copier(p))
    return lambdas(3, ((2, r), m))


# Lambda z s t. z (r s) (m t), over free X, r, m.
SYMBOLIC = lambdas(3, ((2, (4, 1)), (5, 0)))


def arity_at(head, args, depth):
    if head.variable != -2 or len(args) < 2:
        return None
    child = expose(args[1], 10000, depth + head.binders)
    if child and not child[0].binders and child[0].variable == -3 and child[1]:
        return len(child[1]) - 1


def refute_preservation(t, budget=5000):
    """Find an ordered normal input on which a lambda-I operator diverges.

    A hit gives the path in the symbolic application, arity, and concrete
    input. Exhaustion gives no information about preservation or termination.
    """
    if free(t) - {0} or not nonerasing(t):
        return None
    todo = deque([(((t, SYMBOLIC), (-1, -2, -3)), (), 0)])
    for _ in range(budget):
        if not todo:
            break
        value, path, depth = todo.popleft()
        step = expose(value, 10000, depth)
        if not step:
            continue
        head, args = step
        n = arity_at(head, args, depth)
        if n is not None and n < 256:
            return path, n, ordered_probe(n)
        for j, u in enumerate(args):
            if type(u) is not int:
                todo.append((u, path + (j,), depth + head.binders))


def relay(k):
    """Replay the specified path without running the breadth-first search."""
    value = ((expand(blues(BASE, k)), SYMBOLIC), (-1, -2, -3))
    depth = 0
    for i in branch(k):
        step = expose(value, 10000, depth)
        if not step or i >= len(step[1]):
            return False
        depth += step[0].binders
        value = step[1][i]
    top = expose(value, 10000, depth)
    return bool(top and not top[0].binders and arity_at(*top, depth) == k + 1)


def route(exe):
    """Check the two word expansions between the projections in note 68."""
    left = context(chain(X, box(z(1))))
    right = chain(context(z(1)), X)
    start = chain(lift(left), lift(right))
    pair = context(chain(g(z(2)), g(layer(chain(z(1), g(z(2)))))))
    return [wc.run(exe, "implies", [graph(u), graph(v)]) is not None
            for u, v in [(start, j(z(1))), (j(z(1)), pair)]]


def measure(exe, part):
    t = middle_cut(part)
    proof = wc.run(exe, "prove", [graph(t)])
    if proof is None:
        return None
    lengths = []
    for up in (False, True):
        (m, e), = count_trees([t], precision=4096, bound_weight=0, up=up)
        lengths.append(m.bit_length() + e)
    if lengths[0] != lengths[1]:
        raise ArithmeticError("uncertified bit length")
    return dict(states=proof[0], free_bits=lengths[0],
                marked_height=count_trees([t], paths=True)[0])


def audit(part):
    with tempfile.TemporaryDirectory() as tmp:
        exe = wc.build(tmp)
        return dict(middle=measure(exe, part), implications=route(exe),
                    counterexamples=[counterexample(k) for k in (0, 1)],
                    relays=[relay(k) for k in (0, 1)],
                    templates=templates(exe))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    args = cli.parse_args()
    split = wc.rs.split(parse(args.bits), [5])
    if not split:
        print("unknown")
    else:
        print(json.dumps(audit(split[5]), indent=2))
