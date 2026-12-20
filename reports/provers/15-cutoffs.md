# 15 · Can any finite chain prove this term diverges?

[Guide](README.md) · [Fragment recognizer](../../chain_fragment.py) · [Order solver](../../probe_order.py) · [Label theorem](../83-compression.md) · [Probe theorem](../86-operators.md)

**Question.** Suppose a search has failed at one, two, then three probes. Should it keep trying? For two syntactic fragments there is a computable final search. A negative decision here is a theorem about the proof system. A genuinely diverging term can receive that decision.

Work with the original closed syntax, before any preprocessing. Recall the [chain interpreter](06-probes.md). A finite monotone table A has constant bottom and top rows. A lambda takes the least positive row bounding all values of its body. A zero at the root excludes weak-head convergence. A probe is a final argument of a constant run below top in a positive row. The problem allows arbitrarily many probes and labels.

## Recognize the fragment

Traverse all occurrences. Store the **distinct syntax trees** of closed lambdas in a set. Write m for its size. Even when a lambda is closed, visit its body. An inner abstraction can be open relative to its own root.

1. For the first test, allow an open lambda only if it is exactly λy.x y, with x bound further out. On de Bruijn syntax its body must be an application of an index greater than zero to index zero. Record whether any such exception was needed.
2. On failure try again, this time allowing arbitrary open lambdas as immediate left children of applications. Pass this permission to that child alone. The body of a lambda never inherits it. Still admit the wrapper at other positions.
3. Set b = m+2, adding one if the wrapper exception was needed. Success on test 1 bounds the **labels** by b. Success only on test 2 bounds the **probes** by b. Reject unsupported inputs explicitly.

No η-reduction occurs. On label zero a variable has value zero while its wrapper has positive value.

## Why these marks suffice

Assume some winning table exists. First truncate at the least positive s with A(s,0) ≥ s. Top always qualifies. Clip all outputs to s. The last row is then constant s by monotonicity. In retained environments the new interpretation is at most the clipped old one. At a lambda, its clipped old label is a qualifying row, universal if it was clipped. The variable and application cases follow directly. Thus zero survives.

Mark the endpoints and all closed lambda values in the truncated table. When needed, mark the least positive label too. Denote the marked set by P. Rounding down and up to P are written ↓ and ↑.

The wrapper sends a to the least positive row covering row a. At zero this is the first positive label. At a positive closed lambda label it must equal a, because any smaller row covering that one would already have sufficed for the lambda. The first positive label is fixed by minimality. Top is fixed because every strictly intermediate positive row f has A(f,0) < f. Hence the wrapper maps P into P.

### First test · discard labels

Keep only P and give retained rows and columns the outputs ↓A(f,x). For marked environments prove by induction that every new value is bounded by the old one. At a lambda the old value is marked. For each marked argument the new body is marked, bounded by the old body, hence bounded by the rounded-down old row. The old lambda value therefore still qualifies. Applications use monotonicity. This gives a winning table with at most b labels.

### Second test · keep operators between marks

An open operator may produce a value between marks. Retain all operator labels and define

    B(f,x) = ↓A(f,↑x).

Every run endpoint below top lies among the marks. Now prove two inequalities simultaneously in marked environments. Every new value is at most the old one. Except at an immediate operator occurrence it is at most the **rounded-down** old one.

* Variables are marked. At an application, the old labels f,x and new labels g,y satisfy g ≤ f and y ≤ ↓x. Thus ↑y ≤ x and B(g,y) ≤ ↓A(f,x).
* At a lambda of old value f, its body has the stronger bound on each marked q, hence is bounded by B(f,q). At an unmarked argument use monotonicity of the new body up to the next mark. Row B is constant over that interval. Thus f still qualifies.
* When a lambda itself needs the stronger bound, it was closed or an allowed wrapper. Its old value is marked.

Root zero survives again. Splitting the induction by **position** is what makes arbitrary captures tolerable in operator position.

## Run the finite decision

For the first test call the order solver with b probes and b labels. For the second use b probes and let the solver derive its finite label limit from the unrolled interpreter graph. Unused probes can pad a smaller witness. A successful answer is reconstructed as a concrete table and replayed. An unsatisfiable order instance rules out every finite chain for this syntax by the compression argument. This direction trusts the encoding and solver. An inconclusive solver response raises an exception.

```python
import blc, chain_fragment as fragment, probe_order

omega = blc.parse("010001101000011010")
assert fragment.bound(omega) == 3
assert probe_order.validate(omega, fragment.decide(omega))
t = blc.parse("010001100100110001000011010")
assert fragment.bound(t) is None and fragment.probe_bound(t) is not None
assert fragment.decide(t) is None
assert blc.run(t).status in ("loop", "pump")
```

This example requires `z3-solver`. The last two assertions answer different questions about the same program. It diverges operationally and no finite monotone chain proves zero at this root.

The first test covers 2,311 syntaxes on the 12,000-term ledger. The second expands that to 4,987. Completing the [whole sample](../85-prefixed.md) also took other techniques, including [order saturation](../84-saturation.md) and inequalities at prefixed points. General decidability for unrestricted syntax does not follow.
