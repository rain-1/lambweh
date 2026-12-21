"""Search for one proof at a time. No previously solved terms are inputs."""

import resource
import signal
from time import monotonic

import algebra
import app_grammar
import arrows
import beta_types
import block_halt
import chain
import church_sets
import closures
import composing
import credit
import ctl
import deep_pump
import delay_rates
import demand
import doubling
import eager_nf
import erase_cycle
import exponent_stack
import find_nonerasing
import finite_actions
import flow
import forcing_chain
import forwarding
import gain
import indexed
import induction
import iterate_classes
import iteration
import learn_exact
import learn_flow
import model_flow
import neutral
import nf_flow
import nf_powers
import nf_reduce
import nf_table
import normal_size
import orbit
import packing
import pair_stack
import passing
import probe_order
import pump_flow
import relay
import resolve
import restart
import rigid_branch
import branch_words
import call_table
import fixed_iterate
import reverse_iterates
import identity_layers
import fixed_clock
import shared
import single_probe
import stack_grade
import three_layers
import tower_halt
import trace_grammar
import unary_pump
import weight
import word_grammar
from blc import parse
from digits import Window
from refine import beta, bounded, simplify


def limit_worker():
    """Apply only in the search pool. Avoid affecting the parent or checker."""
    cap = 950 * 1024**2
    soft, hard = resource.getrlimit(resource.RLIMIT_AS)
    if soft == resource.RLIM_INFINITY or soft > cap:
        resource.setrlimit(resource.RLIMIT_AS, (cap, hard))


def attempt(seconds, fn, *args):
    # A pending SIGALRM can be delivered during cleanup of the previous call.
    # Only interrupt this attempt while it is live and past its own deadline.
    deadline = monotonic() + seconds

    def timeout(*unused):
        if deadline is not None and monotonic() >= deadline:
            raise TimeoutError

    previous = signal.signal(signal.SIGALRM, timeout)
    try:
        try:
            signal.setitimer(signal.ITIMER_REAL, seconds)
            return fn(*args)
        finally:
            deadline = None
    except (
        MemoryError,
        TimeoutError,
        RecursionError,
        OverflowError,
        normal_size.Limit,
    ):
        return None
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, previous)


def templates(t, limit):
    _, shapes, maps, slots = neutral.calculate((t,), limit, Window)
    return {
        "rule": "neutral",
        "limit": limit,
        "shapes": shapes,
        "maps": maps,
        "slots": slots,
    }


def cost(t, budget):
    pair = closures.count_steps(t, budget)
    if pair and pair[0].bit_length() <= 12500:
        return {
            "rule": "head_cost",
            "steps": pair[0],
            "judgments": pair[1],
            "budget": budget,
        }


def guarded_powers(t, method=nf_powers.powers):
    # One bottom-up pass can expand a tower before the end-of-pass check.
    # Charge the unshared output of each substitution before allocating it.
    remaining = 80000

    def substitute(body, arg):
        nonlocal remaining
        todo = [(body, 0)]
        while todo:
            v, d = todo.pop()
            if type(v) == int and v == d:
                todo.append((arg, None))
                continue
            remaining -= 1
            if remaining < 0:
                raise OverflowError
            if type(v) == tuple:
                level = None if d is None else d + (len(v) == 1)
                todo.extend((child, level) for child in v)
        return beta(body, arg)

    return method(t, substitute)


def normalize(t, method, nodes):
    v = method((t,), nodes)
    return {"rule": method.__name__, "nodes": nodes, "steps": v.steps}


def analyze(mode, t, k, budget, m):
    if mode == "full":
        return nf_flow.analyze((t,), k, budget, m)
    p = flow.analyze(t, k, budget, m)
    if p:
        return dict(p, mode=m)


def flows(mode, t, deep):
    for k in range(1, 16) if deep else range(6):
        for m in (1, 3, 2, 0) if deep else (0, 1):
            p = analyze(mode, t, k, 16000 if deep else 2200, m)
            if p:
                return p


def focus(mode, t, cut, reduction):
    if type(cut) != int or not 0 <= cut <= 64 or reduction not in (0, 1, 2):
        raise ValueError("bad reduction")
    for _ in range(cut):
        t = demand.contract(t) if mode == "head" else nf_reduce.focus(t, 1, 0)
        if not bounded(t):
            raise ValueError("size")
        if reduction == 1:
            t = nf_reduce.simplify(t)
        elif reduction == 2:
            t = simplify(t)
        if not bounded(t):
            raise ValueError("size")
    return t


def specialize(mode, t):
    visited = {t}
    for reduction in (1, 0, 2):
        u = t
        for cut in range(1, 13):
            try:
                u = focus(mode, u, 1, reduction)
            except ValueError:
                break
            if cut not in (2, 3, 5, 7, 10, 12) or u in visited:
                continue
            visited.add(u)
            for k in (0, 1, 2, 4, 7):
                for m in (1, 3):
                    p = analyze(mode, u, k, 4500, m)
                    if p:
                        return dict(p, cut=cut, simplify=reduction)


