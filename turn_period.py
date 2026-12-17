"""Discover and verify growing-stack periods on the trees of note 52. See note 56."""

import atexit
import os
import shutil
import subprocess
import tempfile
from functools import cache
from pathlib import Path

import turn_trees


@cache
def _binary(pid):
    # A forked survey worker must not remove the parent's cached executable.
    directory = Path(tempfile.mkdtemp())
    atexit.register(lambda: os.getpid() == pid and shutil.rmtree(directory))
    exe = directory / "turn-period"
    src = Path(__file__).with_suffix(".cc")
    subprocess.run([os.environ.get("CXX", "c++"), "-O3", "-std=c++17", src, "-o", exe],
                   check=True)
    return exe


def seed(kind):
    m = turn_trees.Machine(kind)
    m.enter()
    # Remove the temporary constructors. Tree 1 is the leaf A.
    ids = {m.a: 1}
    rows = []
    for i, (tag, u, v) in enumerate(m.nodes):
        if m.clean[i] and i != m.a:
            rows.append(f"{tag} {ids[u]} {ids[v] if tag == 'S' else 0}")
            ids[i] = len(ids) + 1
    state = [ids[m.x], ids[m.y], len(m.pending), *(ids[z] for z in m.pending)]
    return "\n".join([f"{int(kind == 'left')} {len(rows)}", *rows, " ".join(map(str, state))])


@cache
def _run(kind, start, period):
    # A zero period requests trace search only. The separate nonzero invocation
    # rebuilds the reachable state and checks the symbolic return.
    data = f"{start} {period}\n{seed(kind)}\n"
    result = subprocess.run([_binary(os.getpid())], input=data, text=True, stdout=subprocess.PIPE,
                            check=True)
    return tuple(map(int, result.stdout.split()))


def certificate(match, start, period):
    if not match or type(start) != int or type(period) != int:
        return
    if not (0 <= start <= 200_000_000 and 0 < period <= 50_000_000):
        return
    kind, laws = match
    data = _run(kind, start, period)
    if data:
        growth, copies, nodes = data
        return dict(rule="turn_period", kind=kind, laws=laws, start=start, period=period,
                    growth=growth, copies=copies, nodes=nodes)


def validate(t, proof):
    return certificate(turn_trees.family(t), proof.get("start"), proof.get("period")) == proof


def search(t, budgets=(5_000_000, 180_000_000)):
    if match := turn_trees.family(t):
        for budget in budgets:
            candidate = _run(match[0], budget, 0)
            if candidate and (proof := certificate(match, *candidate)):
                return proof
