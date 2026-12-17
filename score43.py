"""Replay the exact-width BBλ(43) comparison. See reports/score43.md.

The exceptional recurrences and their ordering are mathematical lemmas.
This script checks the census, hypotheses and numerical bounds they use.
"""

import argparse
from collections import Counter
import hashlib
import os
from pathlib import Path
import subprocess
import sys
import tempfile

from blc import count, encode, parse
from digits import Window
from indexed import trace
import neutral
import nf_reduce
import normal_size
import survey
import verify_joint43 as joint


D = (((1, (1, 0)),),)
K = ((1,),)
DOUBLE = ((0, 0),)
WINNER = (DOUBLE, ((0, (((0, D), 1),)),))
PUSHER = (DOUBLE, (((0, D), ((0, 1),)),))
NUMERALS = (DOUBLE, ((0, ((1, (0, D)),)),))
SPINE = (((((0, 0), 0), 0),), ((0, (((0, (0, (1, 0))),),)),))
RESIDUAL = "1a06329b941ee923a05923aa21e3ef973af1988e450406bc306a58a254efebfd"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def decorated(t):
    """Count f in λf x.w where w ::= x | f w | λy.w y (fresh y)."""
    if type(t) != tuple or len(t) != 1 or type(t[0]) != tuple or len(t[0]) != 1:
        return
    w = t[0][0]
    depth = n = 0
    while type(w) == tuple:
        if len(w) == 2 and w[0] == depth + 1:
            n += 1
            w = w[1]
        elif len(w) == 1 and type(w[0]) == tuple and len(w[0]) == 2 and w[0][1] == 0:
            depth += 1
            w = w[0][0]
        else:
            return
    if n and w == depth:
        return n, depth == 0


def numeral(t, fuel=6):
    """Return a small exact exponent and whether the output is undecorated."""
    if fuel <= 0:
        return
    for _, u in trace(t, 4):
        leaf = decorated(u)
        if leaf:
            return leaf
        if type(u) == tuple and len(u) == 2:
            a = numeral(u[0], fuel - 1)
            if a:
                b = numeral(u[1], fuel - 1)
                if b and a[0] * b[0].bit_length() <= 1024:
                    return b[0] ** a[0], a[1] and b[1]


def iteration_bound(t):
    for _, u in trace(t, 4):
        if type(u) == tuple and len(u) == 2 and u[1] == K:
            a = numeral(u[0])
            if a and a[1]:
                return 3 * a[0] + 4
        a = numeral(u)
        if a:
            return 16 * (a[0] + 2) ** 2
    raise ValueError("unscored iterator")


def final_bits(i):
    """Size of λz.F^i z after full normalization, for testable indices."""
    if i < 0 or i > 10**6:
        raise ValueError("use the symbolic formula for large indices")
    return ((56 + i) * (1 << i)) // 2 - 24


def score_goal(g, p, preimages, maxima):
    t = parse("00" + g)
    rule = p["rule"]
    if rule == "neutral":
        w, *_ = neutral.calculate(t, p["limit"], Window)
        bound = len(str(w.hi)) + w.exp  # decimal digits of the upper endpoint
        require(bound < 10**100, "affine count exceeds bound")
    elif rule == "trees":
        bound = normal_size.trees(t, p["nodes"]).bits
        require(bound < 10**100, "tree count exceeds bound")
    elif rule == "powers":
        bound = p["height"]
        require(bound <= 11, "unexpected numeral height")
    else:
        require(preimages == [g], "special goal must be the entire input")
        if rule == "iteration":
            bound = iteration_bound(t[0])
            require(bound < 2**1024, "iterator exceeds bound")
        elif rule == "finite_actions":
            require(t[0] in (SPINE, NUMERALS), "unexpected finite action")
            return "spine" if t[0] == SPINE else "numerals"
        elif rule == "block_halt":
            require(t[0] in (WINNER, PUSHER), "unexpected alternating block")
            return "winner" if t[0] == WINNER else "pusher"
        else:
            raise ValueError("unscored positive rule " + rule)
    maxima[rule] = max(maxima[rule], bound)
    return rule


