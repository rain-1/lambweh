"""Finite controls for the nested square and the listed five-copy spine.

Run with python3 -BO formal/square/independent.py. No project imports.
This tests the inputs and small instances, never the astronomical outputs.
"""

SQUARE = "0100011010000101100001011000000111001110101010"
OLD46 = "0001000101011010101000010110000001110011101010"
SPINE = "010001010101101010101000010110000001110011101010"


def check(ok, label):
    if not ok:
        raise ValueError(label)


# Positive integers are one-based de Bruijn indices. A unary tuple
# binds an index, a pair denotes an application.
def decode(bits):
    def read(i, depth):
        j = i
        while j < len(bits) and bits[j] == "1":
            j += 1
        check(j < len(bits) and bits[j] == "0", "incomplete code")
        if j != i:
            check(j - i <= depth, "open index")
            return j - i, j + 1
        check(i + 1 < len(bits), "incomplete prefix")
        if bits[i + 1] == "0":
            body, k = read(i + 2, depth + 1)
            return (body,), k
        check(bits[i + 1] == "1", "non-binary code")
        op, k = read(i + 2, depth)
        arg, k = read(k, depth)
        return (op, arg), k

    term, end = read(0, 0)
    check(end == len(bits), "unread suffix")
    return term


def encode(term):
    if isinstance(term, int):
        return "1" * term + "0"
    if len(term) == 1:
        return "00" + encode(term[0])
    return "01" + encode(term[0]) + encode(term[1])


def normal(term):
    # A closure is (code, environment). A negative code -d is a
    # rigid name introduced when quoting the binder at level d.
    work = 5_000_000

    def quote(closure, depth):
        nonlocal work
        stack = []
        code, env = closure
        while True:
            work -= 1
            check(work >= 0, "finite check exceeded budget")
            if isinstance(code, int):
                if code < 0:
                    out = depth + code + 1
                    while stack:
                        out = out, quote(stack.pop(), depth)
                    return out
                code, env = env[code - 1]
            elif len(code) == 2:
                stack.append((code[1], env))
                code = code[0]
            elif stack:
                code, env = code[0], (stack.pop(),) + env
            else:
                body = code[0], ((-depth - 1, ()),) + env
                return (quote(body, depth + 1),)

    return quote((term, ()), 0)


def apply(term, *args):
    for arg in args:
        term = term, arg
    return term


def iterate(op, count, seed):
    for _ in range(count):
        seed = op, seed
    return seed


def numeral(n):
    return ((iterate(2, n, 1),),)


def wrap(closed):
    return (apply(1, closed, 1),)


def contract_top(term):
    # Only used directly below the root of a closed term. The supplied
    # operand is closed, so it cannot acquire any new bindings.
    def fill(t, index):
        if isinstance(t, int):
            check(t <= index, "non-closed operator")
            return arg if t == index else t
        return tuple(fill(child, index + (len(t) == 1)) for child in t)

    op, arg = term
    body, = op
    return fill(body, 1)


def body_tree(payload, n):
    tree = 1
    for _ in range(n):
        tree = apply(tree, payload, tree)
    return (tree,)


def main():
    d = numeral(2)
    ell = wrap(d)
    s = wrap(ell)
    twice = ((1, 1),)
    five = (apply(1, 1, 1, 1, 1),)
    square, spine = decode(SQUARE), decode(SPINE)
    check(len(SQUARE) == 46 and square == (twice, s), "46-bit syntax")
    check(len(SPINE) == 48 and spine == (five, ell), "48-bit syntax")
    four = (apply(1, 1, 1, 1),)
    check(len(OLD46) == 46 and decode(OLD46) == ((four, ell),), "padded four")
    check(decode("00" + SQUARE) == (square,), "padded square")
    check(encode(square) == SQUARE and encode(spine) == SPINE, "round trip")
    check([len(encode(t)) for t in (d, ell, s)] == [16, 26, 36], "costs")

    # Closed, literal launch reductions, taking one head step at a time.
    first = contract_top(square)
    check(first == (s, s), "square launch")
    second = contract_top(first)
    check(second == apply(s, ell, s), "square step two")
    third = contract_top(second[0]), second[1]
    check(third == apply(ell, ell, ell, s), "square step three")
    check(contract_top(spine) == apply(ell, ell, ell, ell, ell), "spine launch")

    # Leave an arbitrary operator rigid under an outer binder.
    # These are beta-only tests, including under the remaining lambdas.
    for a in range(1, 5):
        for b in range(1, 5):
            check(normal((numeral(a), numeral(b))) == numeral(b**a), "power")
            blocks = ((numeral(a), (numeral(b), 1)),)
            expected = ((iterate(2, a*b, 1),),)
            check(normal(blocks) == expected, "composition")
    check(2**3 != 2*3, "composition control")
    for n in range(1, 9):
        # With one rigid name in scope, the nested generator has body x A x.
        open_generator = (apply(1, 2, 1),)
        check(normal(((open_generator, numeral(n)),)) ==
              (iterate(1, n, numeral(n)),), "numerical seed")
        q = numeral(n), 1
        expected = (iterate(1, n, d), (iterate(2, n, 1),))
        check(normal(((ell, q),)) == (expected,), "iterate update")
        check(normal((apply(numeral(n), 1, 1),)) ==
              (iterate(1, n - 1, (1, 1)),), "spine decrement")

    # Replace D by C1 to obtain a whole end-to-end instance with k_i = e = 1.
    small_l = wrap(numeral(1))
    small_s = wrap(small_l)
    check(normal((five, small_l)) == small_l, "small spine")
    check(normal((twice, small_s)) == small_s, "small square")
    for a in range(1, 6):
        q = numeral(a), small_s
        check(normal((small_l, q)) == normal(q), "small block update")

    for op, payload, scale in ((ell, d, 22), (s, ell, 32)):
        for j in range(11):
            out = normal((numeral(j), op))
            check(out == body_tree(payload, j), "tree shape")
            check(len(encode(out)) == scale * 2**j - scale + 4, "unshared size")
    # The *actual* base product can still be fully materialized.
    check(normal((ell, d)) == numeral(16), "f(2)")
    base = normal((ell, ell))
    check(base == body_tree(d, 16), "k2")
    check(len(encode(base)) == 1_441_774, "L L size")
    print("46/48 BLC launch, numeral and block laws, small spines and squares OK")
    print("Full normal form of L L has 1441774 bits")


if __name__ == "__main__":
    main()
