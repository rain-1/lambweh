"""Automatic WHNF or full normalization search and replay for closed BLC programs."""

import argparse
import csv
import gzip
import hashlib
import json
import sys
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import algebra
import arrows
import box_cycle
import check_ctl
import church_sets
import closures
import delay_rates
import demand
import eager_nf
import exponent_stack
import flow
import gain
import head_path
import indexed
import induction
import nf_flow
import nf_powers
import nf_reduce
import nf_table
import nonerasing
import normal_size
import resolve
import restart
import rigid_branch
import branch_words
import call_table
import fixed_iterate
import stack_grade
import tactics
import tower_halt
import turn_period
import unary_pump
from blc import encode, parse

HEAD_YES = {"lambda", "head_cost"}
FULL_YES = {
    "fixed_iterate",
    "finite_calls",
    "word_halt",
    "eager_nf",
    "iteration",
    "neutral",
    "trees",
    "stack",
    "closures",
    "powers",
}
FULL_NO = {
    "cyclic_calls",
    "box_cycle",
    "turn_period",
    "rigid_branch",
    "branch_words",
    "restart",
    "proper_return",
    "nonerasing",
    "nf_table",
    "nf_flow",
    "nf_model_flow",
    "nf_learn_flow",
    "nf_trace_grammar",
    "word_grammar",
    "demand",
    "packing",
    "pair_stack",
}
INDUCTIVE = {"inner", "internal", "symbolic", "peel"}
CLOSED_NO = {
    "bottom_calls",
    "head_stack42",
    "chain",
    "reduced_chain",
    "single_probe",
    "probe_order",
    "unary_pump",
    "delay_rates",
    "arrows",
    "development",
    "head_path",
    "weight",
    "algebra",
    "strict_cycle",
    "cascade",
    "reserve",
    "triangular",
    "words",
    "swap",
    "self_layers",
    "layers",
    "balance",
    "deep_pump",
    "flow",
    "model_flow",
    "learn_flow",
    "pump_flow",
    "trace_grammar",
} | INDUCTIVE


def goals(bits, mode):
    term = parse(bits)
    if mode == "head":
        return [encode(nf_reduce.shrink(term))]
    if mode != "full":
        raise ValueError(mode)
    return list(dict.fromkeys(map(encode, nf_reduce.goals(term))))


def inventory(path, n, mode):
    groups = {}
    with open(path) as stream:
        for line in stream:
            b = format(int(line, 16), f"0{n}b")
            if len(b) != n or b in groups:
                raise ValueError(b)
            groups[b] = goals(b, mode)
    return groups


def verify_flow(t, p):
    is_head = p["rule"] == "flow"
    u = tactics.focus(
        "head" if is_head else "full", t, p.get("cut", 0), p.get("simplify", 0)
    )
    k, m = p["k"], p["mode"]
    if is_head:
        out = flow.analyze(u, k, 60000, m)
        if out:
            out["mode"] = m
    else:
        out = nf_flow.analyze((u,), k, 60000, m)
    return out == {a: v for a, v in p.items() if a not in ("cut", "simplify")}


