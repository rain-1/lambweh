"""Introduce one let binding to expose a different suspension to flow analysis."""

import algebra
import blc
from refine import beta, lift


def replace(t, path, value):
    if not path:
        return value
    i, *rest = path
    u = list(t)
    u[i] = replace(u[i], rest, value)
    return tuple(u)


def nodes(t, path=(), depth=0):
    if type(t) == int:
        return
    yield path, depth, t
    for i, child in enumerate(t):
        yield from nodes(child, path + (i,), depth + (len(t) == 1))


def candidates(t):
    """Factor an open nonvariable across at least one binder it does not use."""
    for at, _, context in nodes(t):
        if len(context) != 1:
            continue
        for hole, depth, piece in nodes(context):
            if not depth:
                continue
            free = algebra.free(piece)
            if not free or min(free) < depth:
                continue
            arg = lift(piece, -depth)
            body = replace(lift(context, 1), hole, depth)
            result = replace(t, at, ((body,), arg))
            yield at, result


def variants(bits, mode):
    t = blc.parse(bits)
    for at, result in candidates(t):
        expanded = blc.encode(result)
        if len(expanded) + 2 * (mode == "full") <= 60:
            check(bits, expanded, at)
            yield "".join(map(str, at)) or "-", expanded


def contract(expanded, path):
    """Contract exactly the specified redex, independently of candidate generation."""
    t = redex = blc.parse(expanded)
    if path == "-":
        path = ()
    path = tuple(map(int, path))
    for i in path:
        if i not in (0, 1) or type(redex) == int or i >= len(redex):
            raise ValueError("invalid path")
        redex = redex[i]
    if (
        type(redex) == int
        or len(redex) != 2
        or type(redex[0]) == int
        or len(redex[0]) != 1
    ):
        raise ValueError("expected redex")
    contracted = beta(redex[0][0], redex[1])
    return blc.encode(replace(t, path, contracted))


def check(bits, expanded, path):
    if contract(expanded, path) != bits:
        raise ValueError("not a beta expansion")


def series(bits, mode):
    """Breadth first. Each step adds three syntax nodes, bounded by the bit limit."""
    seen = {bits}
    todo = [("=", bits)]
    for path, b in todo:
        yield path, b
        for at, expanded in variants(b, mode):
            if expanded not in seen:
                seen.add(expanded)
                todo.append((at if path == "=" else at + "/" + path, expanded))


def check_series(bits, expanded, path):
    if path != "=":
        for at in path.split("/"):
            expanded = contract(expanded, at)
    if bits != expanded:
        raise ValueError("wrong endpoint")
