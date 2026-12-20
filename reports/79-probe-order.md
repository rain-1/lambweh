# Eliminating the table from divergence proof search

[One probe](78-single-probe.md) led to a counter. For two probes the useful representation turned out to be an **ordering**. There is a decision procedure for the following question, for any fixed positive k.

> Given a closed lambda term T, does *any* finite monotone chain with at most k binder probes prove its weak-head divergence?

The number of labels is unbounded in the question. We give a computable bound, a way to find the smallest possible number, and [an implementation](../probe_order.py). The [68 holdouts](80-probes.md) show that the distinction between two and three probes is real.

## The proof system

Evaluation is weak head, call by name. We stop at an unapplied lambda and do no η steps. On a finite chain 0,…,⊤ use a table A monotone in both arguments with A(0,x)=0 and A(⊤,x)=⊤. Variables read their environment. An application uses A. A lambda with body function B takes the least positive f such that B(q)≤A(f,q) everywhere.

Zero excludes a finite return. In a hypothetical big-step return derivation, interpret each suspended expression in its own environment. The label of the returned lambda is bounded by the initial expression's label. This holds immediately for a lambda, and forcing a variable uses the induction hypothesis for its suspension. In an application the returned operator label is at most the initial operator label. The instantiated body bound and monotonicity in the operator give the result by induction on the body derivation. A returned lambda is positive. See [note 74](74-head42.md).

In each positive row mark the last argument of each constant run below ⊤. The union of these positions is the set of probes. B is monotone by structural induction, so the last point suffices for the entire run. Above the last probe all positive rows are ⊤. [Note 77](77-mix.md) proves optimality among fixed test sets for arbitrary monotone bodies. Probe count here always uses this definition.

## A finite order theorem

Fix strictly increasing probe names p₁,…,pₖ. Unroll the syntax of T. Replace a variable by its corresponding probe name. Each application produces a node (f,x,y) for operator, argument and result names. Each lambda produces a node (g,b₁,…,bₖ) with result g and one body result per choice of probe for the bound variable. Share identical nodes with identical ordered children. Let N count the distinct application and lambda nodes. This graph is independent of all numerical choices.

**Theorem.** A proof with at most k probes exists iff we can linearly order the names, allowing ties, with least element 0 and greatest element ⊤ distinct, satisfying the following conditions.

1. The root is 0. Every lambda name g is positive. The probe names are strictly increasing between 0 and ⊤, inclusive.
2. At every application, f=⊤ forces y=⊤. Also f>0 and x>pₖ force y=⊤.
3. For every application (f,x,y), every lambda (g,b₁,…,bₖ), and every j, impose

       g ≤ f  and  (j = 1 or x > pⱼ₋₁)    implies    bⱼ ≤ y.

In particular **N+k+2 labels suffice** if any number does.

**Forward.** Use the actual labels. We may pad the list of probes with redundant column ends. If the table has fewer than k labels, first embed its chain into a larger one preserving both endpoints. Extend A by rounding each input up to the nearest embedded label and embedding the old result. Existing runs simply lengthen. The new evaluation is bounded above by the embedded old evaluation. For the lambda step, round a new argument up to an old one and use the old lambda as a candidate. This extension also justifies testing “at most n labels” on exactly n labels.

For condition 3, x lies in the jth interval or a later one, so A(f,x)≥A(g,pⱼ)≥bⱼ. This uses constancy between successive probes even when x<pⱼ. Equal child names imply equal exact results, justifying sharing. Now replace the occupied names, 0 and ⊤ by their consecutive ranks. Every constraint survives since only comparisons occur.

**Reverse.** Suppose the order is given. Construct a table on its ranks. Set the required constant rows at 0 and ⊤. Above pₖ set every positive row to ⊤. On the interval ending at pᵢ, for an intermediate f, put

    A(f,x) = max({0} ∪ { bⱼ : some lambda node has g≤f and j≤i }).

This is monotone in both coordinates, with at most k run ends. Every application of the annotated inputs has table value at most its annotated y, by conditions 2 and 3. Every positive annotated lambda g covers its annotated bodies.

The reconstructed table need not reproduce the annotations exactly. Induct up the graph to show **the actual least interpretation is bounded above by each annotation**. Monotonicity handles applications. For a lambda, its actual body at pᵢ is at most bᵢ and hence at most A(g,pᵢ). This covers the full interval by monotonicity of the actual body. Thus g is admissible. At the root the bound is zero, completing the proof.

## Searching and checking

The [solver](../probe_order.py) uses integer difference logic with disjunctions. It tests the finite bound first, then minimizes by binary search. At a requested n below k we use min(n,k) probe names since there are at most n distinct argument values. A solver timeout is inconclusive. The [survey checker](../survey.py) has no SMT dependency for this rule. It expands the certified columns, checks both kinds of monotonicity, recovers the actual run ends and evaluates the closed term independently. A failed search is never a certificate of halting.

For small sizes the [benchmark](../probe_bench.py) has a second algorithm. Enumerate ordered column pairs at each pair of endpoints, requiring distinct columns and a finite entry in the second. Require A(1,0)=0 since otherwise all positive operators return positive labels, so no closed term can get zero. This leaves 3, 132 and 2,850 two-probe tables on three, four and five labels. Give each table a bit. Each node stores one bitset per possible output. Intersect the input sets and the precomputed operation masks, including a binary operation for the two lambda body results. The output-zero mask identifies every winning table at once. We consider one probe separately using [the exact counter search](78-single-probe.md).

The unrolling can be exponential in the number of live binders, and the order problem can have many solutions. This result bounds the number of labels for fixed k. It gives no universal cutoff on k and no decision procedure for divergence in general.

## Replay

With Python and `z3-solver` (tested with 5.5.0.0), try the last 41-bit witness of [note 80](80-probes.md).

```sh
python3 probe_order.py 01000110010110000000011001110101000011010 --probes 2
python3 probe_order.py 01000110010110000000011001110101000011010 --probes 3
python3 -m unittest test_probe_order
```

The first query excludes every two-probe chain. The second returns a five-label certificate. The next note gives a direct mathematical proof of both lower bounds, independent of trusting the solver. The order theorem is a pen-and-paper argument.
