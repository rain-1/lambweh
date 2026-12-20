# An enormous normal form inside a possibly divergent program

*Lambweh note 78 · Full β-reduction in λI, no η*

For the closed program `01000110100001100110000111000000111100111010`
use Tromp's names and the composition words of [note 77](77-tromp-size.md).
Explicitly, in ordinary application,

    B f g x = f (g x)      T x y = x (B y)      A x = x (x (T x))
    C = T (T A)            S = B C (B C (T (B C)))
    H = B S (T (B S))      R = B S H.

**H has a full normal form. Its first binder occurs more than
2^(10^1000) times in its body.** This is unconditional. If the original
program has a full normal form, both its BLC size and its full
leftmost-outermost reduction length exceed that bound. Its weak head
takes just 16 steps. Neither R nor the full program is decided here.

## Two separate certificates

1. [The qualitative checker](../tromp_words.py) proves N(H) in 17,902
   distinct nonempty word states by the finite derivations described
   in [note 79](79-tromp-r.md). Here N means existence of a full β-normal
   form. The word is S [S] B with S = C C [C] B.
2. Count free x in H⟨x⟩ with just one fresh rigid x. This opens exactly
   the first binder of the closed normal form. The [affine counter](../word_counts.py)
   of [note 66](66-affine-counts.md) gives weight zero to newly bound
   variables and one to x. Keep 32 significant binary digits, truncating
   downward. Stop when a completed constant coefficient has lower bound
   m·2^e with floor(log₂ m) + e greater than 10^1000. That integer in
   this run has 1,001 digits and starts 101891977309588623… .

Why may we stop? A probe in `affine` uses a new formal slot. Its
constant in slot zero counts actual x's independent of that probe.
Subsequent substitution adds terms with nonnegative coefficients and
removes only the fresh slot. In a split the two sides contribute their
constants once or scaled by positive occurrence counts. In a fusion
L U R the constant of U enters the new constant multiplied by the
positive slope of L. That constant survives both the bare and applied
uses of the fused head. Application to an absorbed argument retains
its count multiplied by a positive slope. Positivity follows from
nonerasure. In free-count mode closing a binder adds zero and preserves
the constant. Compilation here follows only the requested expression,
without speculative branches. Thus every observed constant contributes
at least once to the **exact** answer. Later rounding need not retain
the same numerical lower estimate. All previous truncations are safe
by monotonicity of addition and multiplication. The qualitative proof
is essential because a partial count alone would not prove N(H).

## Multiplicity amplifies through composition

In word notation let m(U) count free x in the normal form of U⟨x⟩
for fresh x. Use the inequalities only when the enclosing calculation
normalizes. In λI this implies normalization of its subterms by
[note 34](34-nonerasing.md). Then

    m(U V) ≥ m(U) m(V)          m([U]) = m(U).

Normalize the body of U on a fresh variable. Substitute the normalized
V⟨x⟩ for that variable. Every resulting x survives at least once.
For a box the corresponding argument is neutral, x applied to a new
variable, so the count is exact. In particular m(B)=1 and m(C)=3.

    C⟨Y⟩ = [Y] [Y] [[Y]] B            m(C⟨Y⟩) ≥ m(Y)^3
    S⟨Y⟩ = C⟨C⟨C [Y]⟩⟩               m(S⟨Y⟩) ≥ (3 m(Y))^9
    H⟨Y⟩ = S⟨S [Y]⟩                   m(H⟨Y⟩) ≥ m(Y)^9
    R⟨Y⟩ = S⟨H⟨Y⟩⟩                    m(R⟨Y⟩) ≥ m(Y)^81.

The original program converts to R⟨R⟨R B⟩⟩ by [note 41](41-head-projection.md).
Consequently its first binder, if normalized, occurs at least
m(R)^6561 times, with m(R) ≥ m(H). Each occurrence costs bits.

## A long reduction even without the hypothesis

In ordinary application, choose actual reducts with the original
abbreviations inlined. After the first contraction we have A A,
then A (A G), where G = λy.A (B y) and B y abbreviates the literal
λz w.y (z w). Contract A G to G (G C′), where C′ = λy.G (B y).
Write S′ = G C′ and R′ = G S′. We now have A R′ and can reach
R′ (R′ (T R′)), with T R′ likewise an inlined abstraction.

Reduce the **operator** R′ first. G S′ contracts to A (B S′), then
to (B S′) ((B S′) (T (B S′))). Expose its first lambda to obtain

    λx.S′ (((B S′) (T (B S′))) x).

The inner argument is convertible to H x. Normalize that argument
under the lambda, leaving S′ alone. Contract the outer application.
Each of the m(H) positions now contains its own copy of R′ (T R′).
Each copy admits a β step. This exhibits a finite sequence longer than
the bound even if further reduction is infinite.

If a λI term normalizes, full leftmost-outermost reduction attains
maximum length. In a longest sequence the first leftmost-outermost
redex must eventually contract. Before it does, steps are disjoint
from it or inside its body or operand. A redex above it cannot become
enabled first, since the path to it runs under leading lambdas, along
a head spine or through arguments of a rigid head. Move its contraction
to the front. Each earlier step replays once or in every residual copy
of its operand, at least once by λI. Induct on maximum length, finite
by strong normalization and finite branching. This transfers the
sequence bound to full normal order, without asserting a wall-clock
bound on shared or symbolic evaluators.

    python3 tromp.py
    python3 -m unittest test_tromp test_word_counts
