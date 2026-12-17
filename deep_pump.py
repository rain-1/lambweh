"""Look for long prefix repetitions using shared syntax. See notes 9 and 50."""

from blc import parse
from dag import Trees


def replay(bits, erase=False, limit=30000):
    trees = Trees()
    nodes = trees.nodes
    seen = {}
    active = []
    memo = {}
    stack = []
    clean = {}

    def simplify(i):
        # Only for closed terms. Stop at lambdas.
        if not erase or i in clean:
            return clean.get(i, i)
        u = nodes[i]
        v = i
        if len(u) == 2:
            f, a = map(simplify, u)
            if len(nodes[f]) == 1:
                # Only erase if the abstraction actually discards its input.
                if trees.substitute(nodes[f][0], a) == nodes[f][0]:
                    v = simplify(trees.substitute(nodes[f][0], a))
                else:
                    v = trees.intern((f, a))
            else:
                v = trees.intern((f, a))
        clean[i] = v
        return v

    t = trees.build(parse(bits))
    try:
        for step in range(limit + 1):
            t = simplify(t)
            while len(nodes[t]) == 2:
                t, x = nodes[t]
                stack.append(x)
            if not stack:
                return
            key = t, stack[-1]
            while active and active[-1][0] > len(stack):
                _, past = active.pop()
                del seen[past]
            if key in seen:
                i, height = seen[key]
                return {
                    "rule": "deep_pump",
                    "steps": step,
                    "start": i,
                    "growth": len(stack) - height,
                    "erase": erase,
                    "nodes": len(nodes),
                }
            seen[key] = (step, len(stack))
            active.append((len(stack), key))
            if key not in memo:
                memo[key] = trees.substitute(nodes[t][0], stack[-1])
            stack.pop()
            t = memo[key]
    except (OverflowError, RecursionError):
        return


def prove(bits):
    return replay(bits, False, 5000) or replay(bits, True, 1000) or extended(bits)


def extended(bits):
    return replay(bits, False, 150000)


def isolated(bits, proof):
    """Check a pure pump again without keeping the stack below its entry pair."""
    if proof["erase"] or not (0 <= proof["start"] < proof["steps"]):
        raise ValueError("expected a nonempty pure period")
    trees = Trees()
    nodes = trees.nodes
    t = trees.build(parse(bits))
    stack = []
    for step in range(proof["steps"] + 1):
        while len(nodes[t]) == 2:
            t, x = nodes[t]
            stack.append(x)
        if not stack:
            raise ValueError("period needs more arguments")
        if step == proof["start"]:
            pair = t, stack[-1]
            height = len(stack)
            stack = stack[-1:]
        if step == proof["steps"]:
            if pair != (t, stack[-1]) or len(stack) != proof["growth"] + 1:
                raise ValueError("period did not reproduce its entry")
            return height, len(stack) - 1
        t = trees.substitute(nodes[t][0], stack.pop())
