"""Check demand-driven flow proofs independently of discovery. See note 138."""

import argparse
import csv
import subprocess
import tempfile
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from itertools import takewhile
from pathlib import Path

import blc
import thin


def require(condition):
    if not condition:
        raise ValueError("invalid lazy flow certificate")


def check(bits, mode, proof):
    try:
        return check_sets(bits, mode, proof)
    except (KeyError, StopIteration, IndexError) as error:
        raise ValueError("incomplete lazy flow certificate") from error


def check_sets(bits, mode, proof):
    """Only constraints on returned values and demanded addresses are trusted."""
    require(mode in thin.MODES)
    full = mode == "full"
    code = [None]

    def visit(t):
        node = t if type(t) == int else tuple(map(visit, t))
        code.append(node)
        return len(code) - 1

    top = visit(blc.parse("00" + bits if full else bits))
    stream = iter(map(int, proof))

    def seq():
        return tuple(takewhile(lambda n: n != -1, stream))

    sites = {}
    nodes = {}
    store = {0: {0}}
    need = set()
    normal = set()
    while (i := next(stream)) != -1:
        x, flags = next(stream), next(stream)
        require(i > 0 and i not in store and 0 <= x < len(code) and flags in (0, 1, 3))
        env = seq()
        store[i] = set(seq())
        if not x:
            require(not flags and not env)
            continue
        require((x, env) not in sites)
        nodes[i] = x, env
        sites[x, env] = i
        if flags & 1:
            need.add(i)
        if flags & 2:
            normal.add(i)
    binds = {}
    for i in stream:
        v, a = next(stream), next(stream)
        require(a >= 0 and a not in nodes)
        binds[i, v] = a

    def lam(v):
        x, env = nodes[v]
        node = code[x]
        require(type(node) == tuple and len(node) == 1)
        return node[0], env

    root = sites[top, ()]
    require(root in need and root not in normal if full else not store[root])
    for i, (x, env) in nodes.items():
        term = code[x]
        if type(term) == int:
            a = env[term]
            require(a not in nodes and store[a] <= store[i])
        elif len(term) == 1:
            require(i in store[i])
        else:
            f, y = term
            for v in store[sites[f, env]]:
                if not v:
                    arg = sites[y, env]
                    require(
                        full and arg in need and (arg not in normal or 0 in store[i])
                    )
                    continue
                body, captured = lam(v)
                a = binds[i, v]
                forwarded = type(code[y]) == int and a == env[code[y]]
                if not forwarded:
                    require(a != 0)
                    if a in store:
                        require(store[sites[y, env]] <= store[a])
                require(store[sites[body, (a,) + captured]] <= store[i])
        if i in need:
            for v in store[i]:
                if not v:
                    require(i in normal)
                else:
                    body, captured = lam(v)
                    j = sites[body, (0,) + captured]
                    require(j in need and (j not in normal or i in normal))
    return len(store) - 1


def batch(job):
    exe, mode, policies, budget, items = job
    out = subprocess.run(
        [exe, mode, str(budget), *map(str, policies)],
        input="".join(b + "\n" for b in items),
        text=True,
        capture_output=True,
        check=True,
    )
    records = []
    for b, line in zip(items, out.stdout.splitlines(), strict=True):
        x, p, *proof = line.split()
        require(x == b)
        if p != "-1":
            require(int(p) in policies)
            count = check(b, mode, proof)
            records.append((mode, b, int(p), count))
    return records


def build(dest):
    subprocess.run(["g++", "-std=c++17", "-O3", "lazy_flow.cc", "-o", dest], check=True)


BUDGET = 13000
POLICIES = [4, 6, 3, 8, 15, 24, 13]


def run(args):
    stage, policies, budget = (
        ("deep", [5, 7, 9, 25, 26, 34, 2, 12, 4, 6, 8], 45000)
        if args.deep
        else ("lazy", POLICIES, BUDGET)
    )
    args.out.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory() as tmp, ProcessPoolExecutor(args.jobs) as pool:
        exe = Path(tmp) / "lazy"
        build(exe)
        seen = set()
        proofs = {}
        for n in range(45, args.through + 1):
            with (args.source / f"remaining{n}.csv").open() as f:
                rows = thin.update(list(csv.DictReader(f)), proofs)
            path = args.out / f"{stage}{n}.txt"
            records = []
            if args.search:
                for m in thin.MODES:
                    todo = [b for b in thin.goals(rows, m) if (m, b) not in seen]
                    seen.update((m, b) for b in todo)
                    jobs = [
                        (exe, m, policies, budget, todo[i : i + 48])
                        for i in range(0, len(todo), 48)
                    ]
                    for group in pool.map(batch, jobs):
                        for mode, b, p, count in group:
                            records.append(f"{mode} {b} {p} {count}")
                            proofs[mode, b] = "diverge", p
                    rows = thin.update(rows, proofs)
                path.write_text("".join(line + "\n" for line in records))
            else:
                wanted = {}
                groups = {}
                for line in path.read_text().splitlines():
                    m, b, p, count = line.split()
                    require(m in thin.MODES and int(p) in policies)
                    groups.setdefault((m, int(p)), []).append(b)
                    wanted[m, b] = (int(p), int(count))
                jobs = [
                    (exe, m, [p], budget, items[i : i + 48])
                    for (m, p), items in groups.items()
                    for i in range(0, len(items), 48)
                ]
                for group in pool.map(batch, jobs):
                    for mode, b, p, count in group:
                        require(wanted.pop((mode, b)) == (p, count))
                        proofs[mode, b] = "diverge", p
                require(not wanted)
                rows = thin.update(rows, proofs)
            print(
                n, len(rows), Counter((r["head"], r["full"]) for r in rows), flush=True
            )
            args.export.mkdir(exist_ok=True, parents=True)
            thin.store_rows(args.export / f"remaining{n}.csv", rows)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--source", type=Path, required=True)
    cli.add_argument("--out", type=Path, default=Path("results/thin"))
    cli.add_argument("--export", type=Path, required=True)
    cli.add_argument("--search", action="store_true")
    cli.add_argument("--deep", action="store_true")
    cli.add_argument("--through", type=int, default=50)
    cli.add_argument("-j", "--jobs", type=int, default=5)
    run(cli.parse_args())
