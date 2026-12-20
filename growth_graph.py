"""An interned closure graph for full beta normalization. See note 99."""

from collections import Counter
from functools import lru_cache

from algebra import free
from blc import parse

RIGID = 0
APP = None


class Limit(Exception):
    """No verdict."""


class Cycle(Exception):
    """A strictly required judgment depends on itself."""


@lru_cache(maxsize=8192)
def support(t):
    return tuple(sorted(free(t)))


class Refuted(Exception):
    """The proof bank rejects this demanded full subgoal."""


class Graph:
    def __init__(self, limit=300000):
        self.limit = limit
        self.nodes = [(RIGID, ())]
        self.ids = {self.nodes[0]: 0}
        self.known = {}
        self.failed = {}
        self.head_failed = {}
        self.stats = Counter()

    def node(self, tag, children):
        key = tag, children
        val = self.ids.get(key)
        if val is None:
            val = len(self.nodes)
            if val >= self.limit:
                raise Limit
            self.ids[key] = val
            self.nodes.append(key)
        else:
            self.stats["intern_hits"] += 1
        return val

    def close(self, t, env):
        if type(t) == int:
            return env[t]
        if len(t) == 2:
            return self.node(APP, (self.close(t[0], env), self.close(t[1], env)))
        return self.node(t, tuple(env[i] for i in support(t)))

    def root(self, bits):
        return self.close(parse(bits), {})

    def enter(self, i, arg):
        code, captures = self.nodes[i]
        env = {k + 1: v for k, v in zip(support(code), captures)}
        env[0] = arg
        return self.close(code[0], env)

    def request(self, full, i):
        """One inference. A weak result is reusable as code, a full result is a summary."""
        if not full:
            tag, kids = self.nodes[i]
            if tag is not APP:
                return i, 0
            f, arg = kids
            value, cost = yield False, f
            if not self.nodes[value][0]:
                return self.node(APP, (value, arg)), cost
            self.stats["beta"] += 1
            v, n = yield False, self.enter(value, arg)
            return v, cost + 1 + n
        v, cost = yield False, i
        tag, kids = self.nodes[v]
        if tag == RIGID:
            return 1, 1, cost
        if tag is not APP:
            size, depth, n = yield True, self.enter(v, RIGID)
            return size + 1, depth + 1, cost + n
        # The operator of this application is already neutral.
        a, d, n = yield True, kids[0]
        b, e, p = yield True, kids[1]
        return a + b + 1, max(d, e) + 1, cost + n + p

    def run(self, i, full=True):
        """Explicit continuation stack. Charge the original cost on every use."""
        active = set()
        todo = []
        key = full, i
        while True:
            if key[1] in self.head_failed:
                raise Refuted(self.head_failed[key[1]])
            if key[0] and key[1] in self.failed:
                raise Refuted(self.failed[key[1]])
            if key in self.known:
                self.stats["hits"] += 1
                result = self.known[key]
            else:
                if key in active:
                    raise Cycle
                if len(active) + len(self.known) >= self.limit:
                    raise Limit
                active.add(key)
                todo.append((key, self.request(*key)))
                result = None
            while todo:
                key, g = todo[-1]
                try:
                    key = g.send(result)
                    break
                except StopIteration as end:
                    result = end.value
                    if any(n.bit_length() > 14000 for n in result):
                        raise Limit
                    self.known[key] = result
                    active.remove(key)
                    todo.pop()
            else:
                return result

    def expose(self, i):
        """Leading lambdas, beta cost, arguments in source order. Names erased."""
        active = set()
        binders = cost = 0
        while True:
            v, n = self.run(i, False)
            cost += n
            if not self.nodes[v][0]:
                break
            if v in active:
                raise Cycle
            active.add(v)
            binders += 1
            i = self.enter(v, RIGID)
        args = []
        while v != RIGID:
            v, x = self.nodes[v][1]
            args.append(x)
        return binders, cost, tuple(reversed(args))

    def snapshot(self):
        """Local snapshot, stable integer IDs, topologically ordered inferences."""
        if any(c < 0 for _, cs in self.nodes for c in cs):
            raise ValueError("symbolic node in snapshot")
        return [
            "growth-graph-1",
            self.nodes,
            [(k, i, v) for (k, i), v in self.known.items()],
        ]

    @classmethod
    def restore(cls, data, limit=300000):
        """Recheck every judgment from earlier rows. Never trust a cached verdict."""

        def syntax(t):
            if type(t) == int and t >= 0:
                return t
            if isinstance(t, (list, tuple)) and len(t) in (1, 2):
                return tuple(map(syntax, t))
            raise ValueError("invalid code")

        version, nodes, rows = data
        if (
            version != "growth-graph-1"
            or not nodes
            or nodes[0] not in ([0, []], (0, ()))
        ):
            raise ValueError("bad header")
        m = cls(limit)
        for i, (tag, kids) in enumerate(nodes[1:], 1):
            if any(type(x) != int or not 0 <= x < i for x in kids):
                raise ValueError("bad link")
            if tag is APP:
                if len(kids) != 2:
                    raise ValueError("bad application")
            else:
                tag = syntax(tag)
                if (
                    type(tag) != tuple
                    or len(tag) != 1
                    or len(kids) != len(support(tag))
                ):
                    raise ValueError("bad closure")
            if m.node(tag, tuple(kids)) != i:
                raise ValueError("duplicate")
        for full, i, claim in rows:
            if (
                type(full) != bool
                or type(i) != int
                or not 0 <= i < len(nodes)
                or (full, i) in m.known
            ):
                raise ValueError("bad row")
            g = m.request(full, i)
            v = None
            try:
                while True:
                    k = g.send(v)
                    if k not in m.known:
                        raise ValueError("forward dependency")
                    v = m.known[k]
            except StopIteration as result:
                if tuple(claim) != result.value or len(m.nodes) != len(nodes):
                    raise ValueError("invalid reduction")
                m.known[full, i] = result.value
        m.stats.clear()
        return m
