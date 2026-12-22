"""Learn intersection-width obstructions from simultaneous return slots (note 161)."""

import json
from itertools import product
from pathlib import Path

from blc import parse
from graph_profile import HOLDOUT
from intersection_check import require
from rank_path import choose, expose, marked


def observations(bits, policies, limit):
    root = expose((parse(bits), ()), 0, 0, 4_000_000)
    require(root is not None)
    _, owner, args, *_ = root
    width = len(args)
    word, seen = [], {}
    for policy in policies:
        depth = 0
        c, d = None, 0
        initial = True
        for n in range(limit):
            opened, h, args, *_ = root if not n else expose(c, d, depth, 300_000)
            depth += len(opened)
            if initial and h == owner and len(args) == width:
                if n and policy == policies[0]:
                    word.append(len(opened))
            else:
                initial = False
            if h == owner and len(args) > width:
                group = []
                for a, cap in args[width:]:
                    child = expose(a, cap, depth, 300_000)
                    if not child or child[1] != owner or len(child[2]) != width:
                        break
                    group.append(len(child[0]))
                if group:
                    seen.setdefault(tuple(group), (policy, n))
            if not args:
                break
            j = choose(args, policy)
            if not marked(args[j - 1][0]):
                j = choose(args, {})
            if initial:
                require(j == width)
            c, d = args[j - 1]
    return (owner, width), word, seen


def accepts(word, heights, targets):
    """Propagate possible colors along the initial return word."""
    states = set(targets)
    for gap in word:
        states = {t for h, t in zip(heights, targets) if h + gap in states}
        if not states:
            return False
    return True


def profiles(word, width):
    """Normalize heights and truncate each adjacent jump above the gap span."""
    span = max(word) - min(word)
    for jumps in product(range(span + 2), repeat=width - 1):
        h = [0]
        for j in jumps:
            h.append(h[-1] + j)
        choices = {a + g for a in h for g in word}
        if any(accepts(word, h, t) for t in product(choices, repeat=width)):
            yield tuple(h)


def cover(groups, heights, parents):
    """Cover sibling observations with at most 'parents' distinct colors.

    Each x call using arguments past the cut and returning to x at the cut
    in one such slot has a proper smaller suffix below it. One color is
    therefore unavailable as a parent. Forget WHICH color for this test.
    """

    def extend(i, used, domains):
        if i == len(groups):
            return True
        for c in range(min(used + 1, parents)):
            nxt = domains.copy()
            for s, gap in enumerate(groups[i], 1):
                vals = {gap + h for h in heights}
                nxt[c, s] = domains.get((c, s), vals) & vals
                if not nxt[c, s]:
                    break
            else:
                if extend(i + 1, max(used, c + 1), nxt):
                    return True
        return False

    return extend(0, 0, {})


def obstruction(word, groups, width):
    """Remove redundant groups while preserving a contradiction."""
    hs = list(profiles(word, width))
    # Refuse to apply the group test to clamped heights.
    span = max(word) - min(word)
    if any(max(h) > span for h in hs):
        return

    def possible(gs):
        return any(cover(gs, h, width - 1) for h in hs)

    groups = sorted({g for g in groups if g})
    if possible(groups):
        return
    for g in sorted(groups, key=lambda x: -len(x)):
        shorter = [v for v in groups if v != g]
        if not possible(shorter):
            groups = shorter
    return hs, groups


if __name__ == "__main__":
    start, word, sites = observations(HOLDOUT, [{8: j} for j in (2, 3, 4)], 750)
    require(start == (1, 15) and len(word) == 80)
    h, groups = obstruction(word, sites, 3)
    require(obstruction(word[:18], sites, 3) == (h, groups))
    print("first gaps", word[:18])
    print("height profiles", h)
    for g in groups:
        print(g, sites[g])
    print("first domain needs at least four components")
    archive = Path("results/unbounded/width.json")
    record = {
        "input": HOLDOUT,
        "lower": 4,
        "cut": start[1],
        "gaps": word[:18],
        "groups": [
            {"slot_at_eight": sites[g][0][8], "head": sites[g][1], "gaps": list(g)}
            for g in groups
        ],
    }
    require(json.loads(archive.read_text()) == record)
