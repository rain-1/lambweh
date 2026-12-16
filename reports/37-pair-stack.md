# A stack that pays for its next traversal

*Lambweh note 37 · 16 December 2026 · Full beta normalization*

The first [shared holdout](../results/joint43-open.txt) is
`0100011010000101100000000110010111101011010`. It reaches weak head in **12 beta steps** and has **no full beta-normal form**. Unlike the [composition case](36-packing.md), a variable does reach the head. Its first argument carries the next round.

## Statement

Write applications left-associatively. Assume closed F and H realize these two laws by positive finite head reductions on arbitrary symbolic arguments.

    F x     →* x H x
    H a b c →* c (a c b)

Set T₀ = F and Tᵢ₊₁ = H Tᵢ H. Use [m] for a list of m pairs H B₁, …, H Bₘ. Each B is an arbitrary term and may change from one occurrence of the notation to another. Let v be a rigid variable, free in the current goal, and R any remaining arguments.

**Claim.** Whenever m ≥ n ≥ 1, the following term has no full beta-normal form.

    F Tₙ [m] v R

We follow ordinary normal order. We may descend under a leading lambda. Upon reaching a rigid head, we may select the first argument, since it has to be normalized first. If a normal form existed, a sequence of such selections and head contractions could contain only finitely many contractions, by normal-order normalization. No hypothesis on the normalization of B or R is needed.

## The traversal

First observe the following calculation for any A, any k ≥ 1 and arbitrary Bᵢ.

    H A B₀ H B₁ H ... H Bₖ v R
      →* v (A H B₀ H B₁ ... H Bₖ₋₁ v Bₖ) R

Each H in the third argument position moves to the front and appends H and the preceding B to the accumulator A. The final third argument v moves to the front in the same way. Select the first argument of v. The old suffix R drops out.

Start the round with F Tₙ [m] v R →* Tₙ H Tₙ [m] v R. At stage j, for 0 ≤ j < n, the shape is

    Tₙ₋ⱼ H^(2j+1) Tₙ [m−j] v Rⱼ

where H^r means r consecutive arguments. Expand Tₙ₋ⱼ as H Tₙ₋ⱼ₋₁ H. In the calculation above the B list consists of j+1 copies of H, then Tₙ, then the m−j payloads. At least one payload remains. Thus the selected argument has precisely the next stage's shape, with two more leading H arguments and one fewer pair. Its suffix after v consists of the last payload. After n such descents we have

    F H^(2n+1) Tₙ [m−n] v Rₙ.

## Restoring the pairs

Put U = Tₙ and Lⱼ = H^(2j+1) U H, now with the first H as operator. A block of 2j+3 consecutive H terms followed by U reduces to U Lⱼ. Indeed each internal use of the H law consumes two H terms from the pending list and adds two to the accumulator, until U takes control.

The first law replaces F H by H H H. Thus the head and leading H terms become 2n+3 copies of H. The block calculation gives U Lₙ. Keep the suffix implicit. For j ≥ 1,

    U Lⱼ = H Tₙ₋₁ H Lⱼ
          →* Lⱼ (Tₙ₋₁ Lⱼ H)
          →* U Lⱼ₋₁ H (Tₙ₋₁ Lⱼ H).

Each pass puts one pair back. After n passes L₀ = H U H = Tₙ₊₁, so we have Tₙ Tₙ₊₁ [m] v Rₙ.

## Earning the next traversal

For i ≥ 1 put V = Tₙ₊₁ and W = Tᵢ₋₁ V H. Two applications of the H law give

    Tᵢ V →* V W →* W (Tₙ W H) = Tᵢ₋₁ V H (Tₙ W H).

Each pass gains one more pair. After n passes the result is

    F Tₙ₊₁ [m+n] v Rₙ.

Since m+n ≥ n+1, the next traversal is funded. Each round performs genuine beta contractions on necessary work, contradicting finite normalization.

## Entry and scope

For the input above take F = λx.x H x and H = λa b c.c (a c b). [pair_stack.py](../pair_stack.py) traces a bounded prefix, opening lambdas and selecting the first argument at rigid heads. At transition 91 it finds **n = m = 3**. This transition count includes descents. It checks the F law in one beta step and the H law in three. It checks the rigid marker, the syntactic tower, the individual pair heads and the inequality. The implementation replays these finite conditions. The induction above requires mathematical review.

Run `python3 ctl43.py` to replay the [certificate](../results/ctl43.json.gz). Run `python3 -m unittest test_ctl.StackTests.test_pair_rounds` to check one traversal by direct beta reduction for 1 ≤ n ≤ 5 at m = n and m = n+2, and to check rejection of insufficient reserves and a nonrigid marker. The theorem makes no prediction when m < n, and supplies no weak-head divergence verdict.
