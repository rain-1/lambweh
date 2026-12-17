"""Conditional lower bounds for normal forms of tree and word programs. Note 54."""

import argparse

import box_cycle
import turn_trees
from blc import parse
from box_words import A, B, Words
from box_cycle import HOLE


def tree_bound(kind, steps):
    m = turn_trees.Machine(kind)
    m.enter()
    depth = 0
    for _ in range(steps):
        if m.y is None:
            break
        depth = max(depth, len(m.pending) + 1)
        m.step()
    return dict(machine=kind, applications=depth,
                floor_log2_lower_bound=(10 * 3**depth + 1).bit_length() - 1)


# Downward-rounded natural numbers. A pair (e, m) denotes m * 2**e.
# Keep 24 significant bits. Lexicographic order ranks these estimates.
def lower_sum(values):
    values = list(values)
    e = max(k for k, _ in values)
    m = sum(v >> (e - k) for k, v in values)
    shift = max(0, m.bit_length() - 24)
    return e + shift, m >> shift


class RigidCounts(box_cycle.Projection):
    """Only collapse spans between actual rigid variables. Never cut by depth."""

    def __init__(self):
        super().__init__("forward")
        self.mass = {A: (0, 1), B: (0, 0), HOLE: (0, 0)}
        self.rigid = {A: (0, 0), B: (0, 0), HOLE: (0, 1)}
        self.todo = []
        self.seen = set()

    def weight(self, w):
        return lower_sum(self.mass[a] for a in w)

    def count(self, w):
        return lower_sum(self.rigid[a] for a in w)

    def enqueue(self, w):
        for v in self.pieces(w):
            if v not in self.seen and self.weight(v) > (0, 1):
                self.seen.add(v)
                self.todo.append(v)

    def box(self, w):
        if w.count(HOLE) >= 2:
            i = w.index(HOLE)
            j = len(w) - 1 - w[::-1].index(HOLE)
            self.enqueue(w[i + 1:j])
            w = w[:i + 1] + w[j + 1:]
        k = Words.box(self, w)
        if k not in self.mass:
            self.mass[k] = self.weight(w)
            self.rigid[k] = self.count(w)
        return k

    def bound(self, steps):
        self.enqueue(self.example())
        peak = (0, 1)
        for _ in range(steps):
            if not self.todo:
                break
            w = self.todo.pop()
            boundary = len(self.todo)
            raw = self.act(w, (HOLE,))
            peak = max(peak, self.count(raw))
            self.enqueue(raw)
            self.todo[boundary:] = sorted(self.todo[boundary:], key=self.weight)
        e, m = peak
        return dict(machine="forward", floor_log2_lower_bound=e + m.bit_length() - 1)


def bound(t, trees, words):
    if match := turn_trees.family(t):
        return tree_bound(match[0], trees)
    match = box_cycle.family(t)
    if match and match[0] == "forward":
        return RigidCounts().bound(words)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="+")
    cli.add_argument("--trees", type=int, default=1000000)
    cli.add_argument("--words", type=int, default=100000)
    args = cli.parse_args()
    for bits in args.bits:
        print(bits, "if normalizing", bound(parse(bits), args.trees, args.words))
