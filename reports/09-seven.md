# The last seven at 41 bits

*Lambweh note 9*

All seven diverge under weak-head call-by-name evaluation. The most delicate distinction is between a large stack and a usable one. A proof must cover the moments when the stack shrinks.

Write H for the number of head beta contractions until a lambda stands alone, when finite. A head contraction strictly decreases H. Dropping trailing arguments or making internal beta contractions cannot increase finite H, by the lemma in [note 4](04-replacing-a-stack.md). Thus it suffices to exhibit an infinite sequence of comparisons, each including at least one head contraction. We count no internal simplification as strict progress.

Throughout, K t means λz.t with fresh z. Letters such as G(t) denote the lambda with the indicated parameter already filled in. In the table each input is the expression after one head step.

| BLC | Expression | Law | Proof |
|---|---|---|---|
| `01000110100001011000000111100111101100010` | F F | A | stack cascade |
| `01000101101010000001011101001011011000110` | F F F | B | simplified repetition |
| `01000101101010000001011101001011101000110` | F F F | C | triangular numbers |
| `01000110010110101000011000000111100110110` | F (F F F) | D | repetition |
| `01000101100110101000011000000111100111010` | F (F F) F | E | composition |
| `01000101011010101000011000000111100110110` | F F F F | D | repetition |
| `01000101011010101000011000000111100111010` | F F F F | E | composition |

    A   F x → x G(x) I       G(x) y z →² x (x y)       I = λt.t
    B   F x y →² x y (y x (K y))
    C   F x y →² x y (x y (K y))
    D   F x → x G(x)         G(x) y z →² x (z y)
    E   F x → x G(x)         G(x) y z →² x (y z)

## A. A cascade with exactly exponential surplus

Put T₀ = F and Tⱼ₊₁ = G(Tⱼ). First study a smaller problem. Starting at F (Tⱼ Y), reach F Y with some extra arguments. A suffix of j arguments is always sufficient. Its contents never matter.

At j = 0 one F step pushes two arguments. For positive j, one F step pushes two and exposes Tⱼ Y. Unfolding Tⱼ down to F consumes j arguments, each ignored, and reaches

    F (T₀ (T₁ (… (Tⱼ₋₁ Y)…))).

Now use the smaller problems in increasing order from 0 to j−1. Starting with j arguments leaves two immediately after the unfolding. Every smaller problem adds at least one, so its successor has enough. Writing rⱼ for net growth and cⱼ for head cost gives

    rⱼ = 2−j + Σᵢ<ⱼ rᵢ = 2ʲ+1
    cⱼ = 1+2j + Σᵢ<ⱼ cᵢ = 3·2ʲ−2.

For the actual round F Tₙ, the first step exposes Tₙ Tₙ₊₁ with only one extra argument. The same n unfoldings and n smaller problems reach F Tₙ₊₁, gaining **2ⁿ** arguments in **3·2ⁿ−2** steps. At the start of round n there are 2ⁿ−1 trailing arguments, at least n. Thus every round is possible, including round zero. The suffix can contain completely arbitrary terms. The checker allows any trailing term in place of I.

## B and D. Repetitions hidden by large trees

[deep_pump.py](../deep_pump.py) interns syntax trees and records the head lambda, first argument and stack height. A pair is forgotten when the height before a contraction falls below its recorded height. Thus on seeing the pair again, the computation from the earlier pair never needed any argument below the first. It can be run again with any new suffix. Equivalently the same application prefix would have strictly smaller finite H than itself.

| Input | Start | Return | Extra arguments | Interned nodes |
|---|---:|---:|---:|---:|
| B | 48 | 180 | 4 | 348 |
| D with F (F F F) | 3,221 | 3,290 | 9 | 3,337 |
| D with F F F F | 647 | 716 | 9 | 833 |

For B the checker also contracts selected redexes whose substituted result equals the original body. The step indices count the explicit head contractions in that simplified search. Both D cases have a 69-step return with net growth nine. Equality uses entire shared trees, not a hash comparison alone.

## C. The triangular numbers

Write C(t) = F (K t), X₀ = F and Xᵢ₊₁ = C(Xᵢ). Then

    C(t) y →* t (t (K y))
    C(K t) →β* K t.

The second calculation is under a lambda. On a fresh argument y the body reduces to (K t) ((K t) (K y)), hence t. In general the symbolic F law suffices because before consuming y the function has to expose a lambda, and the remaining open calculation is valid under its binder.

**Absorption.** For every i and t, Xᵢ (K t) reduces to C(t). At zero this is the definition. At the successor we obtain

    Xᵢ (Xᵢ (K (K t))) →β* Xᵢ (C(K t)) →β* Xᵢ (K t) →β* C(t).

