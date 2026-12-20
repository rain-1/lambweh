# Let the operators keep their labels

[Note 83](83-compression.md) compressed a table by retaining every possible abstraction result in the new environments. That works until a captured abstraction forces us to keep adding arguments. What if we can keep a label for use as a function without ever testing it as an argument?

**Theorem.** Take a closed lambda term with m distinct closed abstraction subtrees. Allow arbitrary open abstractions in the operator position of applications. At every other occurrence an open abstraction must have the form λy.x y, with x a variable bound further out. If any finite monotone chain proves zero at this root, one with at most **m+3 probes** does. If the exceptional η form is never needed, **m+2** suffice.

These are bounds on the number of probes. The number of labels in the new table may be larger. A computable label bound then follows from [note 79](79-probe-order.md). This decides membership in the union of all finite levels for this fragment.

## Meaning of the restriction

Check the immediate parent of each occurrence. In (λy.M) N, the lambda may capture any number of variables and use them arbitrarily often. The restriction still applies recursively inside M and N. An open lambda directly returned by another lambda or passed as an argument needs the exception. We do no β or η preprocessing.

For example, the 27-bit term `010001100100110001000011010` is (λx.x ((λz.x) I)) D. The captured λz.x is an operator. Its map on labels can generate an arbitrarily long chain of successors, the obstacle in [note 83](83-compression.md). We can now decide this example directly. It is excluded, in agreement with the hand argument in [note 82](82-chain-barrier.md). The 35-bit `01000100010111000101001101000011010` is a positive example in the new part of the fragment.

## Proof

Use weak head, call by name. A return means reaching an unapplied abstraction by head contractions. On a finite chain with distinct endpoints, application A is monotone in both inputs, with constant bottom and top rows. Variables read their environment. The value of a lambda is the least positive f whose row covers the body at every input. Hence every head step weakly decreases the value and a zero excludes return.

Start from a winning chain. As in note 83 truncate it at the least positive s with A(s,0)≥s, clipping outputs to s. The last row becomes constant s. Values of terms in retained environments can only decrease by structural induction, using the clipped old lambda as a candidate. Call this truncated table A.

Mark a set P consisting of both endpoints and the A-values of all closed abstraction subtrees. If the η exception is needed, include the least positive label too. For a label x let ↓x and ↑x round down and up respectively to P. Keep **all** the labels of A as potential operators. Define

    B(f,x) = ↓A(f,↑x).

Both monotonicities and both constant rows survive. All changes of column take place immediately after marked points. Every last argument of a constant run below top in a positive row is therefore in P. These are precisely the binder probes counted in this hierarchy.

For the η exception, E(x) is the least positive label whose A-row covers the row of x. E maps P into P. At zero its value is the first positive label. Positive closed abstraction values are fixed since a smaller equal row would contradict leastness. Top is fixed by truncation, and the first positive label is fixed by minimality.

We prove simultaneously for every occurrence and every assignment of its free variables from P that

1. Its B-value is at most its A-value.
2. Unless this occurrence is the immediate operator of an application, its B-value is at most the **rounded-down** A-value.

For a variable the two values are the same marked point. For an application let f,x be the old child labels and f′,x′ the new ones. The operator gives f′≤f. The operand gives the stronger x′≤↓x, so ↑x′≤x. Therefore

    B(f′,x′) = ↓A(f′,↑x′) ≤ ↓A(f,x).

For an abstraction let g be its old positive label. Its body is not an immediate operator at this occurrence. At each q in P, the second induction assertion thus bounds the new body by the rounded-down old body, hence by ↓A(g,q)=B(g,q). At an unmarked argument x, the new body is bounded by the new body at ↑x by monotonicity of interpretation. Row g has the same B-value at both arguments. Thus g still qualifies everywhere, proving the first assertion.

If the stronger assertion is required for this lambda, its old value is already in P. Indeed it is closed or is an η wrapper around a marked variable. This completes the induction. In particular the root is still zero.

The distinction between the two induction assertions is essential. An open operator may use a label strictly between marks. Rounding that operator up could enlarge the result, while rounding it down could lose the body inequality.

## Decision procedure and experiment

[The recognizer](../chain_fragment.py) keeps the older label cutoff when it applies and otherwise uses this probe cutoff. For a fixed number of probes the finite-order theorem bounds the labels by the number of nodes of the unrolled interpreter graph plus the number of probes plus two. A positive proof is replayed as a concrete table. A term outside both fragments is rejected as unsupported, never classified from that fact.

On the [12,000-term ledger](../results/probes/ledger.csv) the old test accepts 2,311 syntaxes. The extension adds 2,676 for a total of **4,987**. Of the additional terms, 569 had failed two probes. We ran the cutoff decision on all 569. The 119 members all had three-probe certificates. All 450 exclusions agreed with the independent earlier classification, including five that had required [order saturation](84-saturation.md). These counts measure the reach of a uniform decision theorem. The [complete ledger](85-prefixed.md) also uses other methods outside its scope.

Run with Python and z3-solver.

```sh
python3 chain_fragment.py 010001100100110001000011010
python3 chain_fragment.py 01000100010111000101001101000011010
python3 chain_ledger.py --operators
python3 -m unittest test_chain_landmarks
```

## Remaining question

For an unrestricted open operand the induction only supplies x′≤x, which does not imply ↑x′≤x. For a returned open lambda the same problem appears in the rounded body bound. These are the two places where a proof for arbitrary syntax would need more information. The prefixed points in note 85 can prove individual exclusions there, but give no bound on how many such points suffice. General decidability remains open.
