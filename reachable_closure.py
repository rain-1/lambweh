"""Discover a finite multiplication table for the normalizing trees of a λI leaf."""
import argparse
import json

from blc import encode, parse, subst
from normal_size import Limit
from reachable import search, validate
from reachable_audit import F, audit, check
from weighted_size import weighted


def used(t):
    """Free indices, rejecting erasing binders."""
    if type(t) is int:
        return {t}
    if len(t) == 2:
        return used(t[0]) | used(t[1])
    indices = used(t[0])
    if 0 not in indices:
        raise ValueError("the leaf must be nonerasing")
    return {i-1 for i in indices if i > 0}


def discover(leaf, cap=12, max_bits=512):
    """Return all normalizing tree shapes and the negative basis, or None.

    Tree 0 is one leaf. An ordered pair is a binary application. Never
    merge two shapes on the strength of matching observed outputs.
    """
    if used(leaf):
        raise ValueError("open leaf")
    good, bad = {}, {}
    pending = [0]
    while pending:
        t = pending.pop()
        bits = encode(((t,), leaf))
        if len(bits) > max_bits:
            return None
        proof = search(((t,), leaf))
        if proof:
            check(validate(((t,), leaf), proof), "failed replay")
            audit(bits, proof)
            bad[bits] = proof
            continue
        if len(good) >= cap:
            return None
        try:
            cost = weighted(subst(t, leaf))
        except (Limit, RecursionError):
            return None
        # The kth new survivor adds 2k-1 new products, including its square.
        pending.append((t, t))
        for s in good:
            pending.extend([(t, s), (s, t)])
        good[t] = cost
    check(len(good) + len(bad) == len(good)**2 + 1, "incomplete table")
    return good, bad


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("leaf", nargs="?", default=encode(F), help="closed nonerasing BLC")
    p.add_argument("--basis", action="store_true", help="print only negative certificates")
    args = p.parse_args()
    table = discover(parse(args.leaf))
    if table is None:
        raise SystemExit("unknown")
    good, bad = table
    if args.basis:
        print(json.dumps(bad, sort_keys=True, indent=2))
    else:
        for t, cost in good.items():
            print(t, cost)
        print(len(good), "normalizing trees,", len(bad), "minimal divergers")
