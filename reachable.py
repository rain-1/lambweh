"""Discover a grammar of reachable arguments witnessing full β divergence.

For λI, a term containing an infinite reduction has no full normal form
(note 34).  No claim about weak head.  The certificate consists of pairs
of positions in deterministic symbolic walks, including subterm descents.
Before entering λI, descend only through demanded contexts of the source.
"""


class Miss(Exception):
    """Out of resources or outside the proof fragment."""


class Syntax:
    """Hash-consed, locally nameless terms. Negative leaves are fresh names."""

    def __init__(self, budget):
        self.budget = budget
        self.ids = {}
        self.nodes = []
        self.mask = []  # bits of external de Bruijn indices
        self.open = []  # contains any fresh name
        self.nonerasing = []
        self.subs = {}
        self.counter = 0

    def intern(self, t):
        if t in self.ids:
            return self.ids[t]
        if len(self.nodes) >= self.budget:
            raise Miss
        if type(t) is int:
            mask, names = (0, True) if t < 0 else (1 << t, False)
            used = True
        elif len(t) == 1:
            x = t[0]
            used = bool(self.mask[x] & 1) and self.nonerasing[x]
            mask, names = self.mask[x] >> 1, self.open[x]
        else:
            x, y = t
            used = self.nonerasing[x] and self.nonerasing[y]
            mask, names = self.mask[x] | self.mask[y], self.open[x] or self.open[y]
        v = self.ids[t] = len(self.nodes)
        self.nodes.append(t)
        self.mask.append(mask)
        self.open.append(names)
        self.nonerasing.append(used)
        return v

    def pack(self, t, depth=0):
        if type(t) is int and 0 <= t < depth:
            return self.intern(t)
        if type(t) is not tuple or len(t) not in (1, 2):
            raise Miss
        return self.intern(tuple(self.pack(u, depth + (len(t) == 1)) for u in t))

    def name(self):
        self.counter -= 1
        return self.intern(self.counter)

    def apply(self, h, *args):
        for a in args:
            h = self.intern((h, a))
        return h

    def plug(self, v, arg, d=0):
        # A head step has no external positive indices. All outer binders
        # have been opened as names, so arg needs no lifting.
        if self.mask[arg] or self.mask[v] >> (d + 1):
            raise Miss
        if not (self.mask[v] >> d):
            return v
        key = v, arg, d
        if key not in self.subs:
            if len(self.subs) >= self.budget:
                raise Miss
            t = self.nodes[v]
            if type(t) is int:
                w = arg
            else:
                w = self.intern(tuple(self.plug(x, arg, d + (len(t) == 1)) for x in t))
            self.subs[key] = w
        return self.subs[key]

    def walk(self, t, limit):
        """One move contracts the head, opens a lambda, or takes a subterm."""
        stack = []
        for n in range(limit + 1):
            node = self.nodes[t]
            while type(node) is tuple and len(node) == 2:
                t, a = node
                stack.append(a)
                node = self.nodes[t]
            yield n, t, tuple(reversed(stack))
            if n == limit:
                return
            if type(node) is tuple:
                t = self.plug(node[0], stack.pop() if stack else self.name())
            elif stack:
                # Last operand of a rigid head. Still a literal subterm
                # after instantiating the head by any reachable argument.
                t, stack = stack[0], []
            else:
                return


def transitions(g, state, params, limit, probe, capture, replay=None, terminal_only=False):
    """Find a prefix h K xs and check K a b ↝ h (b ⋆ a) xs.

    In the explicit grammar a closed h takes the old parameters after K.
    In the capture grammar h closes over parameters, plus possible fresh
    names of opened binders. The terminal h and its tail are parameters.
    """
    a, b = g.name(), g.name()
    append = g.intern((g.apply(b, g.intern(0), a),))  # λw. b w a
    if replay is not None:
        limit, probe = replay
    call = g.apply(state, *(params[:1] if capture else params))
    for i, h, args in g.walk(call, limit):
        if (replay is not None and i != limit) or not args:
            continue
        # Until the first witness the only free names come from opening
        # unapplied binders. The source needs this entire exposed spine
        # to normalize. Dropping TRAILING operands now requires all of
        # this spine, including those operands, to be nonerasing.
        if not g.nonerasing[h] or not all(g.nonerasing[x] for x in args):
            continue
        k = args[0]
        # A lambda witness makes the first probe move a genuine contraction.
        if type(g.nodes[k]) is not tuple or len(g.nodes[k]) != 1:
            continue
        if h in params and len(args) >= 2 and args[1] in params:
            tail, target = args[1:2], None
        elif terminal_only or type(g.nodes[h]) is int:
            continue
        elif capture and g.open[h] == bool(params):
            tail, target = (), h
        elif not capture and not g.open[h] and args[1 : 1 + len(params)] == params:
            tail, target = params, h
        else:
            continue
        expect = (append,) + tail
        for j, op, ys in g.walk(g.apply(k, a, b), probe):
            if replay is not None and j != probe:
                continue
            if j and op == h and ys[: len(expect)] == expect:
                yield [i, j], target
                break


def search(t, *, limit=240, probe=10, stages=4, budget=60000):
    """Learn the heads, argument positions and the terminal call."""

    def visit(state, params, left):
        seen = set()
        for step, target in transitions(
            g, state, params, limit, probe, capture, terminal_only=(left == 1)
        ):
            if target is None:
                return [step]
            if left > 1 and target not in seen:
                # The next proof obligation is universal in its arguments.
                seen.add(target)
                rest = visit(target, (g.name(),) + params, left - 1)
                if rest:
                    return [step] + rest

    for capture in (False, True):
        g = Syntax(budget)
        try:
            # Capturing an environment is more expensive than passing
            # parameters explicitly. Try the shortest useful chain first.
            depth = min(stages, 3) if capture else stages
            steps = visit(g.pack(t), (), depth)
            if steps:
                proof = {"rule": "reachable", "steps": steps}
                if capture:
                    proof["capture"] = True
                return proof
        except (Miss, RecursionError):
            pass


def validate(t, proof, *, budget=60000):
    """Replay only the claimed positions and require a terminal transition."""
    if type(proof) is not dict:
        return False
    capture = "capture" in proof
    if capture and proof["capture"] is not True:
        return False
    if set(proof) - {"capture"} != {"rule", "steps"}:
        return False
    steps = proof["steps"]
    if (
        proof["rule"] != "reachable"
        or type(steps) is not list
        or not 1 <= len(steps) <= 32
    ):
        return False
    g = Syntax(budget)
    try:
        state, params = g.pack(t), ()
        for step in steps:
            if state is None or type(step) is not list or len(step) != 2:
                return False
            if any(type(n) is not int or not 0 <= n <= 10000 for n in step):
                return False
            _, state = next(transitions(g, state, params, *step, capture, replay=step))
            params = (g.name(),) + params
        return state is None
    except (Miss, RecursionError, StopIteration):
        return False


if __name__ == "__main__":
    import argparse
    import json

    from blc import parse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", nargs="+", help="closed BLC input")
    for bits in parser.parse_args().bits:
        term = parse(bits)
        certificate = search(term)
        if certificate and not validate(term, certificate):
            raise RuntimeError("certificate did not replay")
        verdict = "diverge" if certificate else "unknown"
        print(json.dumps({"input": bits, "full": verdict, "proof": certificate}))
