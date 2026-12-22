"""Measure the nesting of binder demands in finite head observations (note 161)."""

import json
from array import array
from pathlib import Path

from blc import parse
from graph_profile import HOLDOUT
from intersection_check import require
from rank_path import choose, expose, marked


def measure(root, policy, heads):
    """The level of a child is one more than the level of its operator's binder."""
    levels = array("I", [0])
    c, d = None, 0
    level = contractions = 0
    records = []
    for n in range(heads):
        v = root if not n else expose(c, d, len(levels) - 1, 300_000)
        require(v is not None)
        opened, h, args, _, steps = v
        contractions += steps
        levels.extend(array("I", [level]) * len(opened))
        level = levels[h] + 1
        if level > len(records):
            require(level == len(records) + 1)
            records.append(n)
        require(args)
        j = choose(args, policy)
        if not marked(args[j - 1][0]):
            j = choose(args, {})
        c, d = args[j - 1]
    return records, contractions


def fork_projection(root, proof):
    """Check the hypotheses of the exact rank-four projection lemma."""
    from rank_path import rigid
    from rank_path_check import verify

    require(proof["input"] == HOLDOUT and verify(proof) >= 4)
    require(proof["operator"] != proof["argument"] and len(proof["calls"]) == 2)
    levels = [None]
    c, d = None, 0
    level = 0
    for i, j in enumerate(proof["path"] + [None]):
        v = root if not i else expose(c, d, len(levels) - 1, 300_000)
        opened, h, args, *_ = v
        levels.extend([level] * len(opened))
        if i in proof["calls"]:
            require(levels[h] == 1)
        if j is None:
            b = rigid(args[proof["operand"] - 1][0])
            require(h == proof["operator"] and b == proof["argument"])
            require(levels[h] == levels[b] == 2)
        else:
            require(levels[h] <= 1)
            level = levels[h] + 1
            c, d = args[j - 1]
    return 4


if __name__ == "__main__":
    root = expose((parse(HOLDOUT), ()), 0, 0, 4_000_000)
    for p in json.loads(Path("results/parameterized/forks.json").read_text()):
        print("projection rank", fork_projection(root, p))
    for k in range(1, 6):
        print(k, *measure(root, {8: k}, 100_000), flush=True)
