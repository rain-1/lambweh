"""Check a compact rank proof. No search, unification, or beta reduction."""

from functools import cache
from itertools import count

from algebra import free
from blc import parse
from intersection_check import require


def below(k):
    return max(0, k - 1) if k != 2 else 0


def valid(x, n):
    return type(x) is int and 0 <= x < n


def check(bits, k, tape, *, weak=False):
    """Check all local witnesses against the call graph induced by the source."""
    require(type(k) is int and (k == 0 or k >= 2))
    names = count(-1, -1)
    records = iter(tape)
    weight = 0

    # A closure is interned with only its live lexical bindings.
    class Closure:
        def __init__(self, t, env):
            self.t = t
            self.env = env

    intern = cache(Closure)

    def capture(t, env):
        fv = free(t)
        return intern(
            t,
            tuple(env[i] if i in fv else None for i in range(1 + max(fv, default=-1))),
        )

    def combine(children, rule, port=None):
        graph, n, bindings, out, renamings = next(records)
        require(valid(n, len(graph) + 1) and valid(out, n))
        for i, pair in enumerate(graph):
            if pair is not None:
                require(len(pair) == 2 and all(valid(j, i) for j in pair))
        ports = dict(bindings)
        require(len(ports) == len(bindings))
        require(all(type(i) is int and i < 0 and valid(x, n) for i, x in bindings))

        # Each child arrow must map to the corresponding parent arrow.
        # A child parameter may map to any one type consistently.
        expect = {}
        results = []
        require(len(children) == len(renamings))
        for (types, interface, root, _), ids in zip(children, renamings):
            require(len(ids) == len(types) and all(valid(j, len(graph)) for j in ids))
            for i, typ in enumerate(types):
                if typ is not None:
                    pair = graph[ids[i]]
                    require(
                        pair is not None and tuple(pair) == (ids[typ[0]], ids[typ[1]])
                    )
            for key, x in interface.items():
                require(expect.setdefault(key, ids[x]) == ids[x])
            results.append(ids[root])

        if rule in ("cut", "mono"):
            if rule == "cut":
                op, *results = results
            else:
                op = ports[port]
                require(expect.setdefault(port, op) == op)
            for operand in results:
                pair = graph[op]
                require(pair is not None and pair[0] == operand)
                op = pair[1]
            require(op == out)
        elif rule == "lambda":
            pair = graph[out]
            require(pair is not None and pair[1] == results[0])
            require(expect.pop(port, pair[0]) == pair[0])
        elif rule == "unused":
            require(out == results[1])
        else:
            require(rule == "neutral")
        require(ports == expect)
        return graph[:n], ports, out, 1 + sum(c[3] for c in children)

    memo = {}

    def visit(c, d, pending):
        key = c, d, pending
        if key not in memo:
            memo[key] = rule_for(c, d, pending)
        return memo[key]

    def rule_for(c, d, pending):
        def forward(child):
            return (*child[:3], child[3] + 1)

        # A simple intermediate result separates the spine into two proofs.
        simple = (
            0
            if d == 0
            else next(
                (i + 1 for i, (_, a) in enumerate(pending) if not a), len(pending)
            )
        )
        if simple < len(pending):
            prefix = visit(c, d, pending[:simple])
            rest = [visit(x, 0, ()) for x, _ in pending[simple:]]
            return combine([prefix, *rest], "cut")

        t, env = c.t, c.env
        if type(t) is int:
            cap, shadow = env[t]
            h = min(d, max(0, cap))
            if shadow is not None:
                return forward(visit(shadow, h, pending))
            args = []
            for x, a in pending:
                args.append(visit(x, below(h), ()))
                h = min(h, a)
            return combine(args, "mono" if cap < 0 else "neutral", cap)
        if len(t) == 2:
            frame = (capture(t[1], env), d)
            return forward(visit(capture(t[0], env), k, (frame,) + pending))

        # At zero the cut rule has already removed all pending applications.
        if not d:
            require(not pending)
            i = next(names)
            child = visit(capture(t[0], ((i, None),) + env), 0, ())
            return combine([child], "lambda", i)
        arg, after = pending[0] if pending else (None, d)
        binding = below(d), arg
        if arg is not None and type(arg.t) is int:
            other, target = arg.env[arg.t]
            binding = min(binding[0], other), target
        body = capture(t[0], (binding,) + env)
        if not weak and arg is not None and 0 not in free(t[0]):
            return combine(
                [visit(arg, below(d), ()), visit(body, min(d, after), pending[1:])],
                "unused",
            )
        return forward(visit(body, min(d, after), pending[1:]))

    _, context, _, weight = visit(capture(parse(bits), ()), k, ())
    end = object()
    require(not context and next(records, end) is end)
    return len(memo), weight
