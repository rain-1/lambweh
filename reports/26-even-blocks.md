# The two halters among the last 35

*Lambweh note 26 · Full beta normalization, hence weak-head halting*

Both inputs reach F F in one call-by-name contraction. Both admit finite reductions to full normal forms. The proofs use a counter that decreases **while the numbers being computed get larger**.

    0100011010000101100000011100111010000110110
    0100011010000110000101100000011100111010110

Write Cₙ = λf x.fⁿ x, with superscript on a function denoting iteration. Use brackets for a list of operands appended to a spine. Thus Z [D]ʳ means Z applied to r copies of D, while Dʳ Z is iteration on Z. Write Lᵣ = D [D]ʳ⁻¹. In particular L₁ = D. A nonempty left spine of positive Church numerals reduces to another by

    Cₐ Cᵦ →β* C_(b^a).

If all are even then the resulting numeral is even. All reductions below can use internal beta contractions. Finding any finite normalization proves termination by standardization. No step count is inferred from the shortened derivation.

## First input · removing a pair of pushers

Put D = C₂ and assume

    F x →⁺ x D Q(x)         Q(x) y →⁺ y x.

Let A = F D. Since D D reduces to C₄, A reduces to P = λz.z [D]⁴. Now

    F F →* D D Q(D) Q(F)
        →* Q(F) [D]⁴
        →* D F D D D
        →* F A D D
        →* A D Q(A) D D
        →* L₅ Q(A) D D
        →* D [A]ᵐ D.

Here L₅ represents m = 2^65536. Its predecessors represent 2, 4, 16 and 65536. Even the length of this single intermediate argument list makes literal execution unattractive.

**Pair lemma.** If Lᵣ represents t, then

    Lᵣ A A →* Aᵗ A →* A [D]^(4t) →* L_(4t+4).

The first step uses Church iteration, the second the action of the pusher P, the third its action on the first D. In particular the answer is another nonempty left spine made of D. Use the lemma m/2 times. Each use may make the next t much larger, but removes two pending A operands. The single final D is harmless. This proves full normalization.

## Second input · an alternating list

More generally take any even k ≥ 2, D = Cₖ and

    F x →⁺ x T(x)           T(x) y →⁺ y D x.

Put c = k^k. The opening calculation is

    F F →* F T(F) →* T(F) T(T(F)) →* T(T(F)) D F
        →* D D T(F) F →* F [D F]ᶜ.

Every T(F) appends first D then F. Also F D reduces to λz.z [D]^(2k). The first D F pair therefore gives

    F D F →* F [D]^(2k) →* L_(4k−1).

We have a positive even numeral followed by c−1 pairs D F.

**Two iterations of F preserve even numerals.** For N = Cₙ with n positive and even, put P = λz.z [D N]ⁿ. Then F N →* P. The two letters in a pair can be different. Calculate

    F P →* P T(P)
        →* T(P) D N [D N]^(n−1)
        →* D D P N [D N]^(n−1)
        →* Pᶜ N [D N]^(n−1)
        →* N [D N]^(nc+n−1).

This is a nonempty spine of even numerals. Thus if an even numeral Cₜ faces the next two operands F D, it becomes Fᵗ D and reduces again to a positive even numeral by t/2 uses of the lemma.

Absorb the first remaining D into the numeral. Each F D pair now removes two operands, with an even numeral left in control. The last operand F yields λz.Fᵗ z. Starting from a rigid variable z, each iteration appends T to a rigid spine in the form U T(U). If U is a normalizable rigid spine, T(U) normalizes under its binder to λy.y D U′ with U′ normal. Thus every finite iterate normalizes, including the last one. This finishes the second proof.

## Automation and limits

[block_halt.py](../block_halt.py) extracts the laws with opaque symbols, checks the positive literal numeral and its parity, and requires the complete initial application. Extra operands are forbidden because a normalizing function can diverge when applied. The first proof currently requires k = 2. The second accepts arbitrarily large even literals. Odd k is outside that test.

    python3 survey.py head --term 0100011010000101100000011100111010000110110
    python3 survey.py full --term 0100011010000110000101100000011100111010110
    python3 -m unittest test_43.Frontier.test_parity

The tests exercise small rewrites including unequal D and N. The induction is mathematical. Neither program has been timed to completion here, and no ranking by halting time or normal-form size is asserted.
