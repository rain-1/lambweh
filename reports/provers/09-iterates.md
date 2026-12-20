# 9 · Positive iterates without arithmetic

[Guide](README.md) · [Evaluator and replay](../../iterate_classes.py) · [Experiment](../iterate-classes.md) · [Proof ledger](../../results/iterate-proofs.csv)

**Result.** Prove that a term has a full β-normal form. A closed success also proves weak-head convergence. This procedure can lose *every digit* of an iteration count and still finish the proof.

## A case where one bit of information suffices

Let Cₙ = λf z.fⁿ z, D = C₂, H = λx.x D x and K = λa b.a. One 45-bit input reaches

    H H K  →  H D H K  →*  D D D H K  →*  C₁₆ H K.

Cₐ Cᵦ reduces to C_(b^a) for positive a,b. Thus H takes a positive numeral to another one. H K reduces to D. After **one** application we have entered a class we can never leave. Every positive number of applications works. Zero would leave K and would invalidate this particular conclusion about the result class.

The machine can find exactly this argument without first discovering 16. Even the D in H can be replaced by any positive numeral.

## The abstract interpreter

Treat classes up to β-conversion. Every application judgment `apply(A,B) = C` asserts inclusion for **all** choices of one term from A and one from B. Each value receives an integer ID. Environment slots hold IDs, so the evaluator can share entire subproofs.

| Class | Meaning | Action on X |
|---|---|---|
| N | All positive Church numerals | N on N, P(B) on P(B), otherwise P(X) |
| R | A variable applied to zero or more normal arguments | Check X normalizes, then return R |
| Constant(B) | A lambda with unused binder and body in B | Return B |
| Closure(t,ρ) | A lambda with body t and choices of captures in ρ | Read t with X prepended to ρ |
| P(A) | λz.aᵏ z for one a in A, fresh z and k ≥ 1 | Prove the induction below |

The P(B) case in the first row multiplies positive lengths. No rule requires the operator a to normalize in isolation before forming P(A).

To read a variable, index the environment. Read both children of an application and invoke `apply`. Recognize positive numeral literals at lambdas. Otherwise store a closure with the prefix of the environment its free indices can reach. Initialize external free variables to R.

### Discovering an induction

For `apply(P(A),X)` compute Y = `apply(A,X)`, then Z = `apply(A,Y)`.

1. If Z = Y, return Y. The first call gives the base case and the second the step.
2. If Y is a closure or constant and Z = P(Y), try Z as the invariant. Demand `apply(A,Z) = Z` before returning Z.
3. Otherwise abandon this attempt.

The second case needs an inclusion Y ⊆ P(Y). Given a lambda L, its first composition power λz.L z reduces under the binder to a renamed L. For a rigid variable this argument would silently introduce η-conversion. The class restriction prevents that mistake.

### Proving the output normalizes

Accept N and R immediately. For a constant, demand normalization of its body class. For either remaining lambda-shaped class B, prove `normal(apply(B,R))`. Choose a genuinely fresh variable as the member of R. Applying the representative lambda to it renames the binder in the body. A normal form for that body gives one for the original lambda. Confluence transfers existence to every β-equivalent input.

Memoize application and normalization judgments **only after** their premises succeed. Reentering a pending judgment aborts the attempt. Induction on completion order justifies the table, with a second induction on k inside the P rule.

## Three tries at finding the same invariant

`lazy` delays closure bodies. `constant` additionally evaluates a body as soon as its binder is known unused. `early` also walks beneath binders. At depth d, if every free index of a subtree is at least d, evaluate it once in the outer environment padded with d rigid slots. Replace it with a reference at index d plus its new capture number. Otherwise descend, incrementing d inside lambdas. This factors out maximal independent pieces. Any later arguments to the crossed binders leave these pieces unchanged.

The default attempt allows 3,000 completed plus pending judgments, at most 160 pending, and 9,000 value slots. Replay reruns the saved policy and compares the statistics. This trusts the evaluator. Reading both children can fail even on a halting expression with a discarded argument.

```python
import blc, iterate_classes as ic

t = blc.parse("010001011010000011000010110000001110011101010")
p = ic.search(t)
assert p and ic.validate(t, p)
assert p["judgments"] == 9
print(p)
```

On the original 45–46-bit full frontiers this search closed 53 inputs, 29 of them also open at weak head. Of the 53, **42 actually used induction**. The others quantify a separate benefit of choosing a good representation for closures. Nine judgments measure work in this language of proofs. They give no estimate of the number of β-steps.

[Chapter 17](17-closure.md) shows how the fixed-iterate recognizer first proves a law for arguments fixing the identity, then switches to a separate induction when the argument becomes a fresh variable.
