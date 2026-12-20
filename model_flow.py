"""Refine flow addresses by finite application labels. See note 89."""

from contextlib import ExitStack

import flow
import nf_flow
import probe_order
from algebra import free

# Label 1 acts as identity, 2 as successor with saturation at 3.
# No positive/positive product is zero. This model never wins on its own.
SUCCESSOR = probe_order.expand((0, 1, 2), ((0, 0, 1, 3), (0, 1, 2, 3), (0, 2, 3, 3)))
MODELS = (*probe_order.SHORTLIST, SUCCESSOR)
ALL = tuple(range(len(MODELS)))


def policy(models, k, mode):
    return (
        type(models) in (tuple, list)
        and 1 <= len(models) <= len(MODELS)
        and all(type(i) == int and 0 <= i < len(MODELS) for i in models)
        and len(set(models)) == len(models)
        and type(mode) == int
        and mode in (0, 1)
        and type(k) == int
        and 0 <= k <= 16
    )


def analyze(t, models=(6,), k=0, budget=2000, mode=0, *, diagnostic=None, full=False):
    """Allocate by (binder, history, operand labels). No root model shortcut."""
    if free(t) - ({0} if full else set()):
        raise ValueError("unbound variables")
    if not policy(models, k, mode) or type(budget) != int or not 1 <= budget <= 60000:
        raise ValueError("bad flow policy")
    with ExitStack() as stack:
        evaluators = [
            stack.enter_context(probe_order.interpreter(MODELS[i], limit=budget))
            for i in models
        ]

        def partition(u, env):
            return tuple(
                visit(
                    u,
                    tuple(
                        len(MODELS[models[i]]) - 1 if a == nf_flow.FRESH else a[1][1][i]
                        for a in env
                    ),
                )
                for i, visit in enumerate(evaluators)
            )

        try:
            if full:
                p = nf_flow._saturate((t,), k, budget, mode, partition, diagnostic)
                if p:
                    return dict(p, rule="nf_model_flow", models=list(models))
                return
            p = flow._saturate(t, k, budget, mode, diagnostic, partition)
        except OverflowError:
            if diagnostic is not None:
                diagnostic.update(status="model_limit")
            return
        if p:
            return dict(p, rule="model_flow", models=list(models), mode=mode)


def policies():
    for k in range(4):
        for mode in (1, 0):
            for ids in (ALL, (6,)):
                yield ids, k, mode


def extended(t, full=False, budget=60000):
    for ids, k, mode in policies():
        if p := analyze(t, ids, k, budget, mode, full=full):
            return p


def search(t, full=False):
    if not full and free(t):
        return
    for models, k, mode in [
        ((6,), 0, 0),
        ((2,), 0, 0),
        (ALL, 0, 0),
        ((6,), 1, 1),
        (ALL, 1, 1),
    ]:
        if p := analyze(t, models, k, 4000, mode, full=full):
            return p


def validate(t, p):
    if not isinstance(p, dict) or p.get("rule") not in ("model_flow", "nf_model_flow"):
        return False
    full = p["rule"] == "nf_model_flow"
    if free(t) - ({0} if full else set()) or not policy(
        p.get("models"), p.get("k"), p.get("mode")
    ):
        return False
    return analyze(t, p["models"], p["k"], 60000, p["mode"], full=full) == p


if __name__ == "__main__":
    import argparse
    import json

    from blc import parse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    parser.add_argument(
        "--full", action="store_true", help="seek absence of a full normal form"
    )
    parser.add_argument(
        "--deep",
        action="store_true",
        help="also try longer histories and 60,000 work units",
    )
    args = parser.parse_args()
    t = parse(args.bits)
    p = search(t, args.full)
    if not p and args.deep:
        p = extended(t, args.full)
    print(json.dumps(p))
