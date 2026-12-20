# 7 · Learning how to distinguish arguments

[Guide](README.md) · [Model flow](../../model_flow.py) · [Learner](../../learn_flow.py) · [Parallel table search](../../learn_exact.py)

**Question.** An operand arrives at a binder that has seen a different operand before. When is it worth giving them separate addresses? This method learns a finite classifier from failed [flow](04-flow.md) proofs. All verdicts still come from checked flow inclusions.

## Start with semantic distinctions

In ordinary flow a receiving lambda and a bounded call history determine the address. Add a tuple of labels for the operand evaluated in the labels of its current environment. A variable operand can still forward its address. In full mode the fresh rigid address contributes the top of each chain.

`model_flow` uses six [two-probe models](06-probes.md) and a seventh table with four rows. In increasing order these rows are constant zero, identity, increment capped at three and constant three. A closed term always gets a positive value in the last table by structural induction. The point of this table is the difference **between** positive values.

For example, consider (λh.h I (h C)) D with D = λx.x x, I = λx.x and C = λx.x (λz.x) x. Calls through D now separate I and C using labels 1 and 2. The former can return while the latter is trapped. [Note 89](../89-model-flow.md) proves the separation survives arbitrarily many wrappers around D. Erasing colours maps a refined possible return to an ordinary possible return, so ordinary proofs survive with unlimited work. For a constituent monotone model, every arriving closure is bounded by the coordinate at its destination. Its zero-root proofs survive too.

The fixed-model search tries the successor table alone, shortlist entry 2 alone, then all seven together at history zero without forwarding. It then tries successor and all seven at history one with forwarding. Each gets 4,000 work units. Extended search tries both forwarding choices at histories zero through three with either all models or just successor. In the [historical comparison](../90-model-results.md) successor alone as a partition added 2,646 wins to depth-zero flow.

## Give the search more freedom

A colour used only for allocation need satisfy no β-inequality. Use any finite set with marker 0, unary table L and binary table A.

    colour(variable i, e) = e[i]
    colour(λx.B, e)       = L(colour(B, prepend(0,e)))
    colour(M N, e)        = A(colour(M,e), colour(N,e))

The rigid marker also has colour 0. Evaluate suspended syntax before execution. Allocate at (receiver, history, colour). The flow checker still requires the operand inclusion even for colour zero. Treating that zero as a divergence proof would be unsound.

## Learn from a possible return

Fix the term, mode, history bound and forwarding policy. During a failed run, construct ground trees over a constant Z and constructors L and A, interning identical nodes. The first operand assigned to an address provides its representative. Build it by replacing free variables with the current addresses' representatives and bound parameters with Z. Forwarding retains the old representative. Every later allocation to that address equates the new tree to the first. Ignore identical pairs.

If a root result becomes possible, block every candidate table satisfying **all** these equations. To see why, map an old address to the same receiver and history with the candidate's colour for its representative. The equations make every transfer respect this map. All demand, readback and inclusion rules are positive in their premises. Map the finite root derivation in inference order. Even additional mergers cannot destroy it. The candidate must also admit a root result eventually.

An empty list of nontrivial equations on such a run blocks every table at these settings. Work exhaustion supplies no corresponding lemma. In the enumerative search a candidate must break at least one equation from **each** recorded failed diagram.

## Build a new table directly

1. Start with one colour. Run flow, recording the equation graph.
2. On an equated pair compare root input signatures, including constructor arity. If equal, descend into different corresponding children. Stop where different signatures have the same output. A nontrivial finite tree pair must eventually differ.
3. Count conflicting cells, rank by frequency, and choose a nonconstant transition. Clone its old output c to a new colour d. Let π fix all old colours and send d to c.
4. Define the extended tables on **projected inputs**. For the chosen signature emit d, otherwise use the old output. Keep Z fixed.
5. Reevaluate the diagram. Repeat splitting until at least one equation breaks, then run flow again.

Projection of every new tree value gives its old value by structural induction. No prior distinction is lost. Each split creates at least one new distinction on the current finite diagram, even if the difference has yet to reach the original pair. New runs can produce new diagrams, so this is a local progress guarantee. The scheduled split search tries depths zero and one, two cell rankings, both forwarding choices, at most 20 colours and 16,000 work units per run.

## Enumerate and audit

With n colours there are n^(n²+n) tables. For n through three, number the cells in application row order followed by L. Read table IDs as base-n digits, least significant first. Store a bit set per node and colour. For an application, intersect both child-colour masks with the mask of tables having the desired cell output, then union over input pairs. At an equation union the same-colour intersections over colours. Intersect across equations to obtain the blocked tables. The solver tries the first surviving ID. For diagrams above 450 nodes the sweep removes only the tested ID. Capped traces may group identical observed labels for accounting, but never prove a lower bound.

[The independent audit](../92-learn-results.md) directly reran every strictly smaller table under both depths and both forwarding choices. It found six two-colour and nine three-colour minima among 15 verdicts on 14 programs. The first schedule skipped 23,836 of 45,295 calls relative to its unpruned control. These are counts of calls, not elapsed times.

```python
import blc, learn_flow

t = blc.parse("0100011001100110100001100000011110011100111010")
history = []
p = learn_flow.refine(t, False, k=1, m=1, budget=16000, history=history)
assert learn_flow.validate(t, p)
assert p["lam"] == [1, 1, 1] and p["app"] == [[2,0,2],[0,0,0],[2,0,2]]
print(history)
```

Read the discovered table literally. Every lambda gets 1. An application gets 2 precisely when neither child has colour 1. In all other cases it gets 0. Rows 0 and 2 even have identical behavior as table inputs, yet merging them loses a distinction at the moment an operand becomes an address. The [smaller-table check](../91-learn-flow.md) rules out all 64 two-colour tables under all four allowed history and forwarding choices for this term.

Replay checks dimensions, entries, history and mode, then reruns only the selected table with 60,000 work units. The search trace is unnecessary. The same policy later proved an [infinite family](14-recursive-syntax.md).
