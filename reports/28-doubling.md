# A growing suffix and a function that squares itself

*Lambweh note 28 · Weak-head call-by-name*

Two 43-bit programs have an identity in an unexpected position. Each becomes F F after one contraction. The tests in [doubling.py](../doubling.py) use the local equations on arbitrary variables. In this note u forces v if halting of u would imply halting of v with no larger remaining head cost. Head steps give strict decreases. Dropping a suffix or performing internal beta reductions gives weak decreases by [note 4](04-replacing-a-stack.md).

## The growing suffix

    0100011010000110010110001000000111100110110

Use the laws

    F x →⁺ x (x I B(x))      B(x) y z →⁺ x (z y).

Let Q(t) act on z by z t. The application B(x) y therefore represents x ∘ Q(y). The symbol ∘ denotes composition acting on a supplied operand. In particular S = B(I) satisfies S y z →* z y, and S y represents Q(y). One can keep the original terms for these representations. No equality of bare functions by eta is assumed.

Define

    A = Q(I),     H = F ∘ A,     Wₙ = Q(H) ∘ Aⁿ.

**The short infinite part.** A I reduces to I, so Wₙ I reduces to H in the representation above. This is the reason a suffix of arbitrary length is invisible on one test input. Write [I]ⁿ for n trailing arguments. Then

    F Wₙ →⁺ Wₙ (Wₙ I B(Wₙ))
         →* H B(Wₙ) [I]ⁿ H
         →* F (B(Wₙ) I) [I]ⁿ H.

But B(Wₙ) I represents Wₙ ∘ A, exactly Wₙ₊₁. Drop the suffix and repeat. Each comparison pays for an actual contraction of F.

**The longer finite part.** Define

    P = B(F)         R = Q(P)        C = B(R)
    L = F ∘ Q(C)     M = R ∘ Q(H)    N = R ∘ Q(M)     U = F ∘ Q(H).

Use V(x) = x I B(x). The little word interpreter in doubling.swap_entry checks the following finite calculations by exposing words from right to left. F acts by its law, Q(t) sends y to y t, B(t) sends y to the word t ∘ Q(y), and the empty word acts as I.

    V(F) = R       V(R) = L       P C = L
    L I  = N       C M  = N       P H = U
    V(U) = S       S H  = Q(H).

Equal signs refer to the represented words after internal reductions. The check uses 87 letter actions. These are auxiliary calculations, not 87 call-by-name steps. For example L I acts as F C. In C I B(C), substitute C I = R ∘ A to obtain R (B(C) I) and then C (P I) = C H = M. Thus F C gives C M = N.

Now F F reaches F R, then R L, then L P, which gives F (P C) and hence F L. Since L is strict, F L forces L I B(L). This gives

    N B(L) →* B(L) M P →* L (P M) →* F (F (C M)).

F is strict, so this forces F N. As N is strict, F N forces N I, which gives R M, then M P, then R (P H), then P H P, yielding F (P H) = F U. Finally F U gives U V(U), represented by U S, so we have reached F (S H) = F W₀. This completes the entry proof.

## Squaring a function without increasing the test set

    0100011010000110011000000101110001001111010

Change the laws to

    F x →⁺ x (x D(x))       D(x) y z →⁺ y I (x z).

Let S = D(I). Here F I reduces to S and F S reduces to I. The second calculation is checked by beta simplification, including inside a binder. Moreover both I I z and S I z reduce to z.

Set W₀ = F and Wₙ₊₁ = F D(Wₙ). Suppose W = Wₙ acts on {I,S} with results in that same set by beta reduction. Expand on an arbitrary y.

    F D(W) y →* D(W) (D(W) D(D(W))) y
             →* D(W) D(D(W)) I (W y)
             →* D(D(W)) I (W I) (W y)
             →* D(W) (W I) (W y)
             →* (W I) I (W (W y))
             →* W (W y).

This simultaneously proves that the next level preserves the same two-element set and that its action on **every** argument is the square of the previous action. Hence Wₙ y reduces to F iterated 2ⁿ times on y.

Now F Wₙ reaches Wₙ (Wₙ D(Wₙ)), giving 2^(n+1) nested copies of F on D(Wₙ). F is strict. Strip all but the two innermost applications. What remains is F (F D(Wₙ)), exactly F Wₙ₊₁. The first paid step makes the cost decrease strict. Hence F F cannot halt.

## Checks and scope

    python3 -m unittest test_43.Frontier.test_doubling
    python3 survey.py head --term 0100011010000110010110001000000111100110110
    python3 survey.py head --term 0100011010000110011000000101110001001111010

The rule checks the law, entry and finite calculations. The infinite arguments are mathematical inductions. Arbitrary trailing operands and implementations with extra finite head reductions are allowed. A large suffix on its own is insufficient to conclude divergence.