def table(mode, b, t, closed):
    # Solver-side timeouts are in ms. Replay uses only the supplied finite model.
    if closed:
        from synthesize import synthesize

        jobs = [(1, n, 550, n >= 5) for n in range(2, 7)]
        jobs += [
            (cut, n, 1800, n > 6)
            for cut, n in [(2, 4), (0, 4), (1, 7), (1, 5), (1, 6), (1, 8), (2, 6)]
        ]
        jobs += [
            (cut, n, 3000, n >= 9)
            for cut, n in [(1, 7), (1, 8), (1, 9), (1, 10), (3, 6), (4, 6), (2, 7)]
        ]
        for cut, n, timeout, flat in jobs:
            p = synthesize(b, n, cut, timeout=timeout, flat=flat)
            if p:
                return p
    if mode == "full":
        from nf_synth import solve

        jobs = [(cut, n, 550, True) for cut in (1, 0) for n in range(3, 8)]
        jobs += [
            (cut, n, 2500, False)
            for cut, n in [
                (1, 4),
                (1, 5),
                (1, 6),
                (1, 7),
                (1, 8),
                (2, 6),
                (3, 6),
                (1, 9),
            ]
        ]
        for cut, n, timeout, flat in jobs:
            try:
                u = nf_table.advance(t, cut)
            except ValueError:
                continue
            wrap = bool(algebra.free(u))
            p = solve((u,) if wrap else u, n, timeout, flat)
            if p:
                return dict(p, cut=cut, wrap=wrap)


INDUCTIONS = {
    "credit": credit.search,
    "forward": forwarding.search,
    "relay": relay.search,
    "composition": composing.search,
    "three_layers": three_layers.search,
    "passing": passing.search,
    "forcing_chain": forcing_chain.search,
    "erase_cycle": erase_cycle.search,
    "doubling": doubling.search,
    "block_halt": block_halt.search,
    "finite_actions": finite_actions.search,
    "orbit": orbit.search,
}


def induction_proof(name, t, full):
    fn = INDUCTIONS[name]
    return fn(t, full) if name in ("forward", "composition", "orbit") else fn(t)


def deep_stack(t):
    return attempt(8, normalize, t, normal_size.stack, 400000)


def frontier(mode, t):
    yield attempt(2, exponent_stack.search, t)
    yield attempt(2, unary_pump.search, t)
    full = mode == "full"
    if full:
        yield attempt(2, rigid_branch.search, t)
        yield attempt(2, restart.search, t)
        yield attempt(2, find_nonerasing.search, t)
    for name in INDUCTIONS:
        yield attempt(3, induction_proof, name, t, full)
    if full:
        yield attempt(2, guarded_powers, t, iteration.search)
    yield attempt(5, shared.search, t, full)
    if not algebra.free(t):
        yield attempt(2, call_table.search, t, True)
    if full:
        yield attempt(2, branch_words.search, t)
        yield attempt(2, fixed_iterate.search, t)
        yield attempt(2, call_table.search, t)


def portfolio(mode, b, smt):
    full = mode == "full"
    t = parse("00" + b)[0] if full else parse(b)
    closed = not algebra.free(t)
    if not full and len(t) == 1:
        yield {"rule": "lambda"}
    yield reverse_iterates.search(t)
    if type(t) == tuple and len(t) == 2:
        yield identity_layers.search(t)
        yield fixed_clock.search(t)
    if closed and chain.pair(t) == 0:
        yield {"rule": "chain", "height": 1}
    elif closed:
        yield attempt(2, single_probe.prove, t)
        yield attempt(2, probe_order.quick, t)
    yield attempt(1, app_grammar.search, t)
    if full:
        yield attempt(1, word_grammar.search, t)
    yield attempt(4, flows, mode, t, False)
    yield attempt(2, model_flow.search, t, full)
    if full:
        yield attempt(2, templates, t, 100)
    if closed:
        yield attempt(2, weight.prove, b)
        yield attempt(2, chain.reduced, t)
        yield attempt(2, chain.prove, t)
    if full:
        yield attempt(3, templates, t, 4000)
        yield attempt(2, normalize, t, normal_size.trees, 6000)
        if closed:
            yield attempt(2, guarded_powers, t)
    else:
        yield attempt(3, cost, t, 20000)
        yield attempt(2, guarded_powers, t)
    if closed:
        yield attempt(2, pump_flow.search, t)
    yield attempt(2, learn_flow.split_search, t, full)
    yield attempt(3, learn_flow.search, t, full)
    yield attempt(2, church_sets.search, t, full)
    if full or closed:
        yield attempt(2, iterate_classes.search, t)
    yield attempt(2, stack_grade.search, t, full)
    yield attempt(2, delay_rates.search, t)
    yield attempt(2, stack_grade.cycle, t)
    if full:
        yield attempt(2, eager_nf.search, t)
    yield attempt(2, tower_halt.search, t, full)
    yield attempt(3, indexed.search, t, full)
    yield attempt(3, gain.search, t, full)
    if full:
        yield attempt(2, packing.search, t)
        yield attempt(2, pair_stack.search, t)
        yield attempt(3, demand.discover, t)
    yield from frontier(mode, t)
    yield attempt(8, ctl.discover, t, full)
    if closed:
        yield attempt(2, beta_types.search, t)
    yield attempt(6, flows, mode, t, True)
    yield attempt(4, model_flow.extended, t, full)
    yield attempt(4, learn_flow.extended, t, full)
    yield attempt(5, learn_exact.search, t, full)
    if closed:
        for fn in (
            resolve.balance.prove,
            resolve.layers.prove,
            resolve.strict.prove,
            resolve.spine_rules.prove,
            resolve.reserve.prove,
            resolve.reserve.triangular,
            induction.search,
            deep_pump.prove,
        ):
            yield attempt(3, fn, b)
    yield attempt(12, trace_grammar.search, t, full)
    yield attempt(6, specialize, mode, t)
    if full:
        for fn in (normal_size.trees, normal_size.closures):
            yield attempt(4, normalize, t, fn, 160000)
        yield deep_stack(t)
    else:
        yield attempt(4, cost, t, 100000)
    if closed:
        yield attempt(3, arrows.search, t)
    if smt:
        if closed:
            for k in (2, 3):
                yield attempt(4, probe_order.synthesize, t, k, None, 1500)
        yield attempt(90, table, mode, b, t, closed)


def discover(mode, b, smt=False):
    return next((p for p in portfolio(mode, b, smt) if p), None)
