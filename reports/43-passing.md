# Pass the previous word through a box

*Lambweh note 43 · A three-call weak-head divergence proof at 44 bits*

The fourth row of the [joint frontier](../results/frontier44.csv) was the only remaining input with no weak-head decision but a proof of full non-normalization. The stronger verdict needs a new argument. An infinite computation under a returned lambda would leave the weak-head question unanswered.

    01000101101010000110000110000001111100111010
    (λx.x x x) F  →  F F F

For every closed F satisfying the three positive head reductions below, **F F F diverges at weak head**. They are tested with fresh rigid symbols. The displayed program takes 1, 1 and 2 contractions respectively.

    F x       →⁺ x (P x)
    P x y     →⁺ y [x]
    [x] y z   →⁺ x (y z)

P x and [x] stand for the actual expressions left by the preceding reductions. The proof only inspects them with the indicated number of arguments.

## Words and forcing

Use U⟨V⟩ for application, UV for composition and P(U) for one letter. A word acts from right to left. Thus [U]⟨V⟩ represents UV, since applying the result to z gives U⟨V⟨z⟩⟩. This convention only identifies actions on a further argument. It never removes a leading lambda to infer divergence. A concatenation of boxes D acts by prefixing its contents dD to the operand. Allow an empty word as an identity in equations.

Call a prefix *ready* if it forces its operand even with zero extra arguments. Use the sufficient test from [note 25](25-composition.md). Both F and P(U) have requirement zero and gain one, because each passes control to its operand with one argument. A box adds one to the requirement of its contents and preserves their gain. Composition adds gains and has requirement

    r(UV) = max(r(U), r(V) − gain(U)).

A zero requirement proves readiness by induction. Once U has passed control to V, its gain is available to meet V's requirement. For a box, the second operand is passed through to the first. Every nonempty word has gain at least one. Ready words are closed under concatenation.

In the following calculations, passing a ready prefix means following head steps until the operand is forced, retaining all resulting stack entries. We may ignore their values because the following calculation works with any extra stack. When a word is calculated inside an operand, the symbolic actions follow by beta reduction when demanded. Equivalently, regard a composition as a delayed action on a fresh argument and only use its equation when applied. Each use of F at the head takes at least one contraction.

## The predecessor relation

Consider a forced F⟨W⟩. Decompose W, its stripped suffix S, and an earlier word A as follows. The three suffixes D, E and H contain only boxes.

    W = U F D,       dD = S
    S = T P(A) E,    dE = V
    A = L F H,       dH = R

Require U, S, T, V, L, R, W and A to be ready. In particular, the last non-box letter of S **carries the preceding word**. Define

    X = S P(W),      Y = S X [A].

1. F⟨W⟩ expands to W⟨P(W)⟩. Pass U and strip D. This forces F⟨X⟩.
2. F⟨X⟩ expands to X⟨P(X)⟩. The last letter P(W) passes [W] to P(X), producing W [X]. Hence we have S⟨W [X]⟩. Strip E and use P(A) to obtain T⟨(V W [X])⟨[A]⟩⟩. The last box acts to give X [A]. Pass T V U and strip D. This forces F⟨Y⟩.
3. F⟨Y⟩ expands to Y⟨P(Y)⟩. Since Y = S S P(W) [A], the box gives A P(Y), which P(W) applies to [W]. Now P(Y)⟨[W]⟩ gives W [Y]. The result is (S S A)⟨W [Y]⟩. Pass S S L and strip H. We have forced F⟨R W [Y]⟩.

Consequently the next configuration is

    W′ = R W [Y],     S′ = S Y = S S S P(W) [A],     A′ = W.

This is why the induction needs a predecessor. The last P in S′ now carries W, and its following box contains A. The new U, T, V, L and R are R U, S S S, A, U and S respectively. All are ready. X is ready. In Y the gain of S X covers the box around A. In W′ the gain of W covers the box around Y. Thus W′ and S′ are ready too. The invariant repeats after three forced calls. No finite head reduction can contain all of them.

## Getting in

Let C = P(F) F and J = P(C) [F]. For any Z the laws give

    F⟨P(Z)⟩ →⁺ P(Z)⟨P(P(Z))⟩ →⁺ P(P(Z))⟨[Z]⟩ →⁺ [Z]⟨[P(Z)]⟩.

Taking Z = F and applying the result to F shows that F F F reaches F⟨C⟩. This expands to P(F)⟨F⟨P(C)⟩⟩, hence F⟨P(C)⟩⟨[F]⟩. Use the same equation with Z = C to obtain C⟨J⟩. This forces F⟨J⟩ with [F] pending. Expanding it gives P(C)⟨F P(J)⟩ where the inner juxtaposition is composition. It passes [C] to that word, forcing F⟨C [J]⟩.

Now W = C [J], S = J and A = C. The gains in the order of the eight readiness tests are 1, 2, 0, 1, 1, 0, 4 and 2. All requirements are zero.

## Automatic check and census

[The prover](../passing.py) searches for the laws and evaluates words with a finite budget. It checks the invariant only at calls reached through ready prefixes. Building a word in an arbitrary operand cannot trigger a verdict. Neither the starting program nor the three-call entry sequence is stored in the recognizer. A failed search gives no decision.

    python3 survey.py head --term 01000101101010000110000110000001111100111010
    python3 -m unittest test_advance44
    python3 advance44.py --discover

The 19 symbolic letter actions to the witness are a measure of the search, not a beta count. The tests also compare six rounds of the recurrence with direct symbolic evaluation. The [updated packet](../results/advance44.json) adds just one weak-head verdict to [note 42](42-three-layers.md). The earlier full verdict stands.

| Exactly 44 bits | Yes | Proved no | Open |
|---|---:|---:|---:|
| Reaches weak head | 1,571,466,838 | 1,864,908 | 6 |
| Has a beta-normal form | 1,567,074,166 | 6,257,574 | 12 |

All six weak-head questions are among the [twelve remaining full questions](../results/open44.csv).
