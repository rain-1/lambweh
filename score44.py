"""Largest known 44-bit normal form. Arithmetic arguments in note 192.

With no argument this regenerates both fixed-budget passes (C++17/OpenMP).
--residual accepts the sorted hex output of filter 44 from replay44.sh.
The earlier classification of negative inputs is a separate dependency.
"""

import argparse
from collections import Counter, defaultdict
from hashlib import sha256
import os
from pathlib import Path
import subprocess
import sys
import tempfile

import beta_types
import blc
import church_sets
from digits import Window
import exponent_stack
import indexed
import neutral
import nf_reduce
import normal_size
import survey


D = (((1, (1, 0)),),)
L = (((0, D), 0),)
WINNER = (((((0, 0), 0), 0),), L)
LATE = "01000110100001100110000001100001011110101110"
GOALS = "8f0b966344aa9935a4f79d9a864c8a28ace56f0dce9ee7b9e3837b6a2ae5faa0"
CODES = "3fe936b5415a8df2a89114d87a599920cc564addfc526488749d538bcb61603c"


def require(test, message):
    if not test:
        raise ValueError(message)


def apps(t, leaf):
    """Count application nodes outside the designated atoms."""
    if t == leaf or t == D:
        return 0
    require(type(t) == tuple and len(t) == 2, t)
    return 1 + sum(apps(child, leaf) for child in t)


def all_copies(t, leaf):
    return t == leaf or (
        type(t) == tuple and len(t) == 2 and all(all_copies(x, leaf) for x in t)
    )


def orbit(t, p):
    """Check all premises for the numerical and iterate bounds in note 192."""
    f = blc.parse(p["base"])
    count = apps(f[0], 0)
    require(count <= 4 and len(blc.encode(f)) <= 44, f)
    require(church_sets.laws(f) == p["product"], f)
    _, u = next((i, x) for i, x in indexed.trace(t, 6) if i == p["cut"])
    if type(u) == tuple and len(u) == 1:
        u = u[0]
    if p["class"] == "prefix":
        require(type(u[1]) == int, u)
        u = u[0]
    size = apps(u, f)
    require(size <= 5, u)
    if p["product"] != "iterate":
        return "numerical"
    require(all_copies(u, f), u)
    if f == L:
        require(size <= 3, u)
        if u == (((f, f), f), f):
            require(t == WINNER, t)
            return "winner"
        return "short spine"
    require(size <= 2 and count <= 4, u)
    return "other iterate"


def elementary(t):
    """A small simply typed reduct or a three-threes computation on K."""
    try:
        if beta_types.search((t,)):
            return "typed"
    except RecursionError:
        pass
    three, k = (((1, (1, (1, 0))),),), ((1,),)
    for _, u in indexed.trace(t, 2):
        if u in ((((three, three), three), k), ((three, (three, three)), k)):
            return "threes"
    raise ValueError(t)


def check_positive(g, p, maxima):
    wrapped = blc.parse("00" + g)
    t = wrapped[0]
    rule = p["rule"]
    if rule in ("neutral", "eager_nf"):
        w, *_ = neutral.calculate(wrapped, p.get("limit", 10000), Window)
        amount = w.exp + len(str(w.hi))
        require(amount < 10**100, g)
        rule = "affine"
    elif rule == "trees":
        amount = normal_size.trees(wrapped, p["nodes"]).bits
        require(amount < 10**100, g)
    else:
        require(survey.check("full", g, p) == "halt", g)
        if rule == "powers":
            amount = p["height"]
            require(amount <= 30, g)
        elif rule == "shared":
            amount = p["solved"]
            require(p["policy"] == 0 and not p["cycle"] and amount < 20000, g)
        elif rule in ("iteration", "beta_types"):
            return elementary(t)
        elif rule == "church_sets":
            return orbit(t, p)
        else:
            raise ValueError(rule)
    maxima[rule] = max(maxima[rule], amount)
    return rule


def compare(path):
    require(sha256(path.read_bytes()).hexdigest() == GOALS, "wrong residuals")
    data = survey.load("results/full44.json.gz")
    groups, seen = defaultdict(list), set()
    for line in path.read_text().splitlines():
        bits = format(int(line, 16), "044b")
        require(len(bits) == 44 and bits not in seen, bits)
        seen.add(bits)
        (goal,) = nf_reduce.goals(blc.parse(bits))
        groups[blc.encode(goal)].append(bits)
    require(len(seen) == 131932 and groups.keys() == data.keys(), "coverage")
    maxima, counts, rules = Counter(), Counter(), Counter()
    for g, sources in groups.items():
        p = data[g]
        status = survey.verdict(p)
        counts[status] += len(sources)
        if status == "halt":
            kind = check_positive(g, p, maxima)
            rules[kind] += 1
            if kind == "winner":
                require(sources == [blc.encode(WINNER)], "winner has other preimages")
    require(counts == {"halt": 8474, "diverge": 123398, "unknown": 60}, counts)
    require(sum(rules.values()) == 5208 and rules["winner"] == 1, rules)
    require(groups[LATE] == [LATE] and data[LATE] is None, "additional case")
    require(exponent_stack.search(blc.parse(LATE))["final"] ==
            ["P", ["A", [1, [1, 513]]]], "exponent stack")
    total = blc.count("bits", 44)
    require(total == 1573331752, total)
    require(total - 6278126 + 12066 + counts["halt"] + 1 == 1567074167, counts)
    print("Archive", dict(counts))
    print("Positive goal bounds", dict(sorted(rules.items())))
    print("Maxima (affine digits, tree bits, power height, shared calls)", dict(maxima))
    print("Additional positive", LATE)
    print("Unique winner among known normalizers", blc.encode(WINNER))


def scan(tmp):
    env = dict(os.environ, LC_ALL="C")
    env.setdefault("OMP_NUM_THREADS", "4")
    for name in ("census", "filter"):
        subprocess.run([env.get("CXX", "g++"), "-O3", "-std=c++17", "-fopenmp",
                        name + ".cc", "-o", tmp / name], check=True)
    for name, expected in [
        ("census", "n=44 total=1573331752 residual=6278126 max_completed=8190"),
        ("filter", "0=12066 1=131932 2=2863202 3=1992133 4=672242 5=0 6=361004 7=166684 8=78863 max=3612"),
    ]:
        source = tmp / "codes" if name == "filter" else Path(os.devnull)
        with source.open("rb") as f, (tmp / "raw").open("wb") as out:
            r = subprocess.run([tmp / name, "44"], stdin=f, stdout=out,
                               stderr=subprocess.PIPE, text=True, env=env, check=True)
        require(r.stderr.strip() == expected, r.stderr)
        print(expected, flush=True)
        dest = tmp / ("codes" if name == "census" else "goals")
        subprocess.run(["sort", "-o", dest, tmp / "raw"], env=env, check=True)
        if name == "census":
            require(sha256(dest.read_bytes()).hexdigest() == CODES, "first digest")
    return tmp / "goals"


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--residual", type=Path)
    args = cli.parse_args()
    sys.setrecursionlimit(20000)
    with tempfile.TemporaryDirectory() as tmp:
        compare(args.residual or scan(Path(tmp)))
