# A proposed exact BBλ(43) and the price of a binder

*17 December 2026 · Computer-assisted comparison, for review*

The [BusyBeaverWiki candidate credited to mxdys](https://wiki.bbchallenge.org/wiki/Lambda_Calculus) is the **unique** maximum among the 840,914,719 closed BLC terms of exactly 43 bits, subject to the census and proof checks below. The candidate is

    0100011010000110000101100000011100111010110
    (λx.x x) F       F = λx.x (λy.y D x)       D = λf z.f (f z).

We count every bit of the unshared full beta-normal form, with no eta contraction. Applications and lambdas each cost two bits plus their children. Index i costs i+2 starting at zero. An input without a normal form has no score. This is a claim about size, independent of reduction time.

Define H₀ = 1 and Hᵣ₊₁ = 2^Hᵣ. Use superscripts in parentheses for functional iteration, with iteration zero the identity. For even n,t ≥ 2 set

    Bₙ(x) = n^(2^x)
    S(n)  = Bₙ⁽⁵ⁿ⁻¹⁾(n)       (keep n fixed throughout these 5n−1 iterations)
    G(t)  = S^(t/2)(2)
    M     = G(G(H₈)).

Here and below G uses functional iteration of S. Our proposed value is

    BBλ(43) = (M + 56) · 2^(M−1) − 24.

The lower bound candidate was known. The work here is the precise count, the comparison with the other enormous iterator, and the global upper bound.

## The exponent

Write Cₙ for the positive Church numeral n. We have Cₐ Cᵦ →* C_(b^a), by iterating the map that raises a fresh function to its b-th composition power. Thus a left spine Lᵣ of r copies of D represents Hᵣ. Write U [A B]ᵣ for U with r pairs of trailing operands A,B. Let T(X) = λy.y D X with y fresh.

Here is the [alternating block proof](26-even-blocks.md) with all arithmetic retained. Application associates left. In particular the numeral D D iterates its next argument four times.

    F F →* F T(F) →* T(F) T(T(F)) →* T(T(F)) D F
        →* D D T(F) F →* F [D F]₄.

For any N = Cₙ, F N →* P = λz.z [D N]ₙ. In particular F D appends four copies of D. The first pair F D F gives F followed by four copies of D, hence L₇. After absorbing the next D, the term is

    C_(H₈) F D F D F.

To compute F (F N), use the pusher P above.

    F P →* P T(P) →* T(P) D N [D N]_(n−1)
        →* D D P N [D N]_(n−1)
        →* P⁴ N [D N]_(n−1) →* N [D N]_(5n−1).

Appending D and then N to Cₓ sends x to n^(2^x). This proves F² Cₙ →* C_(S(n)). Every result is even. Thus Cₜ F D →* Fᵗ D →* C_(G(t)) using t/2 such pairs. Two applications give the exponent M. The last F leaves λz.Fᴹ z.

## Counting the copies

With z rigid let U₀ = z and Uᵢ₊₁ = Uᵢ (λy.y D Uᵢ), renaming to avoid capture. These are already normal and Fⁱ z →* Uᵢ. Each Uᵢ has 2ⁱ free occurrences of z. Let sᵢ be its size with z immediately outside. In the second copy every occurrence of z moves under one more binder, while all internally bound names keep their indices. This gives the inhomogeneous term 2ⁱ.

    s₀ = 2
    sᵢ₊₁ = 2sᵢ + 26 + 2ⁱ
    sᵢ = 28 · 2ⁱ − 26 + i · 2ⁱ / 2.

The 26 bits are three applications, a lambda, its variable y and the 16 bits of D. Two more bits for the outer lambda give the claimed formula. The first three complete sizes are 4, 33 and 92.

## The only other large block

The other input in note 26 is `0100011010000101100000011100111010000110110`. Write J x = x D (λy.y x) and A = J D. Then A appends four copies of D. The note's first calculation gives J J →* D [A]ₘ D for m = H₅. If Lᵣ represents x, then

    Lᵣ A A →* Aˣ A →* A [D]_(4x) →* L_(4x+4).

Thus with R(x) = H_(4x+4) and Y = R^(m/2)(2), the last D gives the numeral 2^Y and score 5 · 2^Y + 6.

For even n ≥ 2, Bₙ(x) ≥ 2^(2^x). Hence S(n) ≥ H_(10n−1) > R(n). R is strictly increasing and exceeds its argument. Comparing the first m/2 iterations gives S^(m/2)(2) > Y. Since H₈/2 exceeds m/2 by more than four, G(H₈) > Y+4. Also G(t) > t for every positive even t, since each S step adds at least two. The winning score therefore strictly beats 5 · 2^Y + 6. It exceeds H₂₀₀ as well, since already S(2) ≥ H₁₉ and S(S(2)) > H₂₀₀.

## Bounding the other eleven special goals

**Nine iterations.** Using only beta reduction, recognize a decorated Cₙ as λf x.w, where w is made from x by n positive applications of the operation u ↦ f u, interspersed with any number of fresh expansions u ↦ λy.u y. Adjacent expansions reduce to one by beta. After this simplification the result is normal, since each expansion acts on a neutral subterm. There are at most n+1 expansions. The syntax has at most 2n+3+3(n+1) nodes and each costs at most n+4 bits, so 16(n+2)² suffices.

An application of decorated Cₐ to decorated Cᵦ reduces to a decorated C_(b^a). To see this, open the residual binder on a fresh f. Start from f with possible expansions and apply the second numeral a times, allowing expansions between applications. In the first application, a wrapped f sheds its wrapper wherever applied. This gives λz.w with b occurrences of the operation u ↦ f u. Subsequently each application concatenates b copies of the previous word by substitution for z, interspersing fresh expansions. An expansion of a lambda beta-reduces to a renaming of that lambda, so exterior wrappers between stages do not change this count. There is at least one stage. This uses no eta rule for scoring.

The [checker](../score43.py) recognizes this grammar, performs small exact exponentiations and permits ordinary beta steps. It also recognizes an undecorated Cₙ applied to K = λa b.a. This gives n unused binders inside λz around z and size 3n+4. All nine upper bounds are below 2^1024.

**Two finite actions.** The first has size 262,155 by [note 31](31-finite-actions.md). For the second, that note gives N = C₁₆, G′ u = N (u D), P z = (G′)¹⁶ z and the first successful iteration N (P (D D)), followed by 15 further G′ actions. Starting with numerals at most 16, there are at most 1 + 2·16 + 1 + 2·15 = 64 numeral applications. Each raises the larger tower index by at most two since x^x ≤ 2^(2^x) for integer x ≥ 2. Starting at H₃ = 16 gives at most H₁₃₁. The size of a numeral n is 5n+6, safely below H₂₀₀. The checker compares both syntax trees with the hypotheses here.

## Exhaustive upper bound

The first two C++ passes give maximum completed scores of 8,190 and 3,022. Their sorted residual hashes agree with [the original replay](../replay43.sh). Of 67,927 remaining inputs, 3,716 have normal forms. The [43-bit classification](34-nonerasing.md) excludes all 64,211 others, including the 21 imported certificates and three last inductions.

The checker reconstructs the actual list of subgoals of every residual input before deduplication. Each has precisely one. All thirteen special goals above have just one preimage each, the original whole program. The remaining positive goals are covered as follows.

| Method | Distinct goals | Largest checked quantity on a goal |
|---|---:|---:|
| [Affine bounds](10-bblambda.md) | 2,350 | 2,295,533,577,843 decimal digits in the upper endpoint |
| Shared trees | 43 | 118,994,488,690 bits |
| [Church powers](14-score.md) | 30 | Tower index 11 with base 2 at index zero, so numeral ≤ H₁₂ |

For the first two rows the goal has a fresh enclosing lambda. For powers it is closed, so add two bits for that lambda. If s is this wrapped size, 45(s+43) bounds the original. Indeed, simplification only contracts beta redexes without increasing the syntax budget. Opening a binder replaces its name by a rigid variable and identifying free names preserves the entire beta reduction up to renaming. Restoring names beneath the omitted binders adds at most 43 per occurrence. Removed binders, rigid applications and rigid variables together use at most 43 nodes because each removal spends part of the initial bit budget across all branches. This is the [note 11 argument](11-census.md) with width 43. All three bounds, even with that allowance, are below H₂₀₀. The preceding strict comparisons prove uniqueness.

## Reproduction and trust

From the project root on goblin, with the [pinned Limb verifier](33-comparison.md#short-replay) built, run

    python3 -m unittest test_score43
    OMP_NUM_THREADS=4 python3 score43.py ../Limb

The replay enumerates all inputs, verifies both residual files, rechecks every proof in the final map, recomputes size bounds and preimages, then checks the separate divergence proofs. The tests compare the size recurrence with two evaluators for indices 0 through 14 and exercise all placements of single decorations on small numerals. The full run succeeded on goblin. These finite checks complement the arguments about arbitrary indices. Only the 21 imported divergence certificates go through the Limb Lean verifier. The enumeration, reduction algorithms, proof rules and mathematical comparison require independent review. No claim about larger input sizes follows.
