"""Learn bounded families of last-child returns. There is no infinite extrapolation."""

from functools import cache

from graph_families import Blocked, advance, front
from growth_graph import Graph, support


def block(m, seed, count):
    calls = []
    for _ in range(count):
        s = front(m, (seed,))
        n = beta = 0
        while s[0]:
            s, b = advance(m, s, -1)
            beta += b
            n += 1
            if n > 10000:
                raise Blocked
        calls.append((n, beta, s[1:]))
        seed = s[-1]
    return calls


def learn(m, root, width):
    """Refine only the hole occurrence that actually blocks the evaluator."""
    originals = {}
    opened = {}

    def new(i):
        h = -len(originals) - 1
        originals[h] = i
        return h

    def reveal(i):
        if i not in opened:
            tag, cs = m.nodes[originals[i]]
            opened[i] = m.node(tag, tuple(map(new, cs)))
        return opened[i]

    start = new(root)
    current = start
    for _ in range(width):
        s = front(m, (current,))
        for _ in range(10000):
            if s[0] < 0:
                s = front(m, (reveal(s[0]), *s[1:]))
            elif s[0] == 0:
                if len(s) < 2:
                    raise Blocked
                current = s[-1]
                break
            else:
                s, _ = advance(m, s, -1)
        else:
            raise Blocked

    @cache
    def refine(i):
        if i < 0:
            return refine(opened[i]) if i in opened else i
        tag, cs = m.nodes[i]
        return m.node(tag, tuple(map(refine, cs)))

    seed = refine(start)
    # This second run must work on arbitrary fillings of the remaining holes.
    return seed, block(m, seed, width), len(originals) - len(opened)


def instantiate(m, pattern, sample, trace):
    env = {}

    @cache
    def match(i, j):
        if i < 0:
            return env.setdefault(i, j) == j
        if j < 0:
            return False
        a, cs = m.nodes[i]
        b, ds = m.nodes[j]
        return a == b and all(match(c, d) for c, d in zip(cs, ds, strict=True))

    if not match(pattern, sample):
        return None

    @cache
    def fill(i):
        if i < 0:
            return env[i]
        tag, cs = m.nodes[i]
        return m.node(tag, tuple(map(fill, cs)))

    return [(n, k, tuple(map(fill, args))) for n, k, args in trace]


def equal_prefix(m, seed, trace):
    """Unify the rigid siblings across a return. Recheck on the resulting pattern."""
    links = {}

    def deref(i):
        while i in links:
            i = links[i]
        return i

    def occurs(h, i):
        todo = [i]
        seen = set()
        while todo:
            j = deref(todo.pop())
            if j == h:
                return True
            if j >= 0 and j not in seen:
                seen.add(j)
                todo.extend(m.nodes[j][1])
        return False

    wanted = trace[0][2][:-1]
    todo = [p for _, _, args in trace for p in zip(wanted, args[:-1], strict=True)]
    checked = set()
    while todo:
        a, b = map(deref, todo.pop())
        if a == b or (a, b) in checked:
            continue
        checked.add((a, b))
        if a < 0 or b < 0:
            if b < 0:
                a, b = b, a
            if occurs(a, b):
                raise ValueError("cyclic prefix")
            links[a] = b
        else:
            t, cs = m.nodes[a]
            u, ds = m.nodes[b]
            if t != u:
                raise ValueError("different constructors")
            todo.extend(zip(cs, ds, strict=True))

    holes = set()

    @cache
    def fill(i):
        j = deref(i)
        if j < 0:
            holes.add(j)
            return j
        tag, cs = m.nodes[j]
        return m.node(tag, tuple(map(fill, cs)))

    pattern = fill(seed)
    proof = block(m, pattern, len(trace))
    if len({s[:-1] for n, k, s in proof}) != 1:
        raise ValueError("prefix mismatch")
    return pattern, proof, len(holes)


def incidence(m, proof):
    @cache
    def support(i):
        if i < 0:
            return frozenset([i])
        return frozenset().union(*(support(j) for j in m.nodes[i][1]))

    *prefix, tail = proof[-1][2]
    p = frozenset().union(*map(support, prefix))
    t = support(tail)
    return [len(p - t), len(p & t), len(t - p)]


def canonical(m, roots):
    """Use first-occurrence numbering, preserving repeated holes."""
    names = {}

    @cache
    def rename(i):
        if i < 0:
            return names.setdefault(i, -len(names) - 1)
        tag, cs = m.nodes[i]
        return m.node(tag, tuple(map(rename, cs)))

    return tuple(map(rename, roots))


def nesting(m, strong, proof, shorter):
    width = len(proof)
    # Match against the *symbolic* larger rule, including its unfilled holes.
    # Compare all suspensions, not just the head arities or cost sequence.
    nested = {}
    for w, old, fragment in shorter:
        starts = []
        for pos in range(width):
            x = strong if not pos else proof[pos - 1][2][-1]
            replay = instantiate(m, old, x, fragment)
            if replay is not None:
                if replay != proof[pos : pos + w]:
                    raise ValueError("wrong symbolic return")
                starts.append(pos)
        nested[w] = starts
    return nested


