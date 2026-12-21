"""A six-class calculus of finite layers. See note 132."""

import blc
import digits
from reverse_iterates import I, power

H = (((0, ((0, I), 0)), 0),)


def constructor(p):
    if p < 1:
        raise ValueError(p)
    return (((1, power(0, p, 1)),),)


def is_constructor(t):
    if type(t) != tuple or len(t) != 1:
        return False
    u = t[0]
    if type(u) != tuple or len(u) != 1:
        return False
    v = u[0]
    if type(v) != tuple or len(v) != 2 or v[0] != 1:
        return False
    x = v[1]
    while type(x) == tuple and len(x) == 2 and x[0] == 0:
        x = x[1]
        if x == 1:
            return True
    return False


def apply(op, arg):
    if op == "I":
        return arg
    if op in ("B1", "B+"):
        if arg == "I":
            return "S1" if op == "B1" else "S+"
        if arg in ("S1", "S+", "D"):
            return "D"
    if op in ("S1", "S+", "D"):
        if arg in ("B1", "B+"):
            if op == "S1":
                return apply(arg, "I")
            if op == "S+":
                return "D"
        return "I"
    return None


def infer(t, env=()):
    if type(t) == int:
        return env[t] if 0 <= t < len(env) else None
    if t == I:
        return "I"
    if is_constructor(t):
        return "B1" if t == constructor(1) else "B+"
    if len(t) != 2:
        return None
    f, x = t
    arg = infer(x, env)
    if not arg:
        return None
    # A literal redex can bind a class without substituting a term.
    if type(f) == tuple and len(f) == 1 and not is_constructor(f):
        return infer(f[0], (arg,) + env)
    return apply(infer(f, env), arg)


def search(t):
    if infer(t) == "I":
        return {"rule": "identity_layers", "bits": 4}


if __name__ == "__main__":
    import call_table

    for p in range(1, 10):
        t = H, constructor(p)
        if not search(t):
            raise ArithmeticError(p)
        cost = digits.certify(t)
        print(
            p,
            len(blc.encode(t)),
            cost["digits"],
            cost["maps"],
            call_table.search(t)["calls"],
        )
