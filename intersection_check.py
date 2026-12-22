"""Replay a strict intersection derivation on a closed BLC source, without reduction."""

from functools import cache

from blc import parse


def require(ok):
    if not ok:
        raise ValueError("invalid intersection derivation")


def check(bits, proof):
    """Return 'strong' or 'full'. Even the weaker verdict certifies a beta NF."""
    arrows, nodes, root = proof
    # ID 0 is an atom. Each successive entry is an intersection domain
    # (possibly empty, i.e. top) and a single strict result type.
    clean = [True]
    for i, (domain, result) in enumerate(arrows, 1):
        require(all(type(x) is int and 0 <= x < i for x in (*domain, result)))
        require(list(domain) == sorted(set(domain)))
        clean.append(bool(domain) and clean[result] and all(clean[x] for x in domain))
    for j, (kind, ty, *kids) in enumerate(nodes):
        require(type(kind) is int and type(ty) is int and 0 <= ty <= len(arrows))
        require(all(type(k) is int and 0 <= k < j for k in kids))
    require(type(root) is int and 0 <= root < len(nodes))
    require(clean[nodes[root][1]])
    strong = True

    @cache
    def visit(t, j):
        nonlocal strong
        kind, ty, *kids = nodes[j]
        strong &= clean[ty]
        if type(t) is int:
            require(kind == 0 and not kids)
            return frozenset([(t, ty)])
        if len(t) == 1:
            require(kind == 1 and len(kids) == 1 and ty != 0)
            domain, result = arrows[ty - 1]
            require(nodes[kids[0]][1] == result)
            context = visit(t[0], kids[0])
            require(all(i or x in domain for i, x in context))
            return frozenset((i - 1, x) for i, x in context if i)
        require(kind == 2 and kids)
        fn, *args = kids
        arrow = nodes[fn][1]
        require(arrow != 0)
        domain, result = arrows[arrow - 1]
        require(ty == result and list(domain) == [nodes[k][1] for k in args])
        context = set(visit(t[0], fn))
        for k in args:
            context.update(visit(t[1], k))
        return frozenset(context)

    require(not visit(parse(bits), root))
    return "strong" if strong else "full"
