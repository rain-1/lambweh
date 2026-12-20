"""Beta checkpoints on the head path. Live closures vs unfolded syntax."""

from functools import lru_cache

from growth_graph import APP, RIGID, Graph, support

HOLDOUT = "01000110100001100110000111000000111100111010"
SWAP = "01000110100001100110000111000000111100110110"


@lru_cache(maxsize=4096)
def skeleton(tag):
    # Number of local constructors, local depth, multiplicity and maximum
    # distance from the root to each capture in a lambda's code.
    if tag is APP:
        return 1, 1, [(1, 1), (1, 1)]
    if tag == RIGID:
        return 1, 1, []
    table = {i: [0, 0] for i in support(tag)}

    def walk(t, under, depth):
        if type(t) == int:
            if t < under:
                return 1, depth + 1
            pair = table[t - under]
            pair[0] += 1
            pair[1] = max(pair[1], depth)
            return 0, 0
        kids = [walk(a, under + (len(t) == 1), depth + 1) for a in t]
        return 1 + sum(n for n, d in kids), max(depth + 1, *(d for n, d in kids))

    size, d = walk(tag, 0, 0)
    return size, d, list(table.values())


def live(m, roots):
    keep = {0}
    todo = list(roots)
    while todo:
        i = todo.pop()
        if i not in keep:
            keep.add(i)
            todo.extend(m.nodes[i][1])
    return sorted(keep)


def compact(m, head, stack):
    kept = live(m, [head, *stack])
    ids = {v: i for i, v in enumerate(kept)}
    nodes = []
    for i in kept:
        tag, cs = m.nodes[i]
        nodes.append((tag, tuple(ids[c] for c in cs)))
    m.nodes = nodes
    m.ids = {v: i for i, v in enumerate(nodes)}
    return ids[head], [ids[x] for x in stack]


def measure(m, head, stack, binders):
    values = {}
    keep = live(m, [head, *stack])
    uses = [0] * len(m.nodes)
    for i in [head, *stack]:
        uses[i] += 1
    for i in keep:
        for j in m.nodes[i][1]:
            uses[j] += 1
    for i in keep:
        tag, cs = m.nodes[i]
        size, depth, coeff = skeleton(tag)
        for j, (mult, distance) in zip(cs, coeff, strict=True):
            s, d = values[j]
            uses[j] -= 1
            if not uses[j]:
                del values[j]
            size += mult * s
            depth = max(depth, distance + d)
        values[i] = size, depth
    size, depth = values[head]
    for i in reversed(stack):
        s, d = values[i]
        size += 1 + s
        depth = 1 + max(depth, d)
    return {
        "live": len(keep),
        "stack": len(stack),
        "binders": binders,
        "syntax": size + binders,
        "depth": depth + binders,
    }


def overlaps(m, stack):
    """Propagate child membership through every edge, in reverse allocation order."""
    masks = [0] * len(m.nodes)
    for j, k in enumerate(reversed(stack)):
        masks[k] |= 1 << j
    groups = {}
    for i in reversed(range(len(m.nodes))):
        mask = masks[i]
        if not mask:
            continue
        groups[mask] = groups.get(mask, 0) + 1
        for c in m.nodes[i][1]:
            masks[c] |= mask

    def total(bits):
        return sum(n for k, n in groups.items() if k & bits == bits)

    return {
        "union": total(0),
        "all": total((1 << len(stack)) - 1),
        "reachable": [total(1 << j) for j in range(len(stack))],
        "exclusive": [groups.get(1 << j, 0) for j in range(len(stack))],
        "multiplicity": [
            sum(n for k, n in groups.items() if k.bit_count() == i)
            for i in range(1, len(stack) + 1)
        ],
    }


def grammar(m, head, stack):
    """Lossless grammar for reachable records in allocation order.
    Child distances stay relative except for the first sixteen anchor IDs.
    """
    kept = live(m, [head, *stack])
    rank = [0] * len(m.nodes)
    for i, k in enumerate(kept):
        rank[k] = i

    def record(i):
        tag, cs = m.nodes[kept[i]]
        return tag, tuple(-rank[c] if rank[c] < 16 else i - rank[c] for c in cs)

    tokens = {}
    rules = []
    level = []
    for i in range(len(kept)):
        r = record(i)
        if r not in tokens:
            tokens[r] = len(rules)
            rules.append((False, r))
        level.append(tokens[r])
    terminals = len(tokens)
    del tokens
    layers = []
    while len(level) > 1:
        pairs = {}
        nxt = []
        for i in range(0, len(level) - 1, 2):
            pair = level[i], level[i + 1]
            if pair not in pairs:
                pairs[pair] = len(rules)
                rules.append((True, pair))
            nxt.append(pairs[pair])
        if len(level) % 2:
            nxt.append(level[-1])
        layers.append(len(pairs))
        level = nxt
    # Compare every leaf and every reconstructed pointer, without relying on hashes.
    i = 0
    while level:
        pair, r = rules[level.pop()]
        if pair:
            level.extend(reversed(r))
        else:
            tag, refs = r
            cs = tuple(kept[-v if v <= 0 else i - v] for v in refs)
            if (tag, cs) != m.nodes[kept[i]]:
                raise ValueError("grammar mismatch")
            i += 1
    if i != len(kept):
        raise ValueError("length mismatch")
    return {"records": i, "terminals": terminals, "rules": len(rules), "pairs": layers}


def profile(
    bits=HOLDOUT,
    checkpoints=(16, 100, 1000, 10000, 100000, 1000000, 1100000),
    gc=2000000,
    compress=False,
    analyze=None,
):
    m = Graph(2000000)
    head = m.root(bits)
    stack = []
    steps = binders = removed = 0
    points = set(checkpoints)
    out = []
    while True:
        tag, cs = m.nodes[head]
        if tag is APP:
            head, arg = cs
            stack.append(arg)
            continue
        if steps in points or tag == RIGID:
            points.discard(steps)
            out.append(
                dict(
                    beta=steps,
                    allocated=removed + len(m.nodes),
                    reused=m.stats["intern_hits"],
                    neutral=tag == RIGID,
                    **measure(m, head, stack, binders),
                )
            )
            if not points or tag == RIGID:
                if analyze and tag == RIGID:
                    out[-1]["returns"] = analyze(m, stack)
                if compress:
                    m.ids.clear()
                    if tag == RIGID:
                        out[-1]["children"] = overlaps(m, stack)
                    out[-1]["grammar"] = grammar(m, head, stack)
                return out
        if len(m.nodes) > gc:
            old = len(m.nodes)
            head, stack = compact(m, head, stack)
            removed += old - len(m.nodes)
            gc = max(gc, 2 * len(m.nodes))
        if stack:
            arg = stack.pop()
            steps += 1
        else:
            binders += 1
            arg = RIGID
        head = m.enter(head, arg)


if __name__ == "__main__":
    import json

    from graph_returns import audit

    data = profile(compress=True, analyze=audit)
    for row in data:
        size = row.pop("syntax")
        row["syntax_log2_floor"] = size.bit_length() - 1
        if size.bit_length() < 160:
            row["syntax"] = size
    print("[\n" + ",\n".join(json.dumps(row) for row in data) + "\n]")
