"""Run/replay a selective induction search and coloured lazy flow. Note 143."""

import argparse
import csv
import subprocess
import tempfile
from collections import Counter, defaultdict
from pathlib import Path

import lazy_flow
import return_bounds
import survey
import tactics as t
import thin
import tower_feedback
import tower_induction

SOURCE = Path("results/thin")
SIZES = range(45, 51)


def source(n):
    with (SOURCE / f"remaining{n}.csv").open() as stream:
        return list(csv.DictReader(stream))


def tactics(v, full):
    closed = not t.algebra.free(v)
    u = v if closed else (v,)
    if closed:
        yield "relay", t.relay.search, (v,), 0.004
    yield "index", t.indexed.search, (v, full), 0.007
    yield "model", t.model_flow.search, (v, full), 0.012
    yield "tower", tower_induction.prove, (u,), 0.011
    if full:
        yield "bounds", return_bounds.prove, (u, 3500, 3), 0.007
        yield "power", t.guarded_powers, (v, t.iteration.search), 0.005
    else:
        yield "cycle", t.stack_grade.cycle, (v,), 0.006
        yield "forward", t.forwarding.search, (v, full), 0.007


def search(mode, b, wanted=None):
    full = mode == "full"
    v = t.parse("00" + b)[0] if full else t.parse(b)
    if wanted == "feedback":
        if not full or tower_feedback.search(v) is None:
            raise ValueError(("bad feedback proof", b))
        return "diverge", wanted
    for name, fn, args, limit in tactics(v, full):
        if wanted and wanted != name:
            continue
        p = fn(*args) if wanted else t.attempt(limit, fn, *args)
        if not p:
            continue
        if name == "tower":
            value = p["verdict"]
            if p["mode"] == "full" and not full:
                continue
            if p["mode"] == "head" and value == "halt":
                continue
            return value, name
        if name == "bounds":
            return p["verdict"], name
        return survey.check(mode, b, p), name
    if wanted:
        raise ValueError((mode, b, wanted))


def discover_search(out):
    t.limit_worker()
    proofs = {}
    seen = set()
    with (out / "search.txt").open("w") as stream:
        for n in SIZES:
            rows = thin.update(source(n), proofs)
            for m in thin.MODES:
                for b in thin.goals(rows, m):
                    if (m, b) in seen:
                        continue
                    seen.add((m, b))
                    if p := search(m, b):
                        proofs[m, b] = p
                        print(m, b, *p, file=stream, flush=True)
                rows = thin.update(rows, proofs)
                print(
                    n, m, len(rows), Counter(k for v, k in proofs.values()), flush=True
                )


POLICIES = [
    1159,
    1147,
    1082,
    1266,
    1246,
    1141,
    1192,
    117,
    123,
    68,
    2183,
    2171,
    2290,
    2165,
    3189,
    1415,
    1403,
    1671,
    1659,
    1134,
]
BUDGET = 5000
SHALLOW = [11, 22, 12, 21, 31, 32, 1, 2]
NAND = [2167]


def discover_flow(out, exe, name, policies, budget):
    seen = set()
    with (out / f"{name}.txt").open("w") as stream:
        for n in SIZES:
            rows = source(n)
            for m in thin.MODES:
                pending = [b for b in thin.goals(rows, m) if (m, b) not in seen]
                seen.update((m, b) for b in pending)
                count = 0
                for i in range(0, len(pending), 48):
                    job = (exe, m, policies, budget, pending[i : i + 48])
                    for record in lazy_flow.batch(job):
                        print(*record, file=stream, flush=True)
                        count += 1
                print(n, m, len(pending), count, flush=True)


def discover_raw(out):
    with (out / "raw.txt").open("w") as stream:
        for n in SIZES:
            for r in source(n):
                b = r["input"]
                for m in thin.MODES:
                    if r[m] != "unknown" or r[m + "_goal"] == b:
                        continue
                    p = t.attempt(0.03, t.indexed.search, t.parse(b), m == "full")
                    if p:
                        print(
                            m,
                            b,
                            survey.check(m, b, p),
                            "index",
                            file=stream,
                            flush=True,
                        )


def discover_feedback(out):
    seen = set()
    with (out / "feedback.txt").open("w") as stream:
        for n in SIZES:
            for b in thin.goals(source(n), "full"):
                if b in seen:
                    continue
                seen.add(b)
                if tower_feedback.search(t.parse("00" + b)[0]) is not None:
                    print("full", b, "diverge", "feedback", file=stream)


def build(exe):
    subprocess.run(["g++", "-std=c++17", "-O3", "swarm_flow.cc", "-o", exe], check=True)


