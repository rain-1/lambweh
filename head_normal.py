"""Head normal forms below lambdas. A neutral head leaves full NF open. Note 41."""

import argparse
from typing import NamedTuple

from algebra import free
from blc import parse


class Signature(NamedTuple):
    weak_steps: int
    head_steps: int
    binders: int
    variable: int
    arguments: int


def expose(value, fuel, outer=0):
    """Return a head signature and the suspended arguments in source order."""
    if type(fuel) != int or fuel < 0:
        raise ValueError("expected a nonnegative beta budget")
    if type(value) == int:
        return Signature(0, 0, 0, value, 0), []
    t, env = value
    stack = []
    steps = binders = 0
    weak = None
    while True:
        if type(t) == int:
            val = env[t]
            if type(val) == int:
                first = steps if weak is None else weak
                sig = Signature(first, steps, binders, val, len(stack))
                return sig, stack[::-1]
            t, env = val
        elif len(t) == 2:
            t, arg = t
            stack.append(env[arg] if type(arg) == int else (arg, env))
        else:
            if stack:
                if steps == fuel:
                    return None
                val = stack.pop()
                steps += 1
            else:
                if weak is None:
                    weak = steps
                binders += 1
                val = outer + binders
            t, env = t[0], (val,) + env


def signature(t, fuel=2000000):
    """Report the outermost-first binder number. Count only beta contractions."""
    if free(t):
        raise ValueError("expected a closed term")
    result = expose((t, ()), fuel)
    return result[0] if result else None


def profile(t, fuel=2000000):
    """A head and its children. Each head receives its own budget."""
    if free(t):
        raise ValueError("expected a closed term")
    root = expose((t, ()), fuel)
    if root:
        sig, pending = root
        yield sig
        for arg in pending:
            result = expose(arg, fuel, sig.binders)
            yield result[0] if result else None


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--fuel", type=int, default=2000000)
    cli.add_argument("--children", action="store_true")
    args = cli.parse_args()
    term = parse(args.bits)
    if args.children:
        for i, row in enumerate(profile(term, args.fuel)):
            print(i, row)
    else:
        print(signature(term, args.fuel))