def check(mode, b, p):
    """Check the proof against its goal and evaluation convention. Fail closed."""
    if mode not in ("head", "full"):
        raise ValueError(mode)
    full = mode == "full"
    t = parse("00" + b)[0] if full else parse(b)
    if p is None:
        return "unknown"
    r = p["rule"]
    if (r in CLOSED_NO or (not full and r == "app_grammar")) and algebra.free(t):
        raise ValueError("open goal")
    if (not full and r in (FULL_YES | FULL_NO) - {"powers"}) or (
        full and r in HEAD_YES
    ):
        raise ValueError("wrong evaluation mode")
    if r == "head_stack42":
        import nf_stacks

        valid = (
            p["lemma"] in {"two_drops", "cancel", "duplicate", "parity"}
            and nf_stacks.prove(b) == dict(p, rule="stack")
        )
    elif r == "probe_order":
        import probe_order

        valid = probe_order.validate(t, p)
    elif r == "single_probe":
        import single_probe

        valid = single_probe.validate(t, p)
    elif r == "reduced_chain":
        import chain

        valid = chain.reduced(t) == p
    elif r == "chain":
        import chain

        valid = chain.prove(t) == p
    elif r == "lambda":
        valid = len(t) == 1
    elif r == "head_cost":
        valid = closures.count_steps(t, p.get("budget", 20000)) == (
            p["steps"],
            p["judgments"],
        )
    elif r == "neutral":
        valid = tactics.templates(t, p["limit"]) == p
    elif r == "powers":
        valid = not algebra.free(t) and nf_powers.powers(t) == p
    elif r in ("trees", "stack", "closures"):
        valid = tactics.normalize(t, getattr(normal_size, r), p["nodes"]) == p
    elif r in ("word_grammar", "word_halt"):
        valid = tactics.word_grammar.validate(t, p)
    elif r == "app_grammar":
        valid = tactics.app_grammar.validate(t, p)
    elif r in ("trace_grammar", "nf_trace_grammar"):
        valid = tactics.trace_grammar.validate(t, p)
    elif r == "pump_flow":
        import pump_flow

        valid = pump_flow.validate(t, p)
    elif r in ("learn_flow", "nf_learn_flow"):
        import learn_flow

        valid = learn_flow.validate(t, p)
    elif r in ("model_flow", "nf_model_flow"):
        import model_flow

        valid = model_flow.validate(t, p)
    elif r in ("flow", "nf_flow"):
        valid = verify_flow(t, p)
    elif r in ("church_sets", "proper_return"):
        valid = church_sets.search(t, full) == p
    elif r == "delay_rates":
        valid = delay_rates.search(t) == p
    elif r == "arrows":
        valid = arrows.validate(t, p)
    elif r == "eager_nf":
        valid = eager_nf.search(t) == p
    elif r == "iterate_classes":
        valid = tactics.iterate_classes.validate(t, p)
    elif r == "head_path":
        valid = head_path.validate(t, p)
    elif r == "development":
        valid = stack_grade.cycle(t) == p
    elif r == "grade":
        valid = stack_grade.search(t, full) == p
    elif r == "exponent_stack":
        valid = exponent_stack.search(t) == p
    elif r == "unary_pump":
        valid = unary_pump.validate(t, p)
    elif r in {"bottom_calls", "cyclic_calls", "finite_calls"}:
        valid = call_table.validate(t, p)
    elif r == "branch_words":
        valid = branch_words.search(t) == p
    elif r == "fixed_iterate":
        valid = fixed_iterate.search(t) == p
    elif r == "fixed_clock":
        valid = tactics.fixed_clock.search(t) == p
    elif r == "identity_layers":
        valid = tactics.identity_layers.search(t) == p
    elif r == "reverse_iterates":
        valid = tactics.reverse_iterates.search(t) == p
    elif r == "rigid_branch":
        valid = rigid_branch.search(t) == p
    elif r == "turn_period":
        valid = turn_period.validate(t, p)
    elif r == "box_cycle":
        valid = box_cycle.validate(t, p)
    elif r == "restart":
        valid = restart.search(t) == p
    elif r == "nonerasing":
        valid = nonerasing.validate(t, p)
    elif r == "nf_table":
        u = nf_table.advance(t, p["cut"])
        valid = nf_table.validate((u,) if p["wrap"] else u, p)
    elif r == "beta_types":
        valid = tactics.beta_types.search(t) == p
    elif r == "tower_halt":
        valid = tower_halt.search(t, full) == p
    elif r == "gain":
        valid = gain.search(t, full) == p
    elif r == "indexed":
        valid = indexed.search(t, full) == p
    elif r == "ctl":
        valid = check_ctl.validate(t, full, p)
    elif r == "packing":
        valid = tactics.packing.search(t) == p
    elif r == "pair_stack":
        valid = tactics.pair_stack.search(t) == p
    elif r in tactics.INDUCTIONS:
        valid = tactics.induction_proof(r, t, full) == p
    elif r == "iteration":
        valid = tactics.guarded_powers(t, tactics.iteration.search) == p
    elif r == "shared":
        valid = tactics.shared.search(t, full, p["policy"]) == p
    elif r == "demand":
        valid = demand.validate(t, p)
    elif r in INDUCTIVE:
        valid = induction.search(b) == p
    elif r in CLOSED_NO:
        valid = resolve.valid(b, p)
    else:
        raise ValueError("unknown rule " + r)
    if not valid:
        raise ValueError((mode, b, r))
    return verdict(p)


def verdict(p):
    if p is None:
        return "unknown"
    if p["rule"] == "shared":
        return "diverge" if p["cycle"] else "halt"
    if p["rule"] in HEAD_YES | FULL_YES | {
        "iterate_classes",
        "app_grammar",
        "reverse_iterates",
        "identity_layers",
        "fixed_clock",
        "tower_halt",
        "exponent_stack",
        "block_halt",
        "finite_actions",
        "beta_types",
        "church_sets",
    }:
        return "halt"
    if p["rule"] in CLOSED_NO | FULL_NO | {"indexed", "gain", "ctl", "grade"} | set(
        tactics.INDUCTIONS
    ):
        return "diverge"
    raise ValueError(p["rule"])


def combine(vs, data):
    outcomes = {verdict(data[v]) for v in vs}
    return (
        "diverge"
        if "diverge" in outcomes
        else "unknown"
        if "unknown" in outcomes
        else "halt"
    )


