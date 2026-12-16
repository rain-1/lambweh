# Finding a smaller copy of the question

*Lambweh note 24 · Weak-head call-by-name*

The most useful discovery here was an induction that starts **partway through a symbolic trace**. Starting at the outermost call can hide a period of two. The [forwarding search](../forwarding.py) also checks three simpler ways a call can reappear.

We write u forces v if finite head cost for u implies finite head cost no smaller than that for v. Internal beta contractions and removal of a trailing argument list are safe by [note 4](04-replacing-a-stack.md). Each infinite descent below includes a paid head step per round. K x means λu.x with u fresh. Start with F F as a head prefix.

## Searching for a translated stack

Infer the law F x →⁺ x B(x) S(x) by tracing on a fresh variable. S denotes a possibly empty list of side arguments. Let T₀ = F and Tₙ₊₁ = B(Tₙ). A sufficient statement is

    R(n) = Tₙ y S(Tₙ)    forces    F y     for arbitrary y.

Indeed F Tₙ reaches R(n) with y = Tₙ₊₁. To discover the induction, represent Tₙ₋ᵢ by an atom labelled i. Unfold an atom at the head to B applied as a context to the next atom. These are definitional equalities. All other steps are ordinary head contractions. A trace using indices through e works for n ≥ e. For smaller n we can run a concrete trace, interpreting index n as F.

Store the prefixes seen when an atom has control. Search for two states V and V′ where V′ begins with V translated by d > 0 on **every** label, allowing arbitrary trailing operands. Let l be the largest index present in V, e the largest seen on the way to V, and h the largest seen up to V′. Put b = max(h,l+d).

* For l ≤ n < b demand concrete traces from V(n) to a prefix F y.
* For n ≥ b the trace from V to V′ forces V(n−d). Induction proves the same conclusion for V(n).
* Check R(n) directly for 0 ≤ n < e. For n ≥ e it reaches V(n).

For F x → x B(x) x and B(x) y z → z I (x y), with I the identity, the search chooses symbolic positions 3 and 19, d = 2, and (l,e,b) = (1,1,3). The three finite checks take 1, 4 and 9 interpreter transitions, counting definitional unfoldings. For F x → x B(x) (x I) with B(x) y z → z (x y) the shift is one and starts at position zero. No length or program identifier enters this algorithm.

## A spare argument carried twice

Suppose S has at least one member and B(x) y z →⁺ x (K (x y)). With m ≥ i extras, Tᵢ (K t) forces t with at least m+1 extras. At zero, F supplies at least two and K removes one. At the successor spend one extra to reach Tᵢ (K (Tᵢ (K t))). Apply the preceding estimate twice. Consequently Tᵢ y with m ≥ i extras forces F y with at least m extras. For the successor spend one and apply the estimate once to get Tᵢ y with the original allowance restored. F Tₙ now forces F Tₙ₊₁ with enough extras for the next round.

## An unknown argument that can stay unknown

The search can instead find a prefix F H for H = B(F) and laws

    F x       →⁺ x A(x) B(x) …
    B(x) y z  →⁺ x (z C(x,y)).

The invariant is H y z →⁺ F (z L(y)) for some expression L independent of z. Unfolding F H reaches a prefix F H′ with H′ = B(H) L(A(H)). For arbitrary y,z,

    H′ y z →⁺ H (y C(H,L(A(H)))) z.

This has the required form by the old invariant. The expression denoted by L changes every round. Its size and internal behavior need never be predicted.

## A stack of constants

Another pair of tests uses D(x) z → x z (K z), Tᵢ = Dⁱ(F), and either

    F x →⁺ xᑫ (K D(x))       q ≥ 2 nested applications
    F x →⁺ x (x (K x) D(x)).

Both give F (K y) →* y. Also Tᵢ z reaches F z with i copies of K z. Thus each Tᵢ forces its first argument. For 1 ≤ j ≤ m+1,

    Tₘ (Kʲ Tₘ) →* Tₘ followed by m+1−j copies of Kʲ⁺¹ Tₘ
               →* Tₘ.

The second line follows by descending induction starting at zero copies. Hence Tₙ (K Tₙ₊₁) reduces to Tₙ₊₁ by removing n copies of K² Tₙ₊₁. In the first law strip the outer strict applications until this reduction gives a forced Tₙ Tₙ₊₁. In the second law simplify Tₙ (K Tₙ) internally. Both force F Tₙ₊₁.

## Checks and limits

    python3 advance43.py new-proofs
    python3 -m unittest test_43.Frontier.test_frontier

The ledger records nine first successes among the 35 weak-head cases. The search is bounded. The shift proof discovers the translated stack and its bases. The other tests check the hypotheses of fixed inductions. In full mode an entry trace may additionally open a binder, which licenses only the full negative verdict for the original term.
