"""Finite-chain membership when all open abstractions are eta wrappers. Note 83."""

from algebra import free
from probe_order import synthesize


def bound(t):
    """Sufficient label count, or None outside the supported fragment."""
    if free(t):
        raise ValueError("closed input required")
    closed = set()
    eta = False

    def visit(u):
        nonlocal eta
        if type(u) == int:
            return True
        if len(u) == 1:
            if not free(u):
                closed.add(u)
            else:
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
        return all(visit(x) for x in u)

    if not visit(t):
        return None
    return len(closed) + 2 + int(eta)


def decide(t):
    """Certificate on success, None for nonmembership. Reject unsupported input."""
    n = bound(t)
    if n is None:
        raise ValueError("open abstraction outside the eta fragment")
    return synthesize(t, probes=n, labels=n)


if __name__ == "__main__":
    import argparse

    import blc

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    t = blc.parse(parser.parse_args().bits)
    if bound(t) is None:
        parser.error("outside the fragment")
    print("Sufficient labels", bound(t))
    print(decide(t) or "No finite chain gives zero.")