def checked_flow(out, exe, name, policies, budget):
    results = {}
    todo = defaultdict(list)
    for line in (out / f"{name}.txt").read_text().splitlines():
        m, b, p, count = line.split()
        if m not in thin.MODES or int(p) not in policies:
            raise ValueError(line)
        todo[m, int(p)].append((b, int(count)))
    for (m, p), items in todo.items():
        for i in range(0, len(items), 48):
            expected = [(m, b, p, k) for b, k in items[i : i + 48]]
            got = lazy_flow.batch((exe, m, [p], budget, [row[1] for row in expected]))
            if expected != got:
                raise ValueError((expected, got))
            for _, b, _, _ in got:
                if (m, b) in results:
                    raise ValueError(("duplicate flow proof", m, b))
                results[m, b] = "diverge", name
    print("checked", name, len(results), flush=True)
    return results


def checked(out, exe, lazy):
    reduced = checked_flow(out, lazy, "shallow", SHALLOW, lazy_flow.BUDGET)
    reduced.update(checked_flow(out, exe, "nand", NAND, 15000))
    reduced.update(checked_flow(out, exe, "colour", POLICIES, BUDGET))
    direct = {}
    for filename, target in (
        ("feedback.txt", reduced),
        ("search.txt", reduced),
        ("raw.txt", direct),
    ):
        for line in (out / filename).read_text().splitlines():
            m, b, v, name = line.split()
            if m not in thin.MODES or (v, name) != search(m, b, name):
                raise ValueError(("proof mismatch", line))
            if target.setdefault((m, b), (v, name))[0] != v:
                raise ValueError(("proof conflict", line))
        print("checked", filename, len(target), flush=True)
    return reduced, direct


def fill(rows, reduced, direct, answers):
    pending = []
    for r in rows:
        term = r["input"]
        steps = {}
        for m in thin.MODES:
            goal = r[m + "_goal"]
            if not goal:
                continue
            if (m, goal) in reduced:
                steps[m] = reduced[m, goal]
            if (m, term) in direct:
                v, name = direct[m, term]
                if steps.setdefault(m, (v, "raw-" + name))[0] != v:
                    raise ValueError(r)
        if not steps:
            pending.append(r)
            continue
        for m in thin.MODES:
            if r[m] == "unknown" and [r[m + "_goal"]] != survey.goals(term, m):
                raise ValueError(("goal mismatch", r))
        if steps.get("head", ("",))[0] == "diverge":
            steps.setdefault("full", ("diverge", "from-head"))
        if steps.get("full", ("",))[0] == "halt":
            steps.setdefault("head", ("halt", "from-full"))
        for m, (v, name) in steps.items():
            if r[m] == "unknown":
                r[m] = v
                r[m + "_goal"] = ""
                answers.append((term, m, v, name))
            elif r[m] != v:
                raise ValueError(r)
        if r["head"] == "diverge" and r["full"] == "halt":
            raise ValueError(r)
        if "unknown" in (r["head"], r["full"]):
            pending.append(r)
    return pending


def publish(out, reduced, direct):
    answers = []
    out.mkdir(exist_ok=True, parents=True)
    for n in SIZES:
        rows = fill(source(n), reduced, direct, answers)
        thin.store_rows(out / f"remaining{n}.csv", rows)
        print(n, len(rows), Counter((r["head"], r["full"]) for r in rows))
    for n, path in [
        (45, Path("results/composition/remaining45.csv")),
        (46, SOURCE / "specialist46.csv"),
    ]:
        with path.open() as stream:
            rows = fill(list(csv.DictReader(stream)), reduced, direct, [])
        thin.store_rows(out / f"specialist{n}.csv", rows)
    with (out / "decisions.csv").open("w") as stream:
        w = csv.writer(stream, lineterminator="\n")
        w.writerow(["input", "mode", "verdict", "method"])
        w.writerows(answers)
    print("verdicts", len(answers), Counter((m, v) for b, m, v, name in answers))
    print("methods", Counter(name for b, m, v, name in answers))


def run(args):
    with tempfile.TemporaryDirectory() as temp:
        exe = Path(temp) / "swarm"
        lazy = Path(temp) / "lazy"
        build(exe)
        lazy_flow.build(lazy)
        if args.search:
            args.recipes.mkdir(parents=True, exist_ok=True)
            discover_flow(args.recipes, exe, "colour", POLICIES, BUDGET)
            discover_flow(args.recipes, exe, "nand", NAND, 15000)
            discover_flow(args.recipes, lazy, "shallow", SHALLOW, lazy_flow.BUDGET)
            discover_feedback(args.recipes)
            discover_raw(args.recipes)
            discover_search(args.recipes)
        reduced, direct = checked(args.recipes, exe, lazy)
        if args.export:
            publish(args.export, reduced, direct)
        else:
            folder = Path(temp) / "check"
            publish(folder, reduced, direct)
            for path in folder.iterdir():
                if path.read_bytes() != (args.recipes / path.name).read_bytes():
                    raise ValueError(path.name)
            print("all outputs match")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--recipes", type=Path, default=Path("results/swarm"))
    cli.add_argument("--export", type=Path)
    cli.add_argument("--search", action="store_true")
    run(cli.parse_args())
