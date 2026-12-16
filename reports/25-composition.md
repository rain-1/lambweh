# A reserve that can grow with the word

*Lambweh note 25 · Weak-head call-by-name*

The composition method of [note 9](09-seven.md) had a fixed budget of two. One new example starts the main induction with 26 anonymous trailing arguments. The following variable budget is enough. The [search](../composing.py) checks the indicated laws on arbitrary symbols.

    H x →⁺ x [x]          [x] y z →⁺ x (y z)
    F x →⁺ x H x          G x →⁺ x (x H)

Use words for composition, with a box around a word denoting the constructor in the first line. In this note juxtaposition in word equations denotes concatenation. Write W⟨Z⟩ for application. A box applied to a word represents composition because its action on a further argument is exactly the displayed equation. The empty word acts as identity. We never need eta contraction of a bare function.

## Profiles

A profile (r,s) promises that W⟨Z⟩ with m ≥ r further arguments forces Z with m+s arguments. As in [note 4](04-replacing-a-stack.md), forcing never increases finite head cost. Calculate

    empty (0,0)     H,G (0,1)     F (0,2)
    [A]  (r(A)+1,s(A))
    AB   (max(r(A),r(B)−s(A)),s(A)+s(B)).

A box consumes one argument and passes it back to Z when A forces its input. The concatenation formula applies the two guarantees in sequence. For a word of boxes let d concatenate the contents. Applying such a word to Z gives the word (dW)Z by working from right to left.

## A sufficient invariant

Start at H⟨W⟩ with m extra arguments. Decompose

    W = P H Q H R,   U = dQ,   D = d²R,   B = max r(P),r(U),r(D),r(W).

Here both strips must exist, with empty strips allowed. Require

    r(P) ≤ m,     B ≤ m+s(P),     s(UD) ≥ 2.

Spend a head step on H. Expose the composition and let P force the rest with m′ = m+s(P) operands. Write Y = (dR)[W]. The later H acts on Y to give Y⟨[Y]⟩, represented by DW[Y]. Stripping Q gives the next forced H⟨W′⟩ with

    W′ = U D W [Y],   P′ = U D P,   Q′ = Q,   R′ = R [Y],   D′ = D D W.

The last identity uses dY = DW. The ranks of P′ and D′ are at most B by concatenation. Also r(dR) ≤ 1+r(D) by the box formula, including when some boxes are empty. Thus r([Y]) ≤ B+2. The prefix UD already supplies two units of gain, so r(W′) ≤ B. The new maximum is at most B ≤ m′ and s(UD′) ≥ 2. Induction gives infinitely many paid head contractions.

The search can run a finite number of warm-up rounds before the invariant holds, checking r(P) ≤ m at each. It performs a bounded breadth-first search over finite word calculations, alternatively simplifying an operand internally or using a profile to discard the values of a suffix. A discarded value is never inspected later. The path and initial reserve are stored. The three starting laws H,F,G all occur among the new proofs.

## A related cascade

Use a different F, with F x →⁺ x [x] (x I), for I the identity. Let W₀ = F and Wₙ₊₁ be the concatenation [Wₙ]Wₙ. Its first n letters are boxes followed by F. Each such box has gain at least two. Induction by the profile formulas gives r(Wₙ) ≤ n. In particular with m ≥ n extras these first n boxes can force the final F without losing arguments.

F Wₙ exposes Wₙ applied to [Wₙ] with m+1 extras, forcing F [Wₙ]. That call reaches

    Wₙ⟨ [[Wₙ]] ([Wₙ] I) ⟩.

The operand represents [Wₙ]Wₙ, allowing a trailing identity in the composition. Force the final F again. This gives F Wₙ₊₁ with at least m+1 extras. Starting from F F the process continues forever.

## Reproduction

    python3 advance43.py new-proofs
    python3 -m unittest test_43.Frontier.test_frontier

Five weak-head goals use these criteria. The computed profiles are sufficient upper bounds on required arguments. They need not be optimal.
