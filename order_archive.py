"""Quantify semantic type proofs by counting domain edges. See note 207."""

from collections import deque


def order(bits, witness):
    """Return max order, or None for a domain cycle. Always check the witness."""
    from semantic_check import replay, develop
    from verify_61 import parse
    replay(bits, witness)
    t = parse(bits)
    for _ in range(witness['passes']):
        t = develop(t)
    proof = witness['proof']
    rows = proof['rows']
    branches = {}

    def walk(v, env, node):
        if type(v) is int:
            return env[v-1]
        z = node[0]
        if len(v) == 1:
            branches[z] = [(x, walk(v[0], (x,) + env, child))
                           for x, child in node[1]]
        else:
            walk(v[0], env, node[1])
            walk(v[1], env, node[2])
        return z

    walk(t, (), proof['tree'])
    parents = [set() for _ in rows]
    for i, row in enumerate(rows):
        arrows = (row if proof['kind'] == 'meet' else
                  (a for k in row for a in branches[k]))
        for x, y in arrows:
            parents[x].add((i, 1))
            parents[y].add((i, 0))

    # Each step of a strictly increasing path must use a distinct edge
    # source on some simple maximizing path, unless a positive cycle exists.
    height = [0] * len(rows)
    queue = deque(range(len(rows)))
    pending = set(queue)
    while queue:
        child = queue.popleft()
        pending.remove(child)
        for parent, delta in parents[child]:
            value = height[child] + delta
            if value > height[parent]:
                if value >= min(1000, len(rows)):
                    return None
                height[parent] = value
                if parent not in pending:
                    queue.append(parent)
                    pending.add(parent)
    return max(height)


def check(bits, contexts=(0, 1, 2), budget=20000):
    from semantic_types import attempts, parse
    for w, info in attempts(parse(bits), contexts=contexts, budget=budget):
        if (d := order(bits, w)) is not None:
            return (d, w['passes'], info['context'], w['proof']['kind'])
