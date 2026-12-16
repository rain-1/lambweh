# A proposed value for BBλ(42)

*Lambweh note 14 · 16 December 2026 · Full beta-normal forms*

**Claim.** Among closed BLC terms of exactly 42 bits the unique largest beta-normal form comes from

    000100010110101000010110000001110011101010
    λu.(λx.x x x) (λx.x (λf z.f (f z)) x).

This is the 40-bit champion with one unused outer binder, the lower bound already given on [BusyBeaverWiki](https://wiki.bbchallenge.org/wiki/Lambda_Calculus). The proposed contribution is the matching upper bound. The [40-bit program](07-church.md) is credited on the wiki to mxdys and racheline. We claim no priority over other work on the problem.

Here are integer recurrences giving the value without expanding it.

    a₀ = 2                aᵢ₊₁ = aᵢ ^ (2 ^ aᵢ)
    k₀ = 1                kⱼ₊₁ = kⱼ · a[kⱼ]

    BBλ(42) = 22 · 2^(k₁₆) − 16 = BBλ(40) + 2.

The equality to the 40-bit record uses the published identification of that record. The proposal at 42 depends on the exhaustive calculation in [note 11](11-census.md) and the proofs in [note 12](12-stacks.md) and [note 13](13-descent.md). It is a computer-assisted argument for review. In particular, a successful program run alone does not establish the paper lemmas.

## Computing the winner

Write Cₙ = λf z.fⁿ z for positive Church numerals, S = C₂ and H = λx.x S x. Positive numerals satisfy Cₘ Cₙ →* C_(n^m). This follows by iterating Cₙ on a fresh function. Every application of Cₙ multiplies the current iteration count by n.

Set E₀ = H and Eⱼ₊₁ = H Eⱼ. The unwrapped champion reaches

    H H H →* (S S S) H H →* C₁₆ H H →* E₁₆.

On a numeral n, H yields n^(2^n). Consequently H iterated i times on S yields the numeral aᵢ. We show that Eⱼ applied to any argument z reduces to H iterated kⱼ times on z. The base is immediate. For the step,

    Eⱼ₊₁ → (Eⱼ S) Eⱼ →* C_(a[kⱼ]) Eⱼ.

This iterates Eⱼ exactly a[kⱼ] times, hence the multiplication in the recurrence. Each positive level itself reduces to a lambda with that iteration as its body. For a fresh z, write T₀ = z and Tᵢ₊₁ = Tᵢ S Tᵢ. These are normal forms headed by z. Their unshared lengths satisfy

    s₀ = 2        sᵢ₊₁ = 2sᵢ + 20        sᵢ = 22 · 2^i − 20.

The increment is the 16 bits of S and two applications. Add two bits for the binder over z, then two for the outer binder over u. This proves the formula. The extra binder changes no indices of the closed inner term. There is no eta contraction in this count.

## The other two very large iterations

The [rank checker](../nf_powers.py) recognizes exactly three 40-bit templates. The replay checks that each has just one preimage at the last pass, its literal wrapping by an extra lambda.

* The second template (λx.x (x x)) H reaches H (H H) = E₂. Its wrapped length is 22 · 2^(k₂) − 16. All kⱼ increase strictly.
* Write J = λx.x (x S) x. The third template (λx.x x) J reaches J J. Put N = J S, a numeral of value n = 65,536 since S (S S) S represents 2^16. Then J J reduces to (N (N S) N) J. The numeral multiplying J has value m = n^((2^n)^n). For a fresh z the iteration z ↦ z (z S) z, interpreted as syntax substitution, gives the length recurrence t₀ = 2 and tᵢ₊₁ = 3tᵢ + 22. Thus the wrapped output has length 13 · 3^m − 7. The closed argument of every iteration is S, and the evolving head is always rigid.

These comparisons only require very rough upper bounds. Let P₀ = 2, Pₕ₊₁ = 2^Pₕ. If 1 ≤ b,c ≤ Pₕ, then b^c ≤ Pₕ₊₂ since Pₕ log₂ Pₕ ≤ 2^Pₕ. The latter follows directly for the first few powers and from x² ≤ 2^x for integers x ≥ 4. We have n = P₃ and 2^n = P₄, hence m ≤ P₈. The wrapped J length is below P₁₁.

## Two versions of Church arithmetic

The rule `powers` accounts for 31 distinct goals. [The symbolic evaluator](../nf_powers.py) represents a positive numeral by an exact small integer or by a tower-height upper bound. In an application of two tagged numerals the preceding inequality increases the larger height by at most two. A small numeral in operator position can also be expanded on a nonnumeral. Ordinary beta contractions proceed elsewhere. Tagged atoms are closed and unaffected by shifting and substitution. The inductive interpretation of each tag is that its occurrence stands for a particular numeral within the bound. A successful final tag proves normalization even when the entire numeral is too large to build. The greatest height returned was 16. A numeral n has length 5n + 6.

The other two goals, `expanded_two`, have right operand

    L = λf z.f (λw.f z w).

Here it would be wrong to delete the extra lambda for a size calculation. Set e(t) = λw.t w with w fresh. Define B₁(f,z) = f z, Bᵣ₊₁(f,z) = f (e(Bᵣ(f,z))), and Lᵣ = λf z.Bᵣ(f,z). Thus L = L₂.

**Lemma.** Lₘ Lₙ reduces to L_(n^m), for m,n ≥ 1. To prove it, apply the outer binder. We must simplify λf.Bₘ(Lₙ,f). For m = 1 its body reduces to λz.Bₙ(f,z). At the next step Lₙ acts on the eta expansion of that lambda. An eta expansion of a syntactic lambda reduces back to it by beta contraction under the new binder. Applying the function λz.Bᵣ(f,z) in each of n positions concatenates n blocks of r copies of f. Each seam already contains exactly one e from the outer Bₙ. The result has nr copies of f with e exactly between successive copies. This proves the induction. ∎

The inputs substitute L into x x x x and x (x x) x. Both give L₆₅₅₃₆. In these normal forms each additional layer adds one application, one lambda, a variable and an application to the new variable, with de Bruijn indices bounded by n+1. Even a quadratic size bound suffices. This family illustrates why a calculation of the normal form can share the arithmetic of Church numerals while retaining different output syntax.

## Closing the upper bound

The remaining completed normalizations in the final pass were 17 shared-tree calculations, independently compared to closure evaluation, and 1,173 [affine counts](10-bblambda.md) using outward rounding. All wrapped sizes in those two groups have fewer than 10^100 decimal digits, or are directly bounded by 10^100 bits. In particular even 10^(10^100) is below P₅. The census checks the numerical bounds, not a guessed growth rate. The first two passes never exceed 7,784 bits.

By [note 11](11-census.md), the ordinary final-pass bounds need at most a factor of 44 after adding 42. This puts even the height-16 numeral group below P₁₇. On the other hand a₂ = 2^262144 > P₄, and aᵢ₊₁ ≥ 2^aᵢ. Hence a₁₆ > P₁₈, and k₂ = 16 a₁₆. The E₂ term alone beats all the other bounded groups and the J term. The E₁₆ term strictly exceeds E₂. Since the other inputs are proved to have no normal form, this gives the proposed maximum and uniqueness.

## Audit route

Run `./replay42.sh --csv ledger.csv` on goblin and compare the result to [the archived ledger](../results/frontier42.csv). The full enumeration and second pass are computational checks. The third pass replays all 14,634 distinct goals. The proof rules `family`, `stack` and `rank` need the mathematical arguments here and in notes 12–13. They match inputs and check selected reductions. The fixed rule schemas, finite model soundness and implementation also remain part of the trust assumptions.

An independent review should start with the eight hand arguments for the last pilot cases, especially #164 and #356, and with the treatment of open terms in the two finite analyses. A separate enumeration and a small proof-assistant checker for these rules would substantially strengthen this evidence.
