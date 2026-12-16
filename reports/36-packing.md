# The first pair survives exponentially many regroupings

*Lambweh note 36 · 16 December 2026 · Full beta normalization*

The third [shared holdout](../results/joint43-open.txt) is
`0100011010000110010110000000011110011101010`. Write applications left-associatively.

    H a b c = a (b c)
    F x     = x (x H x)
    input   = (λx.x x) F

It reaches weak head in **11 beta steps**. It has **no full beta-normal form**. In fact, even following the head under leading lambdas never reaches a variable.

## Two laws suffice

Let F and H be any closed terms satisfying the following by positive finite head reductions with distinct symbolic arguments.

    F x             →* x (x H x)
    F H a b c d e   →* a b (c d e)

Define T₀ = F and Tₙ₊₁ = Tₙ H Tₙ. For every n ≥ 0 and every finite list of additional arguments, **F Tₙ followed by those arguments has no head normal form**. Any finite head prefix leading there gives the same conclusion.

For the displayed input the first law takes one step. The second takes thirteen. Here is the calculation, grouping the three contractions of H together.

    F H a b c d e
    → H (H H H) a b c d e
    →* H H H (a b) c d e
    →* H (H (a b)) c d e
    →* H (a b) (c d) e
    →* a b (c d e)

The right side preserves the first two slots exactly. This detail is what makes the induction work.

## Following the head

Imagine an inexhaustible supply of distinct fresh variables after the actual arguments. Only fetch the next one when a lambda has no argument. This amounts to descending under that lambda, with its bound variable renamed to the fresh symbol. A variable at the head ends the procedure regardless of pending arguments. Every finite head-normalizing run is therefore reproduced with this convention. By the normal-order theorem, an infinite such run excludes a full normal form.

Number the slots of a tail from zero. At even positions allow trees E and at odd positions leave the original single arguments o untouched. Trees are built from even-slot leaves by the grammar

    E ::= even leaf | (E o E)

Here (E o E) is the lambda term ((E o) E). The ordered leaves, including the intervening odd arguments, must spell the original list. In particular, a composite first tree unrolls along its left spine as

    first_leaf  first_odd  E  o  E  ...  o  E

The first odd argument is still a single argument. A general binary tree on the same leaves need not have this property.

**Lemma.** For n ≥ 1, Tₙ X followed by an arbitrary padded list L reaches F X followed by a regrouping of L of this kind. Its first tree is composite. The number of uses of the second law is exactly 2ⁿ − 1.

For n = 1 we have F H F X a b c … →* F X (a b c) … . This is one legal grouping.

Suppose the lemma holds for n. Start with Tₙ₊₁ X L = Tₙ H Tₙ X L. Apply the lemma with distinguished argument H and tail beginning Tₙ, X. The result is

    F H A b C d E ...

where A is composite. Using the second law gives A b (C d E) … . Unroll A. Its first two slots are exactly Tₙ and X. After removing them the rest of A's spine begins and ends with an even tree. Appending b, (C d E) and the remaining tail therefore gives a legal alternating list for the original L.

Apply the lemma once more, this time to Tₙ X with this new tail. A regrouping of a regrouping is legal by substitution of even trees for even leaves. The first tree is composite. The number of uses satisfies pₙ₊₁ = 2pₙ + 1, as claimed.

**Conclusion.** The first law takes F Tₙ to Tₙ Tₙ₊₁. For n ≥ 1 the lemma takes this to F Tₙ₊₁ with a new tail. For n = 0 we already have F T₁. Every round is finite and includes a genuine contraction. The first law starts the next round without ever inspecting the tail. This proves the theorem.

## Discovery and limits

[packing.py](../packing.py) infers H from a trace on one fresh symbol, checks the five-argument law on five distinct symbols and peels the candidate Tₙ structurally. It accepts after one prefix contraction with n = 0. The checker repeats those finite tests. The lemma above supplies the infinite part. The procedure only concludes failure of full normalization. Its trace bounds can miss other presentations of the same laws.

Run `python3 ctl43.py` to replay the [stored result](../results/ctl43.csv) or `python3 -m unittest test_ctl.StackTests.test_packing_rounds` to check the count and protected pair by direct beta reduction through n = 4. These finite checks are regression tests for the induction.
