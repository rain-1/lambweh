"""Replay the two remaining calls and the direct Y U proof. Note 85."""

import argparse

from tromp_relay import C, Limit, Machine, X


class Shield(Machine):
    """Remove a partial relay between a rigid head and a box."""

    def __init__(self, mode="wide", limit=1200000):
        self.mode = mode
        self.cuts = 0
        super().__init__(limit)

    def join(self, left, right):
        z = super().join(left, right)
        row = self.words[z]
        if self.mode == "off" or len(row) < 3 or row[-3] != X:
            return z
        tag, box = row[-2:]
        if not (isinstance(tag, int) and tag > C and isinstance(box, tuple)):
            return z
        if self.mode == "narrow" and box != (self.x, 1):
            return z
        u, _ = box
        args = self.args[tag]
        if len(args) != 2 or not u or self.words[u][0] != X:
            return z
        p, q = args
        if self.words[q][0] != X:
            return z
        # X (T p q) [u] B^k  ~  X [u] B^k. Keep BOTH saved arguments.
        self.need(p)
        self.need(q)
        self.cuts += 1
        return super().join(self.word(row[:-2]), self.word((box,)))


def check(m, start, budget=350000):
    """Bottom-up proof with no hypotheses. Every edge goes down in height."""
    height = {}
    active = set()
    stack = [(start, False)]
    while stack:
        node, closing = stack.pop()
        if node in height:
            continue
        if closing:
            active.remove(node)
            height[node] = 1 + max((height[k] for k in m.edges[node]), default=0)
            continue
        if node in active or len(active) + len(height) >= budget:
            raise Limit
        active.add(node)
        stack.append((node, True))
        stack.extend((k, False) for k in reversed(m.expand(node)))
    assert not active and not m.pending and not m.calls
    return len(height), height[start]


def last(m, size):
    # Reconstruct the original note 84 frontier BEFORE enabling any new rule.
    assert m.mode == "off"
    words, calls = m.fringe(m.short)
    assert (len(words), len(calls)) == (985, 56)
    (pair,) = (r[-1] for r in m.groups(calls) if m.volume(r[0][0]) == size)
    m.edges.clear()
    return pair


def replay(size=None, mode="wide"):
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Shield("off") if size else Shield(mode)
    start = last(m, size) if size else m.root
    m.mode = mode
    count, depth = check(m, start)
    assert count == len(m.edges)
    print(
        mode, size or "J<T>", count, "states, height", depth, "cuts", m.cuts, flush=True
    )
    return count, depth


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "--calls", action="store_true", help="also check the old pair separately"
    )
    cli.add_argument("--narrow", action="store_true", help="only allow [X] B")
    options = cli.parse_args()
    mode = "narrow" if options.narrow else "wide"
    replay(mode=mode)
    if options.calls:
        for size in (28295, 52235):
            replay(size, mode)
