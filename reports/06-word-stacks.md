# Three stack inductions at 40 bits

*16 December 2026 · Lambweh note 6*

Three of the last six 40-bit cases diverge. Each starts with D F → F F, where D = λx.x x. All reductions below are call-by-name head steps unless an internal contraction is explicitly allowed.

Write U ≻ V if, whenever U has finite head cost, V has strictly smaller finite head cost. We can establish this by spending at least one head step, dropping trailing arguments and optionally contracting internal beta redexes. The cost lemma is given in [note 4](04-replacing-a-stack.md). An infinite descending chain proves divergence.

Write K x = λz.x, choosing z fresh.

## 1. Turning argument order into parity

    0100011010000101100000010111101011000110
    F x → x (G x) (K x)
    G x y z →² x z y

Use T₀ = F and Tₙ₊₁ = G Tₙ. These G expressions denote the actual lambda with its parameter filled in. Tₙ y z reduces to F y z for even n and F z y for odd n.

F Tₙ steps to Tₙ Tₙ₊₁ (K Tₙ). At even n the forced prefix is F Tₙ₊₁. At odd n we reach F (K Tₙ) Tₙ₊₁, then Tₙ (K (K Tₙ)) Tₙ₊₁. The second swap puts Tₙ₊₁ first again. In both cases F Tₙ ≻ F Tₙ₊₁.

## 2. Proving a new layer can erase itself

    0100011010000110000101011100011101000110
    F x → x (G x)
    G x y → x (K x) y (K y)

Again take T₀ = F, Tₙ₊₁ = G Tₙ. Two claims support each other.

* Tₙ y reaches F y with n trailing copies of K y.
* Tₙ (K Tₙ) reaches Tₙ.

For n = 0 the first is immediate and the second follows by unfolding F. The second at n gives the first at n+1 by unfolding G. To recover the second from the first at any fixed n, show

    Tₙ (Kʲ Tₙ) →* Tₙ       for 1 ≤ j ≤ n+1.

Use the first claim. The F contraction removes one K layer, and j−1 more arguments remove the rest. There are n+1−j copies of Kʲ⁺¹ Tₙ left on the stack. At j = n+1 none remain. Descending induction on j removes the copies one at a time. This proves the second claim at j = 1.

Finally F Tₙ → Tₙ Tₙ₊₁, which exposes F Tₙ₊₁ with extra arguments. The finite calculations establish an infinite descent.

## 3. A word that grows faster than its suffix can be erased

    0100011010000110000111001110000111000110
    F x → x (G x)
    G x y → x (x (P y))
    P y z → y (K z)

Here a single counter obscures the invariant. Let a block of height a ≥ 0 act on a term B by

    Lₐ[B] = F (Pᵃ B).

A word of blocks acts by composition, with the rightmost block innermost. Two elementary reductions do the work.

    Lₐ[B] →+ B (Kᵃ (G (Pᵃ B)))
    Lₐ[K Z] →+ Z

The first follows by unrolling P. The second follows because K Z discards one argument. In particular every block forces its input. We can pass from a word applied to B to the forced prefix B, dropping all pending arguments. We can also erase one final block against a K wrapper.

The invariant is a pair (U,T). The current computation is U[T]. The word U has length l ≥ 1 and every height is at most l−1. For any fresh z, T z beta-reduces to U[U[P z]]. After F F → F (G F), take U = [0] and T = G F.

Let a be the height of the last block of U. Discard outer blocks by following their forced prefixes. Use the first reduction on the last block. We have spent positive head effort and reached

    T (Kᵃ T′),      T′ = G (Pᵃ T).

Expand the invariant for T. The word describing its action is two copies of U with the final height increased by one, since the input passes through one additional P. Erasing a final blocks against the K wrappers leaves a word U′ of length 2l−a. Thus U[T] ≻ U′[T′].

Why does the invariant renew? On any z,

    T′ z → (Pᵃ T) ((Pᵃ T) (P z)) →* T (Kᵃ (T (Kᵃ (P z)))).

We allow internal contractions here. The two occurrences of T with a wrapped argument each perform the same word cancellation. The result is U′[U′[P z]]. Meanwhile 2l−a ≥ l+1 and the new heights are at most l. Both bounds survive. The words grow indefinitely, so the original cost cannot be finite. ∎

## Replay and scope

[spine_rules.py](../spine_rules.py) checks the displayed local identities using distinct opaque symbols and verifies that the wrapper really discards its argument. The first two rules allow any syntactically recovered wrapper with the corresponding symbolic law. In the third, x may act r ≥ 2 times on P y, giving r copies of U and length r l−a. The same bound works. Each rule is a sufficient test. Failure to find these identities is inconclusive.

The witnesses appear under swap, self_layers and words in the final row of [the census](../results/bits.jsonl). Replay them with `python3 audit.py`. The checker verifies the symbolic hypotheses. The inductions above are mathematical proofs, not proof-assistant derivations.
