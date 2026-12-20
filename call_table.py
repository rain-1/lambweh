"""Evaluate an interned table of closure applications. See note 100."""

from functools import cache
from algebra import free
from nonerasing import nonerasing


def search(t, head=False, limit=90000):
    """In head mode 0 means no lambda. In full mode it means a safe neutral."""
    if free(t) - (set() if head else {0}):
        return
    nodes = [None]
    calls = {}
    guesses = set()
    live = {}
    peak = 0

    @cache
    def need(u):
        if type(u) == int:
            return u + 1
        return max(0, max(map(need, u)) - (len(u) == 1))

    @cache
    def intern(body, env):
        nodes.append((body, env))
        return len(nodes) - 1

    def proof(rule, period=0):
        return dict(
            rule=rule,
            work=work,
            closures=len(nodes) - 1,
            calls=len(calls),
            peak=peak,
            guesses=len(guesses),
            period=period,
        )

    # Visiting an application schedules its two children, then their call.
    # A full readback is represented by applying the neutral to a value.
    todo = [] if head else [("quote",)]
    todo.append(("eval", t, () if head else (0,)))
    values = []
    try:
        for work in range(1, limit + 1):
            if not todo:
                if values != [0]:
                    return
                return proof("bottom_calls" if head else "finite_calls")
            item = todo.pop()
            if item[0] == "eval":
                _, u, env = item
                if type(u) == int:
                    values.append(env[u])
                elif len(u) == 1:
                    values.append(intern(u[0], env[: need(u)]))
                else:
                    todo.extend((("apply",), ("eval", u[1], env), ("eval", u[0], env)))
                continue
            if item[0] == "return":
                key = item[1]
                if key in guesses and values[-1] != 0:
                    return
                del live[key]
                calls[key] = values[-1]
                continue
            x = values.pop()
            f = values.pop() if item[0] == "apply" else 0
            if f == 0 and (head or x == 0):
                values.append(0)
                continue
            key = f, x
            if key in live:
                if head:
                    guesses.add(key)
                    values.append(0)
                    continue
                if nonerasing(t):
                    return proof("cyclic_calls", len(live) - live[key])
                return
            if key in calls:
                values.append(calls[key])
                continue
            live[key] = len(live)
            peak = max(peak, len(live))
            calls[key] = None
            todo.append(("return", key))
            if f:
                body, env = nodes[f]
                todo.append(("eval", body, (x,) + env))
            else:
                # A lambda applied to a fresh rigid variable, followed by
                # quotation of its result. Only needed during readback.
                todo.extend((("quote",), ("apply",)))
                values.extend((x, 0))
    finally:
        need.cache_clear()
        intern.cache_clear()


def validate(t, p):
    budget = p.get("work")
    return (
        type(budget) == int
        and 1 <= budget <= 2_000_000
        and search(t, p["rule"] == "bottom_calls", budget) == p
    )
