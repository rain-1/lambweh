# Doubling the number of arguments a layer can eat

*Lambweh note 17 · 16 December 2026 · Weak-head call-by-name*

Consider this 43-bit input.

    0100010110100010000110000111001011100011010

After one contraction it has a prefix F F. The following laws suffice to prove divergence. Application associates to the left. B and C are term contexts, and letters x,y,z are opaque.

    F x       →⁺ x B(x)
    B(x) y    →⁺ x (x (C(y)) y)
    C(y) z    →⁺ y

The last context can be as simple as λu.y. The search extracts B and C by head-reducing on arbitrary symbols and checking these equations. It allows multiple occurrences of a hole.

Write X₀ = F, Xᵢ₊₁ = B(Xᵢ). Let H(t) count remaining head contractions when finite. A paid head contraction strictly decreases H. Internal beta reduction and removal of trailing arguments cannot increase finite H, by [note 4](04-replacing-a-stack.md). We will say a term forces a second term when finite H for the first implies finite H for the second with no increase.

## A sharp threshold

**Lemma.** Put M = 2ⁱ. For j ≥ M, Xᵢ (Cʲ y) beta-reduces to Cʲ⁻ᴹ y. For 0 ≤ j < M, it forces y.

For i = 0 use F x →⁺ x B(x) and the last displayed law. For the induction step consider

    Xᵢ₊₁ (Cʲ y) →⁺ Xᵢ (Xᵢ (Cʲ⁺¹ y) (Cʲ y)).

If j ≥ M, the inner application to Cʲ⁺¹ y reduces to Cʲ⁺¹⁻ᴹ y. The extra operand removes one further C. This leaves Xᵢ (Cʲ⁻ᴹ y), so the induction hypothesis supplies both claims in this range.

If j < M the outer Xᵢ forces its operand by the j = 0 instance at level i. When j+1 < M, drop the trailing argument and apply the smaller forcing claim. When j+1 = M, the inner calculation instead gives y (Cʲ y), which forces y. This proves the induction. ∎

The boundary matters. In the upper range a remaining outer C can hide an arbitrary divergent y under a lambda.

## An infinite descent with two indices and a counter

**Theorem.** Every member of the following set diverges at weak head, even with arbitrary extra arguments.

    Xᵢ (Cʲ Xₘ)      0 ≤ i ≤ m,     0 ≤ j < 2ⁱ.

Assume some member halts and choose one of least H. If i = 0 then j = 0. The next prefix is Xₘ Xₘ₊₁, another member after positive progress.

Otherwise put k = i−1 and M = 2ᵏ. Pay the head steps to unfold B. For j ≥ M, the inner calculation from the lemma leaves Xₖ (Cʲ⁻ᴹ Xₘ). For j+1 < M, strictness of the outer Xₖ and dropping an operand force Xₖ (Cʲ⁺¹ Xₘ). At exactly j+1 = M the forced operand reduces to Xₘ (Cʲ Xₘ), which belongs to the set because j < 2ᵐ. Every case yields a member of strictly smaller H. ∎

The program starts with i = m = j = 0. A growing stack alone would supply no such proof. What matters here is the relation between the stack and the amount the next layer can remove.

## Two simpler laws

The prover also checks the following alternatives to the middle law.

    unit      B(x) y →⁺ x (x (C(y)))
    relay     B(x) y →⁺ x (C(y)) (x y)

For either law, Xᵢ (C(y)) reduces to y by induction. At the successor substitute C(y) for the operand. In the first case the inner application gives C(y) and the outer one gives y. In the second the operator gives C(y) which discards its operand.

Consequently under the first law Xᵢ₊₁ y reduces to Xᵢ y. Under the second it reduces to y (Xᵢ y), so every Xᵢ is strict on its first argument, including X₀. Thus Xᵢ₊₁ Xₘ forces Xᵢ Xₘ after paid progress in either case. At zero F Xₘ reaches Xₘ Xₘ₊₁. Minimum finite H among all pairs again gives a contradiction.

## Synchronized cancellation

A separate rule in [indexed.py](../indexed.py) handles, for example,

    0100010110001010000001010111010000110110110

Here the search extracts a context C satisfying C(x) C(y) →⁺ x y. It must exhibit a finite round from F with two marked operands back to F with one more C around each operand. It may keep a fixed extra layer on one side. A mark denotes Cⁿ applied to the corresponding closed seed. Beta steps treat marks as opaque. When any two marks meet as operator and first argument, the search may replace both by their seeds. This shortcut is valid for every n by n repetitions of the cancellation law, including zero repetitions at n = 0. Marks remaining elsewhere still have their original depth. The search requires an ordinary head contraction somewhere in the round, so the round makes strict progress even at n = 0. Instantiating at n = 0,1,… proves divergence.

## What is checked

    python3 survey.py head --term 0100010110100010000110000111001011100011010
    python3 -m unittest test_survey.Search.test_indexed

The certificate records the law and finite trace lengths. Replay regenerates the symbolic traces. In head mode the entry path uses only head steps and discarding a suffix. In full mode it may additionally enter an unapplied lambda or a required operand of a rigid head. Divergence of such a subproblem excludes a full normal form of the input. Only the head entry path establishes weak-head divergence of the input. The induction arguments are on paper. A failed bounded trace search is inconclusive.
