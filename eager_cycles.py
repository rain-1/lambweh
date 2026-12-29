"""Detect cyclic calls after collapsing neutral payloads. Note 212c."""
from functools import cache
from pathlib import Path
import csv
import sys

import blc


@cache
def free(t):
    if type(t) is int:
        return 1 << t
    if len(t) == 1:
        return free(t[0]) >> 1
    return free(t[0]) | free(t[1])


def relevant(t):
    if type(t) is int:
        return True
    if len(t) == 1:
        return bool(free(t[0]) & 1) and relevant(t[0])
    return relevant(t[0]) and relevant(t[1])


def decide(t, budget=20000, depth=2000):
    """Returns None for unknown, or a full divergence witness recipe."""
    strict = relevant(t)
    shapes = [None] * 4
    promised = set()
    # 0 neutral, 1 no weak head, 2 bad neutral, 3 unknown. Quote returns
    # 1 for full divergence and 0 for no information.
    refs, done, live = {}, {}, {}
    code = [("quote",), ("eval", t, (0,) * free(t).bit_length())]
    vals = []
    calls = peak = 0
    while code:
        inst = code.pop()
        op = inst[0]
        if op == "eval":
            _, u, env = inst
            if type(u) is int:
                vals.append(env[u])
            elif len(u) == 1:
                mask = free(u)
                e = tuple(v if mask >> i & 1 else 0 for i, v in enumerate(env[:mask.bit_length()]))
                node = u[0], e
                if node not in refs:
                    refs[node] = len(shapes)
                    shapes.append(node)
                vals.append(refs[node])
            else:
                code.extend([("call",), ("eval", u[1], env), ("eval", u[0], env)])
        elif op == "return":
            key = inst[1]
            if key[0] == 0 and vals[-1] == 1:
                vals[-1] = 2
            done[key] = vals[-1]
            del live[key]
        else:
            x = vals.pop()
            f = -1 if op == "quote" else vals.pop()
            key = f, x
            if key in done:
                vals.append(done[key])
                continue
            if key in live:
                if strict:
                    return ("strict", calls, len(live), len(live) - live[key])
                promised.add(key)
                vals.append(1)
                continue
            if len(live) > depth or calls >= budget:
                if strict:
                    return None
                vals.append(0 if f == -1 else 3)
                continue
            calls += 1
            code.append(("return", key))
            live[key] = len(live)
            peak = max(peak, len(live))
            if f == -1:
                if x >= 4:
                    code.extend([("quote",), ("call",)])
                    vals.extend([x, 0])
                else:
                    vals.append(1 if x in (1, 2) else 0)
            elif f >= 4:
                u, e = shapes[f]
                code.append(("eval", u, (x,) + e))
            elif f == 0:
                vals.append(x)
                code.append(("quote",))
            else:
                vals.append(f)
    if vals == [1] and all(done[key] == 1 for key in promised):
        return ("guarded", calls, peak, len(promised))
    return None


def controls():
    ident = (0,)
    delta = ((0, 0),)
    omega = delta, delta
    for t, verdict in [
        (omega, True),
        ((omega,), True),
        ((((ident,), omega),), False),
        (((0, omega),), True),
        (((0, (omega,)),), True),
        ((((0, 0),), ident), False),
    ]:
        if bool(decide(t)) != verdict:
            raise ValueError(("regression", t))
    # Erasing underneath a rigid would be sound only for an unused operand.
    k = (ident,)
    if decide(((0, (k, omega)),)) or decide((((k,), omega), omega)):
        raise ValueError("unsound propagation through erasure")


def main():
    controls()
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow("input row full rule calls depth period_or_promises".split())
    for name in ("reconcile46/full46", "runtime49/remaining"):
        with (Path(__file__).parent / "results" / (name + ".csv")).open() as fp:
            for rec in csv.DictReader(fp):
                bits = rec["input"]
                witness = decide(blc.parse(bits))
                if witness:
                    out.writerow((bits, rec["row"], "diverge", *witness))
                    sys.stdout.flush()


if __name__ == "__main__":
    main()