def audit(m, stack):
    raw = block(m, stack[0], 81)
    prefix = tuple(reversed(stack))[:-1]
    stop = next(i for i, (_, _, args) in enumerate(raw) if args[:-1] != prefix)
    roots = [stack[0]] + [s[-1] for n, b, s in raw]
    signals = [(n, b) for n, b, s in raw[:stop]]
    results = []
    prefixes = set()
    shorter = []
    for k in range(2, stop + 2):
        width = k - 1
        if (stop + 1) % k:
            continue
        indices = range(0, stop, k)
        if any(signals[i : i + width] != signals[:width] for i in indices):
            continue
        seed, trace, holes = learn(m, roots[0], width)
        strong, proof, parameters = equal_prefix(m, seed, trace)
        prefixes.add(canonical(m, proof[0][2][:-1]))
        nested = nesting(m, strong, proof, shorter)
        shorter.append((width, strong, proof))
        hits = []
        for i in range(stop + 1):
            replay = instantiate(m, seed, roots[i], trace)
            if replay is not None:
                if replay != raw[i : i + width]:
                    raise ValueError("wrong return")
                if instantiate(m, strong, roots[i], proof) != replay:
                    raise ValueError("lost match")
                hits.append(i)
        results.append(
            {
                "width": width,
                "pattern": pack(m, strong),
                "nested": nested,
                "expected": list(indices),
                "matches": hits,
                "holes": holes,
                "prefix_shared_tail": incidence(m, proof),
                "free_after_unification": parameters,
                "distinct_prefixes": len({s[:-1] for n, b, s in trace}),
                "beta": sum(k for n, k, s in trace),
                "binders": sum(n - k for n, k, s in trace),
            }
        )
    return {
        "canonical_prefix_count": len(prefixes),
        "stop": stop,
        "exit_arity": len(raw[stop][2]),
        "rules": results,
    }


def pack(m, pattern):
    """Emit the symbolic input as a compact postorder DAG. ID zero is rigid."""
    rows = []

    @cache
    def write(i):
        if i <= 0:
            return i
        tag, cs = m.nodes[i]
        children = list(map(write, cs))
        rows.append([tag, children])
        return len(rows)

    write(canonical(m, (pattern,))[0])
    return rows


def unpack(m, rows):
    def code(t):
        if type(t) is int and t >= 0:
            return t
        if isinstance(t, (list, tuple)) and len(t) in (1, 2):
            return tuple(map(code, t))
        raise ValueError("invalid code")

    ids = [0]
    for tag, cs in rows:
        if tag is not None:
            tag = code(tag)
            if type(tag) is not tuple or len(tag) != 1:
                raise ValueError("expected lambda")
        if len(cs) != (2 if tag is None else len(support(tag))):
            raise ValueError("bad number of edges")
        if any(type(j) != int or j >= len(ids) for j in cs):
            raise ValueError("invalid edge")
        ids.append(m.node(tag, tuple(ids[j] if j >= 0 else j for j in cs)))
    return ids[-1]


def verify_rules(rules):
    """Replay the finite symbolic theorems alone, without any discovery or input term."""
    m = Graph()
    shorter = []
    prefixes = set()
    for row in rules:
        w = row["width"]
        seed = unpack(m, row["pattern"])
        proof = block(m, seed, w)
        if any(len(s) != 15 or s[:-1] != proof[0][2][:-1] for n, b, s in proof):
            raise ValueError("wrong siblings")
        prefixes.add(canonical(m, proof[0][2][:-1]))
        inside = nesting(m, seed, proof, shorter)
        if inside != {k: list(range(0, w, k + 1)) for k, _, _ in shorter}:
            raise ValueError("wrong nesting")
        lengths = incidence(m, proof)
        holes = {c for _, cs in row["pattern"] for c in cs if c < 0}
        if (
            len(holes) != sum(lengths)
            or lengths != row["prefix_shared_tail"]
            or sum(lengths) != row["free_after_unification"]
            or row["beta"] != sum(b for n, b, s in proof)
            or row["binders"] != sum(n - b for n, b, s in proof)
        ):
            raise ValueError("wrong summary")
        shorter.append((w, seed, proof))
    if len(prefixes) != 1 or [w for w, _, _ in shorter] != [2, 8, 26, 80]:
        raise ValueError("wrong family")
    return True


if __name__ == "__main__":
    import json
    import sys

    with open(sys.argv[1]) as f:
        rules = json.load(f)[-1]["returns"]["rules"]
    verify_rules(rules)
    print("Verified four nested symbolic rules with one common sibling pattern.")
