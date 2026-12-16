# Two ways to count an iteration without performing it

*Lambweh note 31 · Full beta normalization*

Running [David Beteta's Limb](https://github.com/bVidDa/Limb/tree/d684526ef4251484065b0332c2cf70b672a81344) on the previous 26 open cases returned two positive results, one by its compact evaluator and one by its symbolic evaluator. Those answers suggested where to look. Here are two independent proofs for infinite families. [finite_actions.py](../finite_actions.py) recognizes them by symbolic head reductions on fresh arguments. Both require the exact application at entry, with no unused suffix.

## The 262,155-bit normal form

    0100010101101010100001100000011001100111010

After the first step the term is F F F F. The following equations suffice for every integer k ≥ 1. Superscripts denote function iteration.

    F x →⁺ x H             H y z →⁺ zᵏ (y z).

The example has k = 2. Define W₀ = H, Wₙ₊₁ = H Wₙ. For all z,

    Wₙ z →β* z^(kn) (H z).

Induct on n using the H equation. Substituting H for z collapses an entire application to arithmetic on the index,

    Wₙ H →β* W_(kn+1).

Put a₀ = 1, aⱼ₊₁ = k aⱼ + 1. Let [H]ʳ mean r copies as trailing arguments. Since H F H reduces to Hᵏ (F H), hence W_(k+1), for every r ≥ 1 we have H F [H]ʳ →β* W_(aᵣ). Now

    F F F F →* H H F F
            →* Fᵏ (H F) F
            →* H F [H]ᵏ F
            →* W_(aₖ) F
            →* F^(k aₖ) (H F)
            →* W_(a_(k aₖ)).

At positive n, Wₙ has full normal form λy.y^(kn) (λz.zᵏ (y z)). To justify reading the displayed action under a lambda, reduce Wₙ on a fresh variable. It must expose a lambda before its first argument can be used. The body with the variable substituted therefore normalizes to the displayed spine. The same argument applies to H y on z. Its BLC size, counting both binders of Wₙ, is 11 + 4k(n+1).

At k = 2, a₂ = 7 and a₁₄ = 32,767. This gives **262,155 bits**. The leftmost-outermost evaluator [normal_size.stack](../normal_size.py) independently obtains that size in **131,083 beta contractions** on the original input. The displayed internal simplifications alone would not justify that time claim.

## A numeral applied to a function outside the numeral family

    0100011010000110000111001100000011100111010

This input reaches F F. Let D be an arbitrary positive Church numeral, here C₂. Suppose

    F x →⁺ x B(x)          B(x) y →⁺ x (y D).

Unfolding twice gives F F →* F (B(B(F)) D) →* F (F ((D D) D)). Since Cₐ Cᵦ reduces to C_(b^a), the term (D D) D reduces to a positive numeral N = Cₙ, here C₁₆.

Write P = F N and G = B(N). Then P z →* Gⁿ z and G u →* N (u D). Every positive numeral u is taken to another positive numeral. Thus P also maps positive numerals to positive numerals by finite iteration.

One difficulty remains. F P reduces to P B(P), so the first input to the iteration is B(P). We have no reason to suppose it is a numeral. But

    G B(P) →* N (B(P) D) →* N (P (D D)).

The right side reduces to a positive numeral by the preceding paragraph. The first iteration enters the closed family, and the remaining n−1 iterations stay there. Positivity ensures that first iteration takes place. This proves full normalization without constructing the resulting numeral.

## Evaluation and checks

The original recursive closure evaluator could exceed the Python recursion limit on the first input. The new evaluator uses a work stack. A head request returns a lambda closure, a rigid variable or a shared rigid application, together with the cost already paid to expose it. At readback a rigid application charges two syntax bits and reads its children. Its stored operator is already exposed, so only readback work remains on that side. An abstraction charges two bits and opens its binder with a fresh level. A variable at level ℓ underneath d binders costs d−ℓ+1 bits. Reusing a completed request charges its original cost on every use. An unresolved dependency or an exhausted budget gives no positive proof.

    python3 -m unittest test_43.Frontier.test_finite_actions test_43.Frontier.test_stack_readback
    python3 survey.py full --term 0100011010000110000111001100000011100111010

Tests compare both evaluators on every closed program through 16 bits, check the large example, and exercise higher parameters. Neither rule estimates the largest normal form at 43 bits.
