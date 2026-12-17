# Follow the first argument all the way back

*Lambweh note 48 · Two weak-head divergers at 44 bits*

These two [holdouts](../results/frontier44.csv) differ only in their grouping after the first contraction.

| Original program | After one step |
|---|---|
| `01000101101010000110000001111001100111000110` | (F F) F |
| `01000110011010000110000001111001100111000110` | F (F F) |

**Both diverge at weak head.** The proof uses only these positive head reductions for a closed F, tested on fresh variables.

    F x       →⁺ x (H x)
    H x y z   →⁺ x (z (y (K z)))
    K z        = λw.z

H x denotes the actual operand found by the first reduction. K z is a literal constant function. Its presence makes it essential to justify each descent into an operand.

## Notation

All ordinary applications below associate left. Write b[y] for the action sending v to v (y (K v)). In particular b[y](K v) reduces to v. In a composition W · b[y] the rightmost action acts first. If w represents W, then H w y represents W · b[y], since on a fresh argument z it reduces to w (z (y (K z))). Use the actual term H w y as the representative. No eta contraction is required.

Write t ↝ u if we can take beta reductions and project to the function part of applications to reach u. Finite head cost can only decrease or stay fixed along these moves by [note 39b](39b-head-invariants.md#exact-recurrence-with-projections). Reaching u with extra operands is sufficient. An initial head contraction makes the comparison strict. Call W transparent when W v ↝ v for every v. Both F and b[y] are transparent. Compositions of transparent actions are transparent.

## A family with a known first argument

Define the following closed representatives using the composition convention.

    C = H (H F)                  T = F · b[C]
    D = H F · b[K (H T)]         U = T · b[D]
    V = F · b[H U]               Z₀ = U · b[V]

    Aₙ = Zₙ · b[H (H Zₙ)]        Qₙ = Zₙ · b[Aₙ]
    Zₙ₊₁ = F · b[Qₙ]

All Zₙ are transparent. More precisely, for every v,

    Z₀ v    ↝ v (F v)
    Zₙ₊₁ v  ↝ v (Zₙ v).

For the first, pass U and use V (K v) →* F v. For the second pass F and use Qₙ (K v) →* Zₙ v. This chain implies that **Zₙ v ↝ F v whenever v is transparent**. In particular, each step can peel off a Z if the next operator cooperates.

## The delayed operand

We need a less immediate fact. With W either F or any Zₙ and z completely arbitrary,

    F (H W z) ↝ z.

Put Y = H W z, D′ = z (K (H Y)), and L = b[z](H Y) = H Y D′. Then F Y reduces to W L. For any v,

    L v →* Y (b[D′](v)) →* W (b[z](b[D′](v)))
        ↝ v (D′ (K v)) (z (K (b[D′](v)))).

Thus L is transparent and supplies at least two operands, the second headed by z. The first-argument chain (or equality when W = F) gives W L ↝ F L →⁺ L (H L). With v = H L, the displayed equation now gives H L a (z c) for some a,c. This reduces to L ((z c) (a (K (z c)))). Transparency of L exposes z. This is the part that would fail if we simply assumed H W passes its first operand.

## The infinite descent

Start at F Zₙ and put W = Zₙ. The first head step forces Zₙ (H W). For i positive we have

    Zᵢ (H W) →* F (H W (Zᵢ₋₁ (H W))) ↝ Zᵢ₋₁ (H W).

Use the delayed-operand lemma each time. We reach Z₀ (H W). Now b[V](H W) reduces to H W (F (H W)), which represents Qₙ since F (H W) reduces to H W (H (H W)), representing Aₙ. Passing T therefore gives

    Z₀ (H W) ↝ b[D](Qₙ) = Qₙ (D (K Qₙ)) →* Qₙ Zₙ₊₁.

Indeed D (K q) reduces to H F q for any q. Put J = Zₙ₊₁. By transparency of W we get

    Qₙ J ↝ J (Aₙ (K J)) →* J (W J) ↝ W J ↝ F J.

Here J is transparent. This proves that finite head cost would strictly decrease from F Zₙ to F Zₙ₊₁ forever.

## Entering from the two groupings

For any z set Y(z) = C (K z), represented by H F · b[K z], and M(z) = H (Y(z)) z. Then

    Y(z) v →* H F (v z)
    F (Y(z)) →* H F M(z)
    M(z) (K v) →* Y(z) v.

For the **right grouping**, F F reduces to T, so start at F T. The definitions give

    F T →* F (H T (C (K (H T)))) →* F U
    F U →* F (b[C](H U (D (K (H U))))) →* F (b[C](Z₀)).

Thus we force Z₀ Y(Z₀). Write Z = Z₀ and Y = Y(Z). Passing T gives b[D](b[V](Y)), and b[V](Y) reduces to Y (F Y), hence to H F t with t = (F Y) Z. For any t, b[D](H F t) forces t. Indeed with r = H F t the result is r (D (K r)), which reduces to F (b[t](H F r)). The term H F r represents F · b[r] and is transparent, so we reach t (K (H F r)). Finally

    t →* F (b[M(Z)](Z)) ↝ Z (M(Z) (K Z)) →* Z (Y Z)
      ↝ (Y Z) (F (Y Z)) ↝ F (Y Z) →* F (H F (Z Z)) ↝ Z Z ↝ F Z.

The projection to F (Y Z) uses transparency of Y Z, which reduces to H F (Z Z) representing F · b[Z Z]. The delayed-operand lemma with W = F gives the next-to-last comparison.

For the **left grouping**, use Y = Y(F) and M = M(F). We get

    (F F) F →* T F →* F (F Y) →* F J,      J = F · b[M].

Since M (K (H J)) reduces to Y (H J), representing E = F · b[J · b[F]], we have F J →* F (H J E). Set L = J · b[E], represented by H J E. Then

    F L →* F (b[M](b[E](H L))).

Here b[E](H L) reduces to H L (F (H L)), representing Z′ = L · b[F (H L)]. Passing F gives Z′ (M (K Z′)), reducing to Z′ (Y Z′). For every v,

    Z′ v ↝ v (L v)             L v ↝ v (F v).

Indeed F (H L) represents L · b[H (H L)], so applied to K v it reaches L v. Also E (K v) reaches F v. The earlier prefixes are transparent. For r = Y Z′, which reduces to H F (Z′ F) and is therefore transparent, these facts give

    Z′ r ↝ r (L r) ↝ L r ↝ r (F r) ↝ F r →* F (H F (Z′ F))
         ↝ Z′ F ↝ F (L F) ↝ L F ↝ F (F F).

The delayed-operand lemma with W = F is used again. This reaches the right grouping already proved divergent.

## Checking the argument

    python3 -m unittest test_forcing_chain
    python3 advance44.py --discover

The [recognizer](../forcing_chain.py) looks for either grouping after a bounded head prefix and checks the two laws on fresh symbols. These are sufficient tests for an infinite family. The regression tests also probe the delayed operand and transparency directly with a Krivine machine for the first fourteen Z terms. They reject the neighboring program with z (z (K y)) in the second law. The induction is a paper argument. No conclusion rests on those finite probes alone.
