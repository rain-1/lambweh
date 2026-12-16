# A 70-bit program that defeats every finite table in our calculus

*16 December 2026 · Lambweh note 2*

A proof search can fail because we have not tried enough labels. It can also fail because **no finite number of labels suffices**. This note constructs a program of the second kind. Its divergence still has a short inductive proof.

## The program

Use closed call-by-name evaluation to weak head normal form. Application associates left. A head step is one beta contraction. Let

    D = λx. x x
    I = λx. x
    R = λf x y. x y (f f (λz. x z z) (λz. y))
    P = D R I I

The BLC encoding is

    0101010001101000000001011101001010111101110000101111010100011000100010

Set H = R R. One step from P gives H I I. Now define

    X₀ = Y₀ = I
    Xₙ₊₁ = λz. Xₙ z z
    Yₙ₊₁ = λz. Yₙ
    Pₙ = H Xₙ Yₙ

Three steps take Pₙ to Xₙ Yₙ Pₙ₊₁. Each layer of X duplicates the argument once on the spine. In n+1 steps we reach

    Yₙ  Yₙ … Yₙ  Pₙ₊₁
    ↑   └─ n ─┘
    head

The head Yₙ discards precisely n arguments. Its final I consumes the continuation, returning Pₙ₊₁ in n+1 more steps. Thus round n takes 2n+5 steps. From the original input round n begins after **1 + n² + 4n** steps. All rounds are finite and there are infinitely many. None can return an unapplied lambda.

The key observation is the exact match. A head Yₘ with m > n would discard even the continuation and return an unapplied lambda. This sensitivity is what makes the following proof work.

## Impossibility theorem

**No finite table accepted by the algebra rule in [note 1](01-five-divergers.md) can certify P, even if an arbitrary finite number of its head steps is taken first.**

Here a table gives labels to closures using their lambda syntax and the labels of the free variables. It has a fixed binary application operation, monotone in the function position. Every lambda has a nonzero label. Nothing but zero can be below zero. The body inequality from note 1 is required for every argument label. We impose no upper bound on table size.

Suppose a certificate exists at some finite cut. Run a call-by-name environment machine from the term at that cut. A state consists of a head expression with its environment and a stack of suspended arguments. Label each suspension in its own environment. Fold the application table over the head label and pending arguments in call order. Three facts follow.

1. Moving from an application to its operator and pushing its operand preserves the folded label by definition.
2. Looking up a variable preserves the label because the environment records the very same suspension.
3. Entering a lambda body with its first argument bound can only decrease the folded label, by the body inequality and left monotonicity under all trailing applications.

All reachable states therefore have folded label zero. A state with that label cannot terminate. These statements apply to any well-formed combination of closures from the same machine, whether or not that combination was reached from the input.

Take all the displayed Yₙ-head checkpoints after the cut. Each can be observed just as the head becomes Yₙ, leaving n dummy arguments and one continuation. The environment machine implements exactly this spine, possibly with variable indirections. Infinitely many head closures have finitely many labels. Choose n < m whose heads have the same label.

Replace **only the head** of checkpoint n by the head closure from checkpoint m. Preserve all arguments of checkpoint n. The folded label is unchanged, hence zero. But Yₘ discards all n+1 available arguments and stops at Yₘ₋ₙ₋₁, a lambda. Contradiction. ∎

This result is about the stated compositional certificates. It does not preclude other finite proof languages, additional transformations before analysis, or an invariant that directly relates a head closure to its stack. Indeed, the induction above is finite.

## What the prover discovers

[balance.py](../balance.py) does not compare the input to P. It tries a bounded prefix, splits the term as H A B and checks the following head reductions with distinct opaque symbols x, y, z and dᵢ.

    A z →* z                     B z →* z
    H x y →+ x y (H U V)
    U z →* x z p₁ … pᵣ           V d₁ … dᵣ →* y

Here U and V may depend on x and y, r ≥ 1 and the extra pᵢ are arbitrary. Evaluation stops before inspecting any opaque head, so substitution of arbitrary closed terms preserves the witnessed prefixes. At round n there are rn extra arguments. The left update adds r per layer and the right update removes r per layer. The base cases pass on the head argument. This gives the general divergence rule. The impossibility theorem above only needs the concrete width-one example.

Run `python3 balance.py` and compare the symbolic step counts with [the saved witness](../results/balance.json). The structural argument, rather than any finite series of solver failures, establishes the lower bound.
