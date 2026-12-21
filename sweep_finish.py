"""Second pass over quick misses. Replay every C++ flow hit in Python."""

import argparse
import subprocess
import tempfile
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import algebra
import argument_bounds
import blc
import branch_words
import delay_rates
import fixed_iterate
import nonerasing
import optional_returns
import return_bounds
import stack_grade
import stack_induction
import tactics
import tower_induction
import weight


def extra(mode, b):
    head = mode == "head"
    u = blc.parse(b) if head else blc.parse("00" + b)[0]
    closed = head or not algebra.free(u)
    t = u if closed else (u,)
    if closed and weight.prove(b):
        return "diverge", "weight"
    if not head:
        if fixed_iterate.search(u):
            return "halt", "fixed_iterate"
        if branch_words.search(u):
            return "diverge", "branch_words"
    if closed and delay_rates.search(t):
        return "diverge", "delay_rates"
    root, rules = program = stack_induction.lift(t)
    shapes = list(rules.values())
    if any(argument_bounds.find_bounds(rules)) or (2, 0) in shapes:
        p = argument_bounds.prove(t)
        if p and (not head or p["mode"] == "head"):
            return "diverge", p["rule"]
    if not head and tower_induction.words(root, rules):
        return "halt", "words"
    if stack_grade.search(u, not head):
        return "diverge", "grade"
    if not head:
        if return_bounds.exact(return_bounds.hoist(t), limit=1200):
            return "halt", "hoist"
        if nonerasing.nonerasing(t):
            if return_bounds.grammar(program):
                return "diverge", "wrappers"
            if return_bounds.analyze(program, 1, 400, True):
                return "diverge", "strict"
    if optional_returns.analyze(program, 1, head, 500):
        return "diverge", "optional"
    return "unknown", "-"


def finish(task):
    executable, mode, batch = task
    p = subprocess.run(
        [executable, mode],
        input="".join(b + "\n" for b in batch),
        text=True,
        check=True,
        capture_output=True,
    )
    rows = []
    for b, line in zip(batch, p.stdout.splitlines(), strict=True):
        goal, code = line.split()
        if goal != b or not -1 <= int(code) < 12:
            raise ValueError(line)
        if code == "-1":
            try:
                ans, rule = extra(mode, b)
            except (RecursionError, OverflowError):
                ans, rule = "unknown", "-"
        else:
            k, m = divmod(int(code), 2)
            t = blc.parse(b) if mode == "head" else blc.parse("00" + b)[0]
            if not tactics.analyze(mode, t, k, 60000, m):
                raise ValueError(("unreplayed flow", mode, b, k, m))
            ans, rule = "diverge", f"deeper{k}{m}"
        rows.append((b, ans, rule))
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("modes", nargs="+", choices=["head", "full"])
    parser.add_argument("-j", type=int, default=1)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "sweep_flow"
        subprocess.run(
            ["g++", "-std=c++17", "-O3", "sweep_flow.cc", "-o", exe], check=True
        )
        for mode in args.modes:
            with (args.folder / (mode + ".quick")).open() as stream:
                goals = [b for b, v, r in map(str.split, stream) if v == "unknown"]
            tasks = [(exe, mode, goals[i : i + 250]) for i in range(0, len(goals), 250)]
            counts = Counter()
            tmpout = args.folder / (mode + ".later.tmp")
            with tmpout.open("w") as out, ProcessPoolExecutor(args.j) as pool:
                for i, rows in enumerate(pool.map(finish, tasks)):
                    for b, ans, rule in rows:
                        print(b, ans, rule, file=out)
                        counts[rule] += 1
                    if i % 10 == 0 or i + 1 == len(tasks):
                        print(mode, i + 1, len(tasks), counts, flush=True)
            tmpout.replace(args.folder / (mode + ".later"))


if __name__ == "__main__":
    main()
