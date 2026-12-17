"""Remove redundant arguments from a head normal form. Note 55."""

import argparse

from blc import parse
from head_normal import expose


def modulo(value, outer, earlier, fuel, nodes):
    """Finish a full normal form with earlier siblings left as holes."""
    pending = [(value, outer)]
    counts = [0] * len(earlier)
    steps = variables = binders = 0
    while pending:
        v, depth = pending.pop()
        if v in earlier:
            counts[earlier.index(v)] += 1
            continue
        if variables >= nodes:
            return
        result = expose(v, fuel - steps, depth)
        if not result:
            return
        sig, args = result
        steps += sig.head_steps
        variables += 1
        binders += sig.binders
        pending.extend((a, depth + sig.binders) for a in args)
    return dict(steps=steps, variables=variables, binders=binders, copies=counts)


def run_of_prefixes(sig, args, fuel, nodes):
    """Follow last arguments, then check that the exit requires the old prefix."""
    if len(args) < 2:
        return
    prefix, current = args[:-1], args[-1]
    outer = sig.binders
    steps = 0
    for n in range(1, nodes + 1):
        result = expose(current, fuel - steps, outer)
        if not result:
            return
        head, children = result
        outer += head.binders
        steps += head.head_steps
        if head.variable == sig.variable and children[:-1] == prefix:
            current = children[-1]
            continue
        # The exit is current, before this last head exposure. Any one
        # of its children containing the prefix suffices for coverage.
        for j, v in enumerate(children, 1):
            witness = expose(v, fuel - steps, outer)
            if witness and witness[1][:len(prefix)] == prefix:
                return dict(copies=n, steps=steps - head.head_steps,
                            binders=outer - sig.binders - head.binders,
                            exit_head=head, witness_child=j, witness_head=witness[0])
        return


def analyze(t, fuel=2000000, probe=8192):
    root = expose((t, ()), fuel)
    if not root:
        return
    sig, args = root
    pieces = [modulo(x, sig.binders, args[:i], probe, probe) for i, x in enumerate(args)]
    return dict(head=sig, pieces=pieces, remaining=[i + 1 for i, p in enumerate(pieces) if not p],
                prefix=run_of_prefixes(sig, args, probe, probe))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="+")
    cli.add_argument("--probe", type=int, default=8192)
    options = cli.parse_args()
    for bits in options.bits:
        print(bits, analyze(parse(bits), probe=options.probe))
