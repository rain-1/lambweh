"""Infer the arguments on which a normalization proof depends. Notes 71–72."""

import argparse
from functools import cache
import hashlib
import json
import subprocess
import tempfile

from fragile import F, X, Y, box, call, graph
from hidden_call import calls, copies
from induction import apply
from nonerasing import lam, nonerasing
from refine import simplify
import word_cover as wc
from word_resets import BASE, blues, chain, delta, lambdas, lift, ordered_probe

M = lift(X)
D = chain(M, M, box(chain(M, M, M)))
D2 = blues(box(D), 2)
W = blues(BASE)
C = blues(box(X))


def demands(exe, part):
    """For N(q), N(part[q/Y]) iff N(q t[q/Y]) for every returned word t."""
    proc = subprocess.run([exe, "demands"], input=wc.serialize(part),
                          capture_output=True, text=True)
    if proc.returncode == 1:
        return None
    proc.check_returncode()
    n, *words = proc.stdout.splitlines()
    return int(n), words


def read_word(word, q):
    """Import a test that has no bare leading B at any level."""
    stack = []
    t = None
    for letter in word:
        if letter == "[":
            stack.append(t)
            t = None
            continue
        if letter == "B":
            if t is None:
                raise ValueError("unrepresentable leading B")
            t = blues(t)
            continue
        if letter == "]":
            if t is None or not stack:
                raise ValueError("broken box")
            v, t = box(t), stack.pop()
        else:
            v = {"X": X, "F": F, "Q": q}[letter]
        t = v if t is None else chain(t, v)
    if stack or t is None:
        raise ValueError("incomplete word")
    return t


def relay(n):
    """Linear test with n inputs. The one free name is rigid."""
    if n < 2:
        raise ValueError("short relay")
    v = (0, n)
    for i in range(1, n - 1):
        v = ((i, v), n)
    return lambdas(n, (n, (n - 1, v)))


def selector(n):
    """A closed ordered argument failing just the relay of length n."""
    if n < 2:
        raise ValueError("short selector")
    (_, r), m = ordered_probe(1)[0][0][0]
    return lambdas(n + 1, apply(n, [*range(n-1, 1, -1), r, m]))


def decide_small(t, limit=24):
    """A copier pair or an actual beta-normal form, with no cycle heuristic."""
    if not nonerasing(t):
        return None
    for _ in range(limit):
        redex = False
        for u, v, _ in calls(t):
            if copies(u) and copies(v):
                return "diverges"
            redex |= lam(u)
        if not redex:
            return "normalizes"
        t = simplify(t)
    return None


def questions(exe):
    # Y stands for the unknown operator q. Instantiate it with W only
    # after the exact extraction, then use the two tests inferred for W.
    states, words = demands(exe, graph(delta(chain(X, Y))))
    rows = []
    for word in words:
        t = read_word(word, W)
        rows.append([call(t, arg) for arg in (D, D2)])
    return states, words, rows


def letters(word):
    """Keep boxes as single letters, with recursively accessible contents."""
    stack = []
    current = []
    for c in word:
        if c == "[":
            stack.append(current)
            current = []
        elif c == "]" and stack and current:
            inner, current = tuple(current), stack.pop()
            current.append(inner)
        elif c in "XFBQ":
            current.append(c)
        else:
            raise ValueError("invalid word")
    if stack or not current:
        raise ValueError("incomplete word")
    return tuple(current)


def weaken(source, target):
    """Replace any nonempty consecutive factors by rigid X, also within boxes."""
    @cache
    def match(a, b):
        if a == b:
            return True
        if len(a) < len(b) or not b:
            return False
        if b[0] == "X":
            return any(match(a[k:], b[1:]) for k in range(1, len(a) - len(b) + 2))
        same = a[0] == b[0] or (type(a[0]) == type(b[0]) == tuple and match(a[0], b[0]))
        return same and match(a[1:], b[1:])

    return match(letters(source), letters(target))


def reduce_tests(exe, words, rows):
    parts = [graph(t) for row in rows for t in row]
    subset = wc.run(exe, "shrink", parts, len(parts))
    if subset is None:
        return None
    replay = wc.run(exe, "replay", parts, len(parts), *subset)
    if replay is None:
        return None
    # A stronger test must have the same final argument. Keep the
    # implication chain acyclic, even if words happen to be equivalent.
    keep = list(subset)
    cuts = []
    for i in subset:
        for j in keep:
            if i != j and i % 2 == j % 2 and weaken(words[j//2], words[i//2]):
                cuts.append([j, i])
                keep.remove(i)
                break
    return dict(replay=replay[0], subset=list(subset), cuts=cuts, keep=keep)


def audit(exe, direct=False):
    # Raw spelling of m = F B B [X] and of D = m m [m m m]
    # after box fusion. A terminal B is a letter, not an application.
    m = "F[[[X]]]BB"
    d = m + "F[[[X" + m * 3 + "]]]BB"
    names = {"[X]B": "C", d: "D", "[" + d + "]BB": "D2"}
    records = []
    for k in range(5):
        n, words = demands(exe, graph(call(blues(BASE, k), Y)))
        records.append(dict(k=k, states=n, tests=[names.get(w, w) for w in words]))
    if records[1]["tests"] != ["D", "D2"]:
        raise ValueError("unexpected W test family")
    table = [[decide_small((selector(i), relay(j))) for j in range(2, 5)]
             for i in range(2, 5)]
    n, words, rows = questions(exe)
    result = dict(operators=records, selectors=table, W_states=prove(exe, W), delta=dict(
        states=n, tests=len(words),
        sha256=hashlib.sha256("\n".join(words).encode("ascii")).hexdigest(),
        reduction=reduce_tests(exe, words, rows)))
    if direct:
        result["delta"]["proofs"] = [[prove(exe, t) for t in row] for row in rows]
    return result


def prove(exe, t):
    result = wc.run(exe, "uniform", [graph(t)])
    return None if result is None else result[0]


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--words", action="store_true", help="print the open test operands")
    cli.add_argument("--direct", action="store_true", help="also try all 90 tests separately")
    args = cli.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        exe = wc.build(tmp)
        if args.words:
            print("\n".join(questions(exe)[1]))
        else:
            print(json.dumps(audit(exe, args.direct), indent=2))
