# Discard one operand and recover three layers of composition

*Lambweh note 42 · Weak-head divergence at 44 bits*

The sixth original [holdout](../results/frontier44.csv) was `01000110011010000101100000000111110011101010`. It reduces in one step to F (F F) with the following laws.

    F x       →⁺ x (G x) x
    G x a b c →⁺ x (b c)

The a operand disappears. **F (F F) diverges at weak head for every closed implementation of these laws.** The recognizer also proves divergence of a larger family of initial compositions with extra operands. Its certificate records a cut, symbolic reduction lengths, warm-up count and an inductive bound. See [three_layers.py](../three_layers.py).

## Notation

Juxtaposition in a word means composition, and U⟨V⟩ is application. A box [U] acts by [U]⟨V⟩⟨Z⟩ →⁺ U⟨V⟨Z⟩⟩. Thus [U]⟨V⟩ represents the word UV. In particular G U applied to **anything** represents [U]. We only need these laws when there are enough operands to observe the action. No bare lambda is eta-contracted. For a word R of boxes write dR for the concatenated contents. Then R⟨V⟩ represents (dR)V.

For pure words over F and boxes use the profiles of [note 25](25-composition.md). Write r for required reserve, s for gain. F has (0,2), a box adds one to the requirement of its contents and preserves gain, and

    r(UV) = max(r(U), r(V)−s(U)),     s(UV) = s(U)+s(V).

Both numbers are zero on the empty word. With at least r(U) extra arguments, U⟨Z⟩ forces Z with s(U) additional arguments. This follows by structural induction. A box consumes a second operand and passes it back through the composed argument. A forced computation has at most the original finite head cost, since we can take the indicated head steps and contract internally in operands. We count one strict decrease per round from the first F step.

## One round

Start at F⟨W⟩ with m extra arguments, where W = P F R. Require R to admit three strips. Put

    U = dR,     V = dU,     T = dV,     V T P = J F.

Require T nonempty. At the three points below the prefixes P, TP and J must have enough reserve. Each time we pass a prefix we add its gain to the available reserve.

1. Expand F⟨W⟩ to W⟨G W⟩⟨W⟩. Pass P. This forces F⟨X⟩ with m+1+s(P) pending operands, where X = U (G W). Expanding it gives X⟨G X⟩⟨X⟩. The rightmost G W eats G X, so this represents (V [W])⟨X⟩, hence the word T W U (G W).
2. Apply this word to one pending operand. G W discards it. As W = P F R, passing TP forces F⟨L⟩ with L = U V [W]. The reserve is now m+s(P)+s(TP). This step is why the value of the discarded operand is irrelevant.
3. L is all boxes. Expanding F⟨L⟩ gives (V T W (G L))⟨L⟩. The last G L discards L. Stripping R produces M = U [L]. Since V T P = J F, passing J now forces F⟨F⟨M⟩⟩. Calculate the inner call in the operand. M consists of boxes, so F⟨M⟩ gives (V L (G M))⟨M⟩ and hence T V T W [M].

Thus the new word and reserve are

    W′ = T V T W [M],      m′ = m+s(P)+s(TP)+s(J).

## Why the process continues

Suppose P ends in F and b = max(r(P),r(T),r(W)) ≤ m. Then V T P does end in F. Also s(T) = s(V) = s(U) ≥ 2, r(V) ≤ b+1 and r(U) ≤ b+2. The first two prefix requirements are ≤ b. Removing the final F cannot increase rank, so r(J) ≤ b+1, which is covered by the gain from TP.

The new prefix P′ = T V T P still ends in F. Its rank is ≤ b because T pays for the extra unit in V. The new suffix R′ = R [M] has successive strips U M, V V L, and T T V T W. The third has rank ≤ b by the same calculation. Both L and M have rank ≤ b+2, using the gain from U. The extra box [M] in W′ costs at most b+3, already covered by the gain of at least six from T V T. Therefore the new bound is at most b and the reserve does not decrease. Each round spends a genuine head step. A finite head cost is impossible.

## Getting started

The symbolic word evaluator finds F F represented by W₀ = F [[[F]]]. Indeed F⟨F⟩ first gives F⟨G F⟩⟨F⟩, then [F]⟨G F⟩⟨F⟩, which reaches F⟨[F]⟩. Two more expansions give F⟨[[F]]⟩ and then [F]⟨[[[F]]]⟩. The first round uses P empty, T = F and J = [F]. The three reserve requirements 0, 0, 1 are met by 0, 0, 2. After this warm-up the bound is zero, the reserve is four, and the new P ends in F. This proves the claimed divergence.

    python3 survey.py head --term 01000110011010000101100000000111110011101010

The result implies absence of a full normal form too. A failed profile test or inability to read the argument as a pure word is inconclusive.

## Effect on the census

The [original joint frontier](../results/frontier44.csv) from note 40 stays fixed. Run `python3 advance44.py --discover` to search it and replay the [new proofs](../results/advance44.json) against the goals recomputed from each original input. The combined replay with Limb in [note 40](40-survey44.md#replaying-the-evidence) now includes this step.

| Exactly 44 bits | Yes | Proved no | Open |
|---|---:|---:|---:|
| Reaches weak head | 1,571,466,838 | 1,864,907 | 7 |
| Has a beta-normal form | 1,567,074,166 | 6,257,574 | 12 |

Six programs still lack both decisions. The next [passing argument](43-passing.md) settles another weak-head question. The live ledger includes that later result.
