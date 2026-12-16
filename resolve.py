"""Apply proof rules to remaining cases and store replayable certificates."""

import argparse
import json
import sys

import algebra
import balance
import church
import dag
import deep_pump
import layers
import reserve
import spine_rules
import strict
import weight
from affine import evaluate
from blc import encode, parse
from patterns import shrink


def simplified(bits):
    t = parse(bits)
    for i in range(1, 6):
        v = shrink(t)
        if v == t:
            break
        t = v
        proof = weight.prove(encode(t))
        if proof:
            return dict(proof, rule="shrink_weight", passes=i)


def halting(bits):
    p = evaluate(parse(bits))
    if p:
        d = dag.certificate(bits)
        if d and d["steps"] == p["steps"] and dag.validate(bits, d):
            return d


def ledger_cost(proof):
    if proof["rule"] == "church":
        cost = proof["cost"]
        if not cost:
            return ""
        if cost["scheme"] == "fold":
            return f"{cost['prefix_cost']}+partial(Fold({cost['delays']},Two))"
        return cost["steps"]
    return proof["steps"]


def valid(bits, proof):
    if not isinstance(proof, dict):
        return False
    if proof.get("rule") == "triangular":
        return reserve.triangular(bits) == proof
    if proof.get("rule") in ("cascade", "reserve"):
        return reserve.prove(bits) == proof
    if proof.get("rule") == "deep_pump":
        return deep_pump.replay(bits, proof["erase"], proof["steps"]) == proof
    if proof.get("rule") == "church":
        return church.prove(bits) == proof
    if proof.get("rule") in ("swap", "words", "self_layers"):
        return spine_rules.prove(bits) == proof
    if proof.get("rule") == "strict_cycle":
        return strict.prove(bits) == proof
    if proof.get("rule") == "layers":
        return layers.prove(bits) == proof
    if proof.get("rule") == "shrink_weight":
        return simplified(bits) == proof
    if proof.get("rule") == "dag":
        if not dag.validate(bits, proof):
            return False
        cost = evaluate(parse(bits))
        return cost is not None and cost["steps"] == proof["steps"]
    if proof.get("rule") == "weight":
        return weight.prove(bits) == proof
    if proof.get("rule") == "balance":
        return balance.prove(bits) == proof
    if proof.get("rule") == "algebra":
        return algebra.validate(bits, proof)
    return False


def solve(bits, max_states=4):
    proof = (
        weight.prove(bits)
        or balance.prove(bits)
        or layers.prove(bits)
        or simplified(bits)
        or strict.prove(bits)
        or spine_rules.prove(bits)
        or church.prove(bits)
        or halting(bits)
        or reserve.prove(bits)
        or reserve.triangular(bits)
    )
    if not proof and max_states >= 2:
        proof = deep_pump.prove(bits)
    if proof or max_states < 2:
        return proof
    from synthesize import synthesize

    if max_states >= 8:
        proof = synthesize(bits, 8, 1, timeout=45000, flat=True)
        if proof:
            return proof
    for steps in (1, 0, 2):
        for n in range(2, max_states + 1):
            proof = synthesize(bits, n, steps)
            if proof:
                return proof


def finish(row, max_states):
    for bits in row["unknown"][:]:
        proof = solve(bits, max_states)
        if proof:
            if not valid(bits, proof):
                raise ValueError(bits)
            row.setdefault("certificates", {})[bits] = proof
            row["unknown"].remove(bits)
    return row


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("file", nargs="?", type=argparse.FileType("r"), default=sys.stdin)
    p.add_argument("--term")
    p.add_argument("--states", type=int, default=4, choices=range(1, 17))
    a = p.parse_args()
    if a.term:
        print(json.dumps(solve(a.term, a.states)))
    else:
        for line in a.file:
            print(json.dumps(finish(json.loads(line), a.states)))
