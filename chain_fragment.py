"""Finite-chain membership by label and probe cutoffs. Notes 83 and 86."""

from algebra import free
from probe_order import synthesize


def _cutoff(t, allow_open_operators):
    if free(t):
        raise ValueError("closed input required")
    closed = set()
    eta = False

    def visit(u, operator=False):
        nonlocal eta
        if type(u) == int:
            return True
        if len(u) == 1:
            if not free(u):
                closed.add(u)
            elif not (operator and allow_open_operators):
                body = u[0]
                if not (
                    type(body) == tuple
                    and len(body) == 2
                    and type(body[0]) == int
                    and body[0] > 0
                    and body[1] == 0
                ):
                    return False
                eta = True
            return visit(u[0])
        return visit(u[0], True) and visit(u[1])

    if not visit(t):
        return None
    return len(closed) + 2 + int(eta)


def bound(t):
    """Sufficient label count in the original fragment, or None."""
    return _cutoff(t, False)


def probe_bound(t):
    """Sufficient probes allowing arbitrary open operators, or None."""
    return _cutoff(t, True)


def decide(t):
    """Certificate on success, None for nonmembership. Reject unsupported input."""
    n = bound(t)
    if n is not None:
        return synthesize(t, probes=n, labels=n)
    k = probe_bound(t)
    if k is None:
        raise ValueError("no syntactic cutoff available")
    return synthesize(t, probes=k)


if __name__ == "__main__":
    import argparse

    import blc

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    t = blc.parse(parser.parse_args().bits)
    if probe_bound(t) is None:
        parser.error("outside the fragment")
    if bound(t) is not None:
        print("Sufficient labels", bound(t))
    else:
        print("Sufficient probes", probe_bound(t))
    print(decide(t) or "No finite chain gives zero.")
