# Three countdowns that build a fourth

*Lambweh note 253 · [stack replay](../heads253.py)*

**Row 527 diverges at weak head.** Use call by name without η.

    01000110100001100110000001011110011100011000110
    (λx.x x) F

Write K(x) for a constant abstraction with body x. The terms are

    F x = x (x (H x))
    H x a b = x (a K(b)) K(b).

The two K terms both capture b. A long growing stack masks a counter in the first few arguments. Each complete round runs this counter **three times** and then returns with its successor. We never need to inspect any entries deeper than the portion of the stack constructed in the round.

## The five arguments

Abbreviate

    P = F (H F)                   J(x) = x (H x)
    U(x) = H (H F) K²(x)          V(x) = J(H F) K(x)
    Y(x) = J(U(x)).

The source reduces to P J(P). Direct substitution gives

    U(x) b →* F x K²(b)
    Y(x)   →* F x K²(H U(x))
    V(x)   →* F U(x) K²(x) →* F x K²(Y(x)) K²(x).

For example U(x) b gives H F (K²(x) K(b)) K(b), then F (K²(x) K(b) K²(b)) K²(b), which yields the first line. Thus

    P x →* F V(x) K(x)
        →* V(x) J(V(x)) K(x)
        →* x J(x) K²(Y(x)) K²(x) J(V(x)) K(x).

The key is that P K⁵(x) reduces to x. All five arguments disappear. Meanwhile two layers of H have the reduction

    Bᵢ(x) = H (H P) Kⁱ(x)
    Bᵢ(x) a →* P Kⁱ⁻²(x) K²(a)       for i ≥ 2.

This is the same calculation as for U with P in place of F and i wrappers instead of two.

## A counter with an opaque output

Use these closed seeds and counter family.

    M = H U(H P)
    T = H U(B₆(B₉(H B₇(M))))
    X₀ = B₁₀(T)
    Xₙ₊₁ = B₇(Xₙ)

The countdown lemma is

    P K⁵(Xₙ) a →* P K⁸(T) K^(2n+2)(a).

Indeed the five arguments disappear. Each B₇ layer then restores five wrappers, whereas the bottom B₁₀ restores eight. Each layer adds two wrappers to a. Induct on n. All trailing arguments remain exactly in place.

## One symbolic round

Use ↝ for compatibility with any extra stack, allowing further operands after the target. For every n and every z the following prefix suffices.

    P K⁵(M) K⁴(Xₙ) z ↝ P K⁵(M) K⁴(Xₙ₊₁) z′

Here z′ may be arbitrary. The [finite certificate](../heads253.py) checks this with opaque variables X and Z representing Xₙ and z. When it sees P K⁵(X) a, it replaces the prefix with P K⁸(T) followed by a fresh opaque variable for the entire second operand. The countdown lemma permits exactly this substitution. The calculation never requests the head of any variable. In particular it works for all three outputs even though their actual values depend on n.

| Run | Start | Countdown instruction indices | Target index |
|---|---|---|---:|
| Closed entry | P J(P) | None | 483 |
| Symbolic round | P K⁵(M) K⁴(X) Z | 17, 82, 147 | 182 |

The closed target has prefix P K⁵(M) K⁴(X₀) with at least one further operand. The open target has prefix P K⁵(M) K⁴(B₇(X)) with at least one further operand. Indices count machine transitions, not β steps.

To audit the certificate, the last stack element is next. An application pushes its operand. K drops an operand. H takes two and follows its defining equation. U uses its first law above with F x expanded to x J(x). P pushes its five operands in reverse order. The constructors for Y and V use their displayed reducts, again expanding F x. A K application may simplify immediately within any expression. These are all compatible β contractions. The only other machine operation is the proved countdown instruction.

If the starting term reached a lambda, its finite weak-head cost could not increase under compatible contractions or discarding trailing arguments by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Every round starts by contracting the demanded head redex of P. Thus each return would strictly decrease that cost, impossible indefinitely. This proves weak-head divergence and excludes a full β-normal form.

Run `python3 -B heads253.py` for both finite checks. The proof of the unbounded instruction is by hand. The recognizer certifies the F F prefix in demanded position, including beneath lambdas for full normalization. The interpretation of the three jumps depends on the specific counter family.
