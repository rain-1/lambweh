# The exception starts the computation over

*Lambweh note 45 · Full divergence without deciding the five-layer return*

The tenth [original holdout](../results/frontier44.csv) is
`01000110100001011000011100000011110011101010`. It takes 27 weak-head steps to reach a lambda. **It has no beta-normal form.**

The delays in [note 44](44-suffix-orbit.md) made it tempting to try to prove that five layers never return. We can allow every layer to return. The key is that even a state that escapes the main invariant restarts the very computation that led into it.

## The family

Use any closed F with positive head reductions on fresh variables

    F x    →⁺ x (T x) x
    T x y  →⁺ x (λa b. y (a b)).

T x denotes the actual first operand in the first reduction. In the λI fragment, where every binder uses its argument, any term that beta reduces to a context containing F F lacks a normal form. It suffices to construct an infinite sequence of nested F contractions by [the λI argument](34-nonerasing.md#the-permission-to-look-anywhere). The program above takes one step to F F. The two laws each take one contraction.

The word calculation of [note 44](44-suffix-orbit.md#why-a-nested-call-matters) uses precisely these laws. The second law ensures that T x represents x followed by the box builder B. Starting at F F, the 32nd letter action finds a nested call with argument Z [[Z]] where Z ends in F. This gives the initial pair (0,p₁(I)), where I is the identity action. The finite prefix is recomputed by [the prover](../restart.py).

## The machine

Recall that n counts layers of boxes before we expose an F. The action f records the part to the right of the last exposed F. Write pᵢ(g) for left multiplication by the projected word (i,g), and L(g) = p₀(g). Juxtaposition of actions is composition with the rightmost acting first. B adds one to depth. The product law of note 44 says

    pᵢ(g)(m,h) = (m,h)                  if m ≤ i
               = (i,g pₘ₋ᵢ₋₁(h))          otherwise.

We have pᵢ(g) pⱼ(h) = pⱼ(h) for j ≤ i, and p₁(g) B = B L(g). The first identity follows from associativity of word concatenation, the second by evaluating both sides on an arbitrary pair. One transition selects a new F call below the current one.

    (0,f) ↦ f(0,f B)
    (1,f) ↦ f(0,f p₁(f))

Each transition spends at least one real beta contraction. At depth two or higher these equations would no longer justify continuation. We prove that those depths are never reached at transition boundaries.

## A small grammar

Let g be either I or p₁(q) for **arbitrary** q. Put D(g) = B L(g) B. For j = 0 or 1,

    D(g)(j,h) = (1,g pⱼ(h)) = (1,pⱼ(h)).

Call an action safe if it can be built by the following finite grammar. S and T independently denote already safe actions. In each production D means a choice of D(g).

    S ::= D p₁(D) | L(T) | D L(T) | T B | T pᵢ(S′)

In the last production S′ is another safe action and i is any nonnegative integer. The grammar describes expressions for actions. An action can be safe via an expression different from its machine simplification.

**Claim.** A pair of depth zero or one with a safe action steps to another such pair or to (1,p₁(q)) with arbitrary q.

In either transition the action supplied to f is safe by the final two productions. Read the trailing operations of f from right to left until reaching one of its first three productions. A B preserves safety of the action carried by the pair. A pᵢ(S′) either leaves the pair alone or changes its action to S′ pⱼ(h) with h safe. Intermediate depths may be large.

* L(T) restores depth zero with a safe action by this same product rule.
* D L(T) first does that and then yields (1,L(h)) with h safe.
* D p₁(D) on a depth-zero pair gives (1,L(h)) again. On positive depth the inner p₁(D) gives depth one, with some action q that we need not control. D then gives (1,p₁(q)).

The third case is the only escape.

## The restart

An escape takes one step to (0,p₁(p₁(q))), because p₁(q) fixes every depth-zero pair and p₁(q) p₁(p₁(q)) = p₁(p₁(q)). This is the same shape as our initial state. For either permitted g we now have the three transitions

    (0,p₁(g))
    (0,B L(g))
    (1,D(g))
    (1,L(D(g) p₁(D(g)))).

The last action is safe by the first and second productions. This proves the claim needed for an infinite computation. A safe state either continues inside the grammar or returns to it in finitely many steps. No termination assumption about a hidden suffix is involved.

## Check and limits

    python3 survey.py full --term 01000110100001011000011100000011110011101010
    python3 -m unittest test_restart test_suffix_orbit
    python3 advance44.py --discover

The checker requires λI for the whole goal, a closed self-application after a bounded head prefix, the symbolic laws, and the projected seed. It also recognizes nested occurrences and implementations with extra beta work. It rejects this argument for weak head. The delay question for five layers remains open as a separate problem. This is a mathematical schema checked by Python, with no Lean formalization claimed.
