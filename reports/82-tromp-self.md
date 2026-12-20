# A normalizing term that must survive self-application

*Lambweh note 82 · A necessary test for R and the 44-bit holdout*

Here is the test in **ordinary application**. Choose a rigid x. Use
full β-reduction under lambdas, no η.

    B f g x = f (g x)
    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))
    H = B S (λy.B S (B y))
    R = B S H

    P = B S (B x)          Y = H x = S P          U = S x

**Y normalizes. If R normalizes, so must Y Y.** In particular,
divergence of the closed term λx.(H x) (H x) would settle the full
44-bit holdout `01000110100001100110000111000000111100111010`.
Divergence of the further cut λx.(H x) (S x) would already suffice.
Both tests are open. Self-application in these statements is genuine
application, not composition.

## Proof

N(Y) follows from [the proof of N(H)](78-tromp-bound.md) by probing
on x. To see the new implication, temporarily return to the notation
of [note 81](81-tromp-transfer.md), where juxtaposition means
composition. There Y = [Z(J(P))] B. For any term u,

    Y⟨u⟩ = Z(J(P)) [u] = Z(J(P) u).

Since Z preserves and reflects N, testing Y on an argument is equivalent
to testing J(P) **composed with** that argument. The equivalent test
for R is

    J(P) O(Y,J(Y) X) = J(P) Y L(Y) L(Y) L(J(Y) X).

Associate the first two factors before fusing boxes. If this normalizes
then the factor J(P) Y must normalize by [nonerasure](34-nonerasing.md).
By the displayed law this is exactly N(Y⟨Y⟩). Restoring ordinary
application, replace just the P in the second S P by a new rigid name.
An infinite reduction after the cut would lift through substitution.
Identifying the new name with x changes no redex. Finally the original
program converts to A R in [note 77](77-tromp-size.md), so its
normalization requires N(R).

The factor implication goes one way. A positive proof of Y Y would
still leave the rest of the composition to check.

## The asymmetry of the two cuts

[The word prover](../tromp_words.py) checks the identity for Y Y
after compilation and proves three controls in separate arenas.

| Ordinary application | Completed nonempty states | Verdict |
|---|---:|---|
| U U | 15 | Normalizes |
| P P | 10,265 | Normalizes |
| U Y | 15,360 | Normalizes |
| Y U | — | Open |
| Y Y | — | Open |

The first and third rows cut both copies or only the operator in
(S P) (S P). The fourth cuts only the operand. P P is a separate
control. All the positive rows are full-normalization proofs. The
asymmetry is in the current **proof search**. A resource limit on Y U
does not show an asymmetry of mathematical verdicts.

    python3 tromp.py
    python3 tromp.py --search
    python3 -m unittest test_tromp

The optional search tries Y U, the equivalent factor test for Y Y,
and the entire note 81 test for R. All three reached the current
resource limit. None of the state counts measures minimum proof size.
