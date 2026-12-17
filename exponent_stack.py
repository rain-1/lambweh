"""Exact symbolic weak-head costs and full halting for a stack of iterates. Note 46."""

from indexed import trace
from induction import split

# D y z = z (lambda w. y w y)
D = (((0, (((2, 0), 2),)),),)


def turn(t):
    # R(t) = lambda w. t w t for closed t
    return (((t, 0), t),)


def read(t):
    i = 0
    while t != D and t != (D, D):
        if type(t) != tuple or len(t) != 1:
            return
        v = t[0]
        if type(v) != tuple or len(v) != 2 or v[0] != (v[1], 0):
            return
        i += 1
        t = v[1]
    return ["A" if t == D else "B", i]


def add_power(j, i):
    # A pair [j,i] denotes j + 2^i. No large exponent is evaluated.
    if type(i) == int and i <= 12 and type(j) == int:
        return j + 2**i
    return [j, i]


def run(stack, cut=0):
    offset, powers = cut, []
    initial = stack
    for rounds in range(65):
        (tag, i), *rest = stack
        if not rest:
            # B_0 alone is D D. All other letters are syntactic lambdas.
            offset += int(tag == "B" and i == 0)
            final = [tag, i]
        elif tag == "B":
            if type(i) != int or i + len(rest) > 256:
                return
            offset += i + 2
            stack = [rest[0], ["A", 1]] + [["B", j] for j in range(i)] + rest[1:]
            continue
        else:
            # A_i X reaches P(R^(2^i) X) in 3*2^i - 2 steps.
            (base, j), *tail = rest
            if type(i) == int and i <= 12:
                offset += 3 * 2**i
            else:
                powers.append(i)
            offset -= 2
            y = [base, add_power(j, i)]
            if tail:
                offset += 1
                stack = [tail[0], y] + tail[1:]
                continue
            final = ["P", y]
        return dict(
            rule="exponent_stack", cut=cut, initial=initial, rounds=rounds,
            final=final, offset=offset, powers=powers,
        )


def search(t):
    for cut, u in trace(t, 20):
        h, args = split(u)
        stack = [read(z) for z in [h] + args]
        if all(stack):
            return run(stack, cut)