def stats(groups, data):
    if groups is not None:
        if {v for vs in groups.values() for v in vs} != set(data):
            raise ValueError("incomplete goal inventory")
        print("input decisions", Counter(combine(vs, data) for vs in groups.values()))
    print(
        "goal decisions", Counter(p["rule"] if p else "unknown" for p in data.values())
    )


def write_open(path, groups, data):
    with path.open("w", newline="") as out:
        w = csv.writer(out, lineterminator="\n")
        w.writerow(["input", "goal"])
        for b, vs in sorted(groups.items()):
            if combine(vs, data) == "unknown":
                for v in vs:
                    if data[v] is None:
                        w.writerow([b, v])


def load(path):
    with gzip.open(path) as f:
        return json.load(f)


def save(path, data):
    with gzip.GzipFile(path, "wb", mtime=0) as f:
        f.write(json.dumps(data, sort_keys=True, separators=(",", ":")).encode())


def job(args):
    mode, b, search, smt, p = args
    if search:
        p = tactics.discover(mode, b, smt)
    # Keep room for extra checker frames on top of an already successful
    # search, independently of the multiprocessing start method.
    old = sys.getrecursionlimit()
    try:
        sys.setrecursionlimit(max(4000, old))
        check(mode, b, p)
    finally:
        sys.setrecursionlimit(old)
    return b, p


def batch(mode, data, workers, search=False, smt=False):
    # Futures propagate unexpected worker death instead of waiting indefinitely
    # for the missing result. Recycle pools between bounded blocks of goals.
    done = {}
    keys = list(data)
    block = 512 * workers
    if workers < 1:
        raise ValueError("worker count")
    for start in range(0, len(keys), block):
        with ProcessPoolExecutor(
            max_workers=workers, initializer=tactics.limit_worker if search else None
        ) as pool:
            jobs = (
                (mode, b, search, smt, data[b]) for b in keys[start : start + block]
            )
            done.update(pool.map(job, jobs, chunksize=1 if search else 8))
    return done


def partition(data, spec):
    """Assign every shared goal to one worker, independently of scan order."""
    i, n = map(int, spec.split("/"))
    if not 0 <= i < n:
        raise ValueError("expected 0 <= shard number < shard count")
    return {
        b: p
        for b, p in data.items()
        if int.from_bytes(hashlib.sha256(b.encode()).digest(), "big") % n == i
    }


def join(paths):
    data = {}
    for path in paths:
        part = load(path)
        if not data.keys().isdisjoint(part):
            raise ValueError(f"overlapping proof inventories at {path}")
        data.update(part)
    return data


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("mode", choices=["head", "full"])
    kind = cli.add_mutually_exclusive_group(required=True)
    kind.add_argument("--term", help="closed BLC input")
    kind.add_argument(
        "--search", type=Path, help="save new proofs to this .json.gz file"
    )
    kind.add_argument(
        "--verify",
        type=Path,
        nargs="+",
        help="replay disjoint proof files, solver-free",
    )
    cli.add_argument(
        "--residual", type=Path, help="one hex input per line from filter.cc"
    )
    cli.add_argument("--bits", type=int)
    cli.add_argument(
        "--shard", help="with --search, select goal shard I/N (zero-based)"
    )
    cli.add_argument(
        "--merge", type=Path, help="save the union after --verify and a coverage check"
    )
    cli.add_argument(
        "--open", type=Path, help="export unresolved inputs and goals as CSV"
    )
    cli.add_argument(
        "--smt", action="store_true", help="also synthesize finite tables with Z3"
    )
    cli.add_argument("-j", type=int, default=5)
    a = cli.parse_args()
    if a.shard and (not a.search or a.open):
        cli.error("use --shard with --search and export --open after merging")
    if a.merge and not (a.verify and a.residual):
        cli.error("--merge requires --verify and --residual")
    if a.smt:
        if a.verify:
            cli.error("replay does not use SMT")
        import z3  # noqa: F401
    if bool(a.residual) != bool(a.bits) or (a.term and a.residual):
        cli.error("supply --bits and --residual together, without --term")
    groups = inventory(a.residual, a.bits, a.mode) if a.residual else None
    if a.term is not None:
        groups = {a.term: goals(a.term, a.mode)}
    if groups is None and (a.open or a.search):
        cli.error("missing inputs")
    data = (
        join(a.verify)
        if a.verify
        else dict.fromkeys(sorted({v for vs in groups.values() for v in vs}))
    )
    if a.shard:
        data = partition(data, a.shard)
        groups = None
    checked = batch(a.mode, data, 1 if a.term else a.j, not a.verify, a.smt)
    stats(groups, checked)
    if a.open:
        write_open(a.open, groups, checked)
    if a.search or a.merge:
        save(a.search or a.merge, checked)
    if a.term:
        print(json.dumps(checked, indent=2))


if __name__ == "__main__":
    main()