**Addition.** Xᵢ Xⱼ reduces to F Xᵢ₊ⱼ. Each positive i trades one unit for an increment of j because

    Xᵢ₊₁ Xⱼ →* Xᵢ (Xᵢ (K Xⱼ)) →β* Xᵢ Xⱼ₊₁.

Finally F Xᵢ Xⱼ first reaches U (U (K Xⱼ)) with U = Xᵢ Xⱼ. The left U reduces to F Xᵢ₊ⱼ. On the right, for every a,

    F Xₐ (K Xⱼ) →² V (V (K (K Xⱼ)))     where V = Xₐ (K Xⱼ)
                  →β* Xⱼ₊₁ (Xⱼ₊₁ (K (K Xⱼ)))
                  →β* Xⱼ₊₁ (K Xⱼ) →β* Xⱼ₊₁.

Hence each round gives **(i,j) ↦ (i+j,j+1)** with strict head progress. Starting from (0,0) the indices after n rounds are (n(n−1)/2,n). The same proof works at every starting pair.

## E. A reserve of two

Here G(A) B represents composition. On an argument Z it reduces to A (B Z). Represent a nonempty composition by a word, retaining its original bracketing implicitly. Its letters are F and boxes [A] meaning G(A), where A is itself a word. Juxtaposition of words below means composition. Write W⟨Z⟩ for the actual application of W to Z. Exposing a composition on an argument gives the nested applications of its letters. No eta rule or reassociation of unapplied lambdas is required.

A word has a profile (r,s). With m ≥ r arguments after Z, W⟨Z⟩ forces Z with m+s arguments. Compute profiles by

    F                 (0,1)
    [A]               (r_A+1,s_A)
    A followed by B   (max(r_A,r_B−s_A),s_A+s_B).

Indeed the box consumes one trailing argument z to expose A (Z z), handing z back to Z when A forces its input. Composition applies the two guarantees consecutively. For an empty prefix take (0,0).

If every letter of R is boxed, let dR concatenate the contents of its boxes. For word Z, R⟨Z⟩ reduces to the word (dR) Z, by exposing the letters from right to left inside the application. A singleton box applied to Z already represents the required composition.

### The invariant

The forced prefix is F W with m trailing arguments. Suppose

    W = P F Q F R,     U = dQ,     D = d²R.

Require U,D nonempty, so Q consists of boxes and R has two layers of boxes. Require r(P) ≤ m, s(P) ≥ 2 and each of P,U,D,W to need at most two arguments.

One head step gives W⟨[W]⟩. P forces the remaining expression with m+s(P) arguments. Inside it compute

    Y = (dR) [W]
    F Y → Y⟨[Y]⟩ →β* D W [Y].

Indeed R⟨[W]⟩ yields Y, and dY = D W. Stripping Q now exposes the next F W′ where

    W′ = U D W [Y]
    P′ = U D P,     Q′ = Q,     R′ = R [Y],     D′ = D D W.

The last identity uses d²([Y]) = dY. Thus the same decomposition survives. Concatenation preserves the upper bound two for P′ and D′. Since dR consists of boxes with contents concatenating to D, r(dR) ≤ 1+r(D). Hence r([Y]) ≤ 2+max(r(D),r(W)) ≤ 4. The preceding U D already supplies at least two extra arguments, so r(W′) ≤ 2 as well. Now m′ ≥ 2 and s(P′) ≥ 2. This proves the invariant and strict descent.

### Entering the invariant

The following table supplies the two initial calculations. Numbered letters denote boxes. In both columns 0 = F, 1 = [0], 2 = [1], 4 = [3], 5 = [D], 6 = [5]. A string of digits denotes a word, never a decimal integer.

| | F (F F) F | F F F F |
|---|---|---|
| 3 | [02] | [10] |
| D | 1130 | 30 |
| Operator before the final F | 0024 | 0104 |
| W | 000211306 | 010306 |
| P, Q, R | 00, 2113, 6 | 01, 3, 6 |
| Profiles of P, U, D, W | (0,2), (1,5), (1,5), (0,14) | (0,2), (1,2), (2,3), (0,9) |

To reproduce these calculations start with F F → F [F] → [F] [[F]], the word 02. Apply operator letters from right to left, replacing [A] applied to Z by the word A Z and F applied to Z by Z⟨[Z]⟩. Leave the outermost F in the final application untouched. Both cases start with m = 0. The two-argument reserve is earned in the first round.

## Checking the seven

[reserve.py](../reserve.py) checks the local laws on distinct opaque variables, recognizes the initial families and computes the word profiles. The inductions are mathematical arguments. The checker does not mechanically formalize them. Run `python3 audit.py` to check the stored hypotheses and replay the three repetition certificates. The [ledger](../results/ledger.csv) records the first successful proof method. None of these tests is necessary for divergence.
