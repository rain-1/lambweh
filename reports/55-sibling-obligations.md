# Eighty-one copies of fourteen arguments

*Lambweh note 55 · Two exact reductions of the remaining full-normalization questions*

[Note 41](41-head-projection.md) exposed a head with fifteen arguments.
They looked strikingly similar. We can now prove a relationship between the
actual suspended terms. For this program and its three-argument relative,
one specified subproblem is necessary and sufficient for full normalization.
**Both subproblems remain open.**

## Two ways to eliminate siblings

Use ordinary beta reduction under lambdas, counting contractions.
After reaching a head normal form λx₁ … xₙ. xⱼ T₁ … Tₖ, a full normal
form exists exactly if every Tᵢ normalizes. This follows by confluence
and the fact that the head is a variable. Its arguments will never
meet each other in a redex. The same criterion applies recursively.

[The checker](../head_obligations.py) uses two consequences.

* While normalizing an argument, stop under a rigid head whenever a
  whole suspended child is identical to an earlier sibling. If every
  other branch finishes, those earlier siblings suffice. This is a
  triangular list of dependencies, so no cyclic assumption is needed.
* If a path through last children repeatedly exposes the same prefix of
  arguments, only that prefix and the exit at the end of the path are
  needed. If a child of the exit again exposes that prefix, the exit
  itself suffices. Necessity follows by following the same path down
  from the root.

The comparisons check the suspended lambda syntax **and the environment**.
Each rigid variable is numbered from the outermost binder, keeping the
numbering when descending into children. At every comparison with a root
sibling, its possible free variables are among the common outer binders.
Identical suspensions therefore denote identical terms up to renaming of
internal binders. Comparing just binder counts, arities or head variables
would be insufficient. A budget cut never counts as completion.

## Row 13

    01000110100001100110000111000000111100110110

The first 117 head contractions give seven binders and head x₅ with
arguments T₁, T₂, T₃. T₂ normalizes in 40 more contractions. Its normal
form has 75 variable occurrences and 61 binders. After four contractions
within T₃ the checker finishes every branch except for **two copies each
of T₁ and T₂**. Outside those copies it finds 11 variable occurrences
and seven binders. A second pass stopping only at T₁ takes 84 contractions
and finds 161 variable occurrences and 129 binders outside the two copies.

Thus **the program normalizes exactly if T₁ does**. If it does, writing
ν for the number of variable occurrences of the unshared normal form,

    ν(program) = 1 + ν(T₁) + 75 + 11 + 2ν(T₁) + 2·75
               = 237 + 3ν(T₁).

## Row 14

    01000110100001100110000111000000111100111010

After 1,002,616 head contractions the program has 129,098 binders
and head x₁. Put P = (T₁, …, T₁₄) and U₀ = T₁₅.
For each of the next **80** successive last children the checker obtains

    Uᵢ →* λ(new binders). x₁ T₁ … T₁₄ Uᵢ₊₁      (0 ≤ i < 80).

The suspended prefix P agrees at every step. The 80 exposures together
take 5,796 beta contractions and introduce 448 binders. Including the
original head gives **81 occurrences of the same prefix**.

Set E = U₈₀. Here the pattern ends. Eight further contractions expose
x₁₂₉₀₈₄ with eight arguments and no intervening binders. Call its second
argument V. Another 86 head contractions on V introduce nine binders and
expose x₁ with fifteen arguments. **Its first fourteen are exactly P.**

If E normalizes, so does V, hence every member of P. Reconstructing the
finite chain upward proves the whole program normalizes. Conversely the
whole program requires E along its last-child path. This gives the
equivalence without assuming either direction of the open verdict.
Conditionally,

    ν(program) = 81 · (1 + ν(T₁) + … + ν(T₁₄)) + ν(E).

This also illustrates why recurrence of a large prefix alone is weak
evidence of divergence. The last argument changes and the next head
eventually changes with it.

## Reproduction

    python3 -m unittest test_head_obligations
    python3 head_obligations.py \
        01000110100001100110000111000000111100110110 \
        01000110100001100110000111000000111100111010

The output gives two independent analyses. The list `remaining` uses
only earlier siblings. The `prefix` field records a successful last-child
reduction when there is one. These are reductions of the questions, so
neither changes the [census ledger](../results/open44.csv).
