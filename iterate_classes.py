"""Check full normalization by abstract evaluation of positive iterates.

Abstract values are interned. Each memo entry is proved before use.
An unfinished inductive premise, an exhausted budget or a cycle is unknown.
"""

from algebra import free
from church import literal


class Unknown(Exception):
    pass


N, RIGID = 0, 1
POLICIES = ("lazy", "constant", "early")


def attempt(t, policy, limit, *, trace=None):
    """Optionally record completed (inductive, child keys) in dependency order.

    Pass an empty dict per attempt. Memo hits are edges too. Discard the
    partial trace on failure. See archive48.depth for a quantitative use.
    """
    nodes = [("number",), ("rigid",)]
    ids = {}
    table = {}
    pending = set()
    invariant = []
    frames = []

    def prepare(term, env):
        # Lift out any independent subtree, including occurrences of captured
        # variables. Rebuild de Bruijn indices for the new environment.
        captures = []

        def walk(u, depth):
            if all(i >= depth for i in free(u)):
                value = read(u, (RIGID,) * depth + env)
                captures.append(value)
                return depth + len(captures) - 1
            if type(u) == int:
                return u
            return tuple(walk(v, depth + (len(u) == 1)) for v in u)

        return walk(term, 1), tuple(captures)

    def intern(v):
        if v not in ids:
            if len(nodes) >= 3 * limit:
                raise Unknown
            ids[v] = len(nodes)
            nodes.append(v)
        return ids[v]

    def prove(key, fn, *args):
        if trace is not None and frames:
            frames[-1].append(key)
        if key in table:
            return table[key]
        if key in pending or len(pending) + len(table) >= limit or len(pending) >= 160:
            raise Unknown
        pending.add(key)
        if trace is not None:
            frames.append([])
        result = fn(*args)
        if trace is not None:
            inductive = key[0] != "normal" and nodes[key[0]][0] == "iterate"
            trace[key] = inductive, frames.pop()
        pending.remove(key)
        table[key] = result
        return result

    def read(v, env):
        if type(v) == int:
            return env[v]
        if len(v) == 1:
            if literal(v):
                return N
            if policy != "lazy" and 0 not in free(v[0]):
                x = read(v[0], (RIGID,) + env)
                return intern(("constant", x))
            if policy == "early":
                return intern(("lambda", *prepare(v[0], env)))
            width = 1 + max(free(v), default=-1)
            return intern(("lambda", v[0], env[:width]))
        return apply(read(v[0], env), read(v[1], env))

    def normal(x):
        if x not in (N, RIGID):
            prove(("normal", x), body, x)

    def body(x):
        if nodes[x][0] == "constant":
            normal(nodes[x][1])
        else:
            normal(apply(x, RIGID))

    def apply(f, x):
        return prove((f, x), action, f, x)

    def action(f, x):
        if f == RIGID:
            normal(x)
            return RIGID
        if f == N:
            if x == N or nodes[x][0] == "iterate":
                return x
            return intern(("iterate", x))
        if nodes[f][0] == "constant":
            return nodes[f][1]
        if nodes[f][0] == "lambda":
            _, term, env = nodes[f]
            return read(term, (x,) + env)
        # f is a positive composition power of a member of g. Prove
        # g(x) ⊆ y and g(y) ⊆ y by earlier completed applications.
        _, g = nodes[f]
        y = apply(g, x)
        z = apply(g, y)
        if z != y:
            # A lambda is beta-equivalent to its first composition power.
            if nodes[y][0] not in ("lambda", "constant") or nodes[z] != ("iterate", y):
                raise Unknown
            if apply(g, z) != z:
                raise Unknown
            y = z
        invariant.append((g, x, y))
        return y

    try:
        normal(read(t, (RIGID,) * (1 + max(free(t), default=-1))))
    except (Unknown, RecursionError):
        return
    return {
        "rule": "iterate_classes",
        "policy": policy,
        "values": len(nodes),
        "judgments": len(table),
        "invariants": len(invariant),
    }


def search(t, limit=3000):
    for policy in POLICIES:
        p = attempt(t, policy, limit)
        if p:
            return p


def validate(t, proof):
    policy = proof.get("policy")
    return policy in POLICIES and attempt(t, policy, 3000) == proof
