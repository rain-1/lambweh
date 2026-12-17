# An infinite branch held in place by a variable

*Lambweh note 51 · A 44-bit term that halts in zero steps*

The first [original holdout](../results/frontier44.csv) is
`00010001101000010110000101110001100111010110`. It has a leading lambda. It halts at weak head immediately and **has no full beta-normal form**.

Open the lambda, calling its bound variable r. Write K t for λw.t with w fresh. One contraction in the body gives F F where

    F x     → x (H x) r
    H x y   → x (K y) (x y).

Every layer of the prospective normal form has a variable at the head. Following one of its arguments leads to the same problem with another H. The interesting issue is the eraser K. Why does the branch survive?

## Two cancellations and a rigid head

Call a term rigid if it reduces to a variable applied to zero or more arguments. A rigid term stays rigid when applied to anything. Say that t preserves rigidity if t u is rigid whenever u is rigid. In particular every rigid t preserves rigidity.

Define X₀ = F and Xᵢ₊₁ = H Xᵢ. For all i we have three facts.

1. Xᵢ (K (K t)) reduces to t for **arbitrary** t.
2. Xᵢ (K t) is rigid if t preserves rigidity.
3. Xᵢ preserves rigidity.

At zero, F (K (K t)) reduces to (K t) r and hence t. With one K the result is t r, rigid by hypothesis. With rigid input u the expression starts with u after one contraction.

Now suppose all three facts hold at i. Expand the next layer.

    Xᵢ₊₁ y → Xᵢ (K y) (Xᵢ y)

For the first fact take y = K (K t). The induction hypothesis turns the function into K t, which discards its argument and returns t. For the second take y = K t. The very same cancellation turns the function into t, and its argument Xᵢ (K t) is rigid by the second hypothesis. For the third take y rigid. Then y preserves rigidity, so Xᵢ (K y) is rigid by the second hypothesis. This proves all three together.

## Follow the surviving branch

If n ≥ 1 then for any extra arguments S,

    F Xₙ S → Xₙ Xₙ₊₁ r S.

For each i from n down to 1, use

    Xᵢ Xₙ₊₁ → Xᵢ₋₁ (K Xₙ₊₁) (Xᵢ₋₁ Xₙ₊₁).

The function on the right is rigid by facts 2 and 3. Reducing it to its variable head leaves the displayed argument in place. Even extra arguments on the outside cannot remove it. If the whole term had a normal form, confluence would force the displayed argument to have a **strictly smaller** normal form, as a proper subtree under the variable. Repeating the descent n times reaches X₀ Xₙ₊₁ = F Xₙ₊₁. This contradicts well-foundedness of finite tree size. The initial F F reduces to F X₁ r, exactly the first case.

## The automatic rule

[rigid_branch.py](../rigid_branch.py) searches under a bounded head prefix for F F with arbitrary trailing arguments. It extracts H and the second operand of F from its action on a fresh x. The second operand may be any expression that reaches a rigid head independent of x, even if its own arguments depend on x. In the inner law the branch x y can carry additional arguments, since the descent allows an arbitrary trailing list at every stage.

The rule also permits any P in place of K y provided P z reduces to y for fresh z. To read the proof at this generality replace K t by any constant function s satisfying s z →* t universally. In fact 1 the input returns such a constant function when applied. In fact 2 it directly returns t. In the induction step P adds one more constant function, so the same two applications return the original term. Thus the same proof works without testing whether P is a literal constant function.

    python3 -m unittest test_rigid_branch
    python3 advance44.py --discover

The test checks the cancellation directly at nine layers and exercises padded and invalid laws. The induction above proves the unbounded claim. This is a full-normalization rule only. It closes one of the five questions in [note 50](50-complete-head44.md), leaving four.
