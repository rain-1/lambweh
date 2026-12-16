# Finding the induction hypothesis for #356

*Lambweh note 16 · 16 December 2026 · Full beta-normalization*

Can the prover invent the implications that made [note 15](15-width.md) work? Starting from the bits alone, [demand.py](../demand.py) finds the operator, a width, a subset of the obligations at that width and finite derivations of the base and inductive cases. The argument also works on other terms. This rule proves **absence of a full normal form**. Its motivating program returns a lambda after four weak-head steps.

## What the machine is allowed to infer

Let L(t) count the lambdas in the unshared full normal form, when it exists. Write u ⇒ v when normalization of u implies normalization of v with L(v) ≤ L(u). These implications compose. We give the machine four basic moves.

* Contract a head redex or a redex at the head of the last operand. Confluence preserves the normal form.
* Open an unapplied lambda with a fresh rigid variable. This moves to its body and decreases L by exactly one.
* From a rigid variable applied to arguments, select any one argument. Every argument must normalize, and its lambda count contributes to the total.
* Apply the current induction hypothesis as described below.

A rigid variable stays a variable. In contrast, an opaque symbol can stand for **any** term. The prover cannot descend into an argument just because the current head is opaque.

## A space of possible hypotheses

Select a closed operator F and a width n. For R a subset of {0,…,n}, let P(X) be the conjunction of the following universally quantified implications, one per selected index.

    0 ∈ R      X a b₁ … bₙ ⇒ F a
    i ∈ R      X a b₁ … bₙ ⇒ bᵢ       (1 ≤ i ≤ n)

The variables a and bᵢ range over arbitrary, possibly open terms. We use the same facts when some final arguments are absent, provided the conclusion only uses present operands. Indeed appending a fresh variable to a normalizable term preserves normalizability and cannot increase L. In normal form the new variable either extends a rigid spine or eliminates a lambda without creating any redex in its body. Pad to width n and apply transitivity.

A certificate for input t supplies four paths or families of paths.

1. Reach F A from t by basic moves.
2. Prove P(A) with arbitrary opaque operands and no hypotheses.
3. Assuming P(X), reach F Y from F X. Require at least one opening of a lambda along this path.
4. Assuming only P(X), prove P(Y) on arbitrary opaque operands.

The symbolic paths are stable under substitution for the opaque parameters, since only the displayed redexes, rigid heads and hypothesized applications are inspected. Choose fresh names again on every instantiation. The third path may introduce fresh variables that occur in Y. The fourth proof treats them as rigid and works for every such choice.

**Theorem.** Every input with such a certificate lacks a full normal form. Otherwise the first two parts give a normalizable F A with P(A). The last two parts can be repeated, preserving the hypothesis while strictly decreasing the nonnegative integer L(F X). ∎

## How the hypothesis is discovered

The search enumerates short paths to candidate applications F A. It traces F X allowing all hypothetical moves initially, seeking a return to F with some operand Y after opening a lambda. For each width it finds paths from Y on fresh operands to possible conclusions. Each path records exactly which hypotheses it used.

Seed R with the indices used by the return path. For each i already in R add all the indices used to prove conclusion i about Y. Iterate to a fixed point. A missing path rejects this candidate. Finally check the base only for the indices in that fixed point. This computes the least set for the **chosen derivations**. Different paths can give different sets. The search is bounded and incomplete.

For the 42-bit pilot #356 the return uses index 0. Its proof at width three depends on index 1. The proof of 1 brings in 2, and the proof of 2 uses 1. The result is **width three with only indices 0, 1 and 2**. The third trailing operand needs a place on the spine, yet its own normalization need never be assumed. The counterexample in note 15 still rules out width two for that successor even if all three facts available there are granted.

One new 43-bit example is

    0100011010000110000001111001011101001111010

Here the search finds width zero. Its sole hypothesis already closes under the successor. Thus the same proof language distinguishes two programs whose first steps look similar.

## Replay

    python3 survey.py full --term 010001101000011000000111100111001111000110
    python3 survey.py full --term 0100011010000110000001111001011101001111010
    python3 -m unittest test_survey.Search.test_no_case_list

In a path, −1 contracts at the head, −2 opens a lambda, −3 contracts in the final operand, 0 through 9 select a rigid argument, and 10+i invokes hypothesis i. The checker replays the paths without enumerating alternatives. The default search tries widths through four. The theorem above is a mathematical justification of the checker, without proof-assistant formalization.
