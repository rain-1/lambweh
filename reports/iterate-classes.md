# Proving an iteration without knowing its length

*17 December 2026 · Automatic positive proofs at 45 and 46 bits*

For D = λf z.f (f z), H = λx.x D x and K = λa b.a, the two closed 45-bit inputs

    010001011010000011000010110000001110011101010
    (λx.x x K) H

    010100011010000101100000011100111010100000110
    (λx.x x) H K

both reach H H K. Both had resisted even weak-head classification. We can prove that each has a **full beta-normal form** with nine stored judgments. No search through the arithmetic of the final numeral is needed.

## One proof for every positive length

Write Cₙ = λf z.fⁿ z for n ≥ 1. Applying two such numerals gives Cₐ Cᵦ →* C_(b^a). Consequently H takes any positive numeral to a positive numeral. Also H K →* D. From

    H H K → H D H K →* D D D H K →* C₁₆ H K

we need only that 16 is positive. For every k ≥ 1, Hᵏ K enters the numerals on the first step and stays there. The argument works unchanged with any positive Church numeral in place of D. The new [prover](../iterate_classes.py) can find the invariant even when the exponent is available only through a sequence of previous inductions.

## The abstract evaluation rule

A value A names a class of terms up to beta conversion. Write A B ⊆ C when applying **any** member of A to **any** member of B gives a member of C. We use open terms with rigid free variables. A rigid normal form is a variable followed by zero or more normal arguments.

* N consists of the positive Church numerals. R consists of the rigid normal forms.
* A closure is a lambda body and a finite list of classes for its free variables. Its members substitute arbitrary representatives of the corresponding classes, avoiding capture. A constant closure over A has an unused binder and body in A.
* P(A) contains the terms λz.aᵏ z for a in A, k positive and z fresh. The same a is used throughout an iteration. A itself need not consist of normalizing terms.

The arithmetic rules are N N ⊆ N, N A ⊆ P(A) and N P(A) ⊆ P(A). The last follows by multiplying positive iteration lengths. A closure acts by evaluating its body in the extended environment. A constant closure returns its body class. Applying R to an argument known to normalize gives R.

For a positive iterate acting on X the checker establishes

    A X ⊆ Y         A Y ⊆ Y
    ───────────────────────
           P(A) X ⊆ Y

using completed earlier judgments for the two premises. Induction on the positive exponent proves the rule. The implementation first takes Y to be the result of the first premise. If this is a lambda class L and the next result is P(L), it may enlarge Y to P(L) and must prove A P(L) ⊆ P(L) separately. Indeed a lambda is beta-convertible to its first composition power by a beta step under the fresh binder. A rigid variable would fail this justification.

To prove full normalization, N and R suffice immediately. A constant closure requires a normalizable body. For a lambda class or positive iterate it suffices to prove a normalizable result after application to R. Each representative has a lambda reduct up to conversion. Apply that lambda to a genuinely fresh variable. The resulting body differs from the original body only by a fresh name, so its normalization proves normalization under the binder. Beta confluence transfers the result back to the input. On a closed term this also proves call-by-name weak-head convergence by standardization.

The argument is an induction on completed entries in the proof table, with an inner induction on the exponent for the displayed rule. There is no assumption that encountered cycles terminate. An unfinished dependency or an exceeded budget yields no certificate. Equal class labels may stand for different concrete terms. No equality of representatives is inferred from equality of labels.

## Why the timing of simplification matters

The search tries three policies in order. All require proof of every demanded output subtree.

1. **Lazy closure bodies.** Save a lambda with its captured environment. Only evaluate its body on application or when checking the normal form.
2. **Constant bodies.** When the binder is unused, evaluate its body immediately to a class and save just that class under the binder. This prevents irrelevant environments from accumulating.
3. **Early evaluation.** Under a lambda, also find maximal subterms independent of every intervening binder. Evaluate each in its captured environment and replace it by a reference to its abstract value. The checker accounts for the intervening de Bruijn levels when referring to this value.

The last transformation is sound by substitution. For any eventual choices of binder arguments, the removed subterm denotes a member of the computed class because none of those arguments occurs in it. The replacement allows arbitrary representatives of that class and hence includes the original choice. A successful universal proof on this larger set suffices.

For example, take the 46-bit term `0100010110101000000001111001111001110011101110`, which reaches F F F with F = λx y z.x (x (y (y x))). The z binder is unused. The second policy finishes in 187 judgments without an arithmetic induction. A separate example at 45 bits has F = λx y z.z (x (x (x y))). The z binder is essential, yet its entire operand is independent of z. Early evaluation finishes in 645 judgments. These counts measure work by this procedure. They do not measure normal-order execution time or shortest proof length.

## Frontier experiment

We reran the same search on every original term in the archived [45-bit](../results/open45.csv) and [46-bit](../results/open46.csv) full-normalization frontiers. The checker recomputes the derivation with the saved policy in both evaluation modes. It uses no candidate-specific rewrite rules or external hints.

| Exact bits | Initial open | New full halts | Of these, previously open at weak head | Full still open |
|---|---:|---:|---:|---:|
| 45 | 61 | 11 | 2 | [50](../results/remaining45.csv) |
| 46 | 162 | 42 | 27 | [120](../results/remaining46.csv) |

Of the 53 proofs, 42 invoke the positive-iteration rule. The rest use ordinary closure evaluation and numeral arithmetic. The three policies account for 45, 4 and 4 successes respectively. All 14 earlier unverified 46-bit normalization leads are included among the new proofs. The [ledger](../results/iterate-proofs.csv) records the original program, old weak-head status and search statistics. The remaining 170 inputs give 169 distinct reduced full goals. One is the open 44-bit goal under an unused binder.

The new results leave 32 weak-head inputs open at 45 bits and 77 at 46 bits when combined with the previous runs. Those totals include inputs already proved to lack full normal forms. The code here checks the frontier changes. Reproducing the initial population counts also requires the earlier census archives on goblin.

## Reproduction and limitations

    python3 -m unittest test_iterate_classes
    python3 advance_iterates.py --cross-check
    python3 survey.py full --term 010001011010000011000010110000001110011101010

The second command checks the initial CSV digests, searches the raw programs, replays both verdicts and compares all three derived CSV files. The optional cross-check also tries all 29,217 distinct final goals at 43 bits. On goblin it accepted 2,378 previously proved normalizers. It accepted none of the 26,757 negative or 24 formerly open goals, all of which are now known negative by [note 34](34-nonerasing.md).

This is a sufficient procedure. The proof statistics are replay instructions for the Python evaluator, whose implementation and mathematical rules require review. An independent small checker for explicit derivation trees could improve assurance. Neither a failed attempt nor a large exponent gives a divergence verdict. These results leave the 45-bit and 46-bit maximum scores open.