def compare(path):
    require(hashlib.sha256(path.read_bytes()).hexdigest() == RESIDUAL, "residual digest")
    data = survey.load("results/full43.json.gz")
    groups = {}
    seen = set()
    for s in path.read_text().splitlines():
        b = format(int(s, 16), "043b")
        require(len(b) == 43 and b not in seen, "duplicate or wrong width")
        seen.add(b)
        # Keep multiplicity here. Even two identical subgoals would matter.
        (t,) = nf_reduce.goals(parse(b))
        groups.setdefault(encode(t), []).append(b)
    require(len(seen) == 67927 and groups.keys() == data.keys(), "coverage")
    later = {joint.encode(i) for i in joint.open_inputs()}
    pending = set()
    counts, rules, maxima = Counter(), Counter(), Counter()
    for g, bs in groups.items():
        p = data[g]
        verdict = survey.check("full", g, p)
        counts[verdict] += len(bs)
        if verdict == "halt":
            rules[score_goal(g, p, bs, maxima)] += 1
        elif verdict == "unknown":
            pending.update(bs)
        else:
            require(verdict == "diverge", "unknown verdict")
    require(pending == later, "additional divergence proofs target different terms")
    require(counts == {"halt": 3716, "unknown": 24, "diverge": 64187}, "final counts")
    require(rules == dict(neutral=2350, trees=43, powers=30, iteration=9,
                          numerals=1, spine=1, pusher=1, winner=1), "score coverage")
    print("Verified final goals", len(groups), dict(rules))
    print("Maxima (decimal digits, bits, tower height, bit bound)",
          *(maxima[r] for r in ("neutral", "trees", "powers", "iteration")))
    print("Unique candidate", encode(WINNER))


def scan(tmp):
    """Recreate both full-normalization passes with the archived budgets."""
    env = dict(os.environ, LC_ALL="C")
    env.setdefault("OMP_NUM_THREADS", "4")
    for name in ("census", "filter"):
        subprocess.run([env.get("CXX", "g++"), "-O3", "-std=c++17", "-fopenmp",
                        name + ".cc", "-o", tmp / name], check=True)
    require(count("bits", 43) == 840914719, "grammar count")
    for program, expected in [
        ("census", "n=43 total=840914719 residual=3169421 max_completed=8190"),
        ("filter", "0=4645 1=67927 2=1448265 3=994621 4=343192 5=0 6=188755 7=82611 8=39405 max=3022"),
    ]:
        source = tmp / "codes" if program == "filter" else Path(os.devnull)
        with source.open("rb") as f, (tmp / "raw").open("wb") as out:
            r = subprocess.run([tmp / program, "43"], stdin=f, stdout=out, env=env,
                               stderr=subprocess.PIPE, text=True, check=True)
        require(r.stderr.strip() == expected, r.stderr)
        print(expected, flush=True)
        dest = tmp / ("codes" if program == "census" else "goals")
        subprocess.run(["sort", "-o", dest, tmp / "raw"], env=env, check=True)
        if program == "census":
            require(hashlib.sha256(dest.read_bytes()).hexdigest() ==
                    "fad490c909c63771a870cc4051ae6878eb935bd126d9666906ba4e0496095a6e",
                    "first digest")
    return tmp / "goals"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("limb", type=Path, help="pinned, built Limb checkout")
    args = parser.parse_args()
    sys.setrecursionlimit(20000)
    with tempfile.TemporaryDirectory() as tmp:
        compare(scan(Path(tmp)))
    subprocess.run([sys.executable, "finish43.py", "--discover", args.limb], check=True)
    print("Census and score hypotheses checked. See reports/score43.md for the proof.")


if __name__ == "__main__":
    main()
