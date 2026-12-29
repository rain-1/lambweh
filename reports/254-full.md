# How many constant binders can a copier swallow?

*Lambweh note 254 · [recognizer and finite checks](../full254.py)*

**Row 296 reaches a lambda but has no full β-normal form.** Its 47 bits are

    01000110100000011100001111001010111100011011010
    (λa.a a) (λx y.x (λc.x (x (λd.c) y c)))

Use ordinary call by name for weak head, and full β reduction without η. Write K(t) = λd.t with d fresh. Introduce

    G(x,y) = λc.x (x K(c) y c)
    F x y = x G(x,y)
    H t = F (t t)
    U(z) = G(H,z).

The input reduces to F F. Since F K(c) y reduces to c, G(F,y) reduces to H. Thus for arbitrary y,z,d

    F F y z d →* F H z d →* H U(z) d →* U(z) U(z) G(U(z) U(z),d).

The last step abbreviates expansion of H and F. We will prove that U(z) U(z) on any further argument never reaches weak head normal form. Opening the three binders on fresh names proves the stated full negative by confluence. Equivalently a normal form applied to fresh variables always normalizes.

## A sharp transition

Call any U(z) level zero and put G(T,z) at level i+1 whenever T is level i. The z terms at each occurrence can be completely arbitrary. Write Tᵢ for any such term, and let aᵢ = 4·2ⁱ.

For arbitrary t,y and j ≥ 0,

    Tᵢ K^(aᵢ+j)(t) y   →* K^j(t)
    Tᵢ K^(aᵢ−1)(t) y   →* t G(t,y).

**Divergence theorem.** If t has level m ≥ i and 0 ≤ k ≤ aᵢ−2, then Tᵢ K^k(t) y diverges at weak head. The next k gives an expression t G(t,y) with a weak head lambda but diverging on any additional argument. Indeed a level term applied to one argument always exposes a lambda, by induction on its level. The divergence on a second argument follows from the theorem with levels m and m+1.

## The base and the doubling rule

For X arbitrary put w = X G(X,z) X. Since H K(X) z X reduces to w,

    U(z) X y →* w w G(w w,y).

Plugging in X = K^k(t) gives the following table. Ellipses indicate omitted trailing operands.

    k = 0       t G(t,z) t …
    k = 1       t K(t) (t K(t)) …
    k = 2       t t G(t t,y)
    k = 3       t G(t,y)
    k ≥ 4       K^(k−4)(t).

One level higher the calculation factors through the previous level twice. With S = Tᵢ and a = aᵢ,

    G(S,z) K^k(t) y → S (S K^(k+1)(t) z K^k(t)) y.

When k ≥ a, the inner S leaves K^(k+1−a)(t), which consumes K^k(t) to give K^(k−a)(t). We are left with S K^(k−a)(t) y. This proves both transition equations by induction, including k = 2a−1.

## Why the recursive demands are safe

For arbitrary X,y, a term Tᵢ X y reduces to X with **at least one** further argument. For U this is the w equation. For G(S,z), first apply the induction to S (S K(X) z X) y. The resulting prefix is S K(X) z X with extra operands. Apply induction again to S K(X) z. K(X) drops the first operand, leaving X in operator position with at least the displayed X still pending.

We prove by induction on i that every instance in the divergence theorem reduces to a term with **another such instance as its operator prefix**. Each path starts with an actual head contraction. At level zero the first three table entries suffice. The next levels are m and either m or m+1, the new k is zero or one, and aₘ ≥ 4.

For level i+1 consider the factorization above, with m ≥ i+1 and k ≤ 2a−2.

* When k ≥ a the reduced S call is itself an instance with k−a ≤ a−2.
* When k ≤ a−3 demand the argument of the outer S by the preceding lemma. Its prefix S K^(k+1)(t) z is an instance with k+1 ≤ a−2.
* When k = a−2 the inner S gives t G(t,z), followed by K^k(t). Demand it via the outer S. This gives an instance with levels m and m+1 at index zero.
* When k = a−1 the factorization gives S (t K^k(t)) y. Demand its argument. At least one further operand is present, so t K^k(t) with that operand is a new instance at levels m,m. Here k = a−1 ≤ aₘ−2 because aₘ ≥ 2a.

In these cases the load can move to a higher level. Induction only proves a finite reduction to another instance. To conclude, assume some instance has finite call-by-name cost to its first lambda and choose one minimizing this cost. The forced first step decreases it. Subsequent compatible contractions cannot increase finite cost by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence), and neither can discarding trailing arguments. The resulting instance contradicts minimality. Taking i = m = k = 0 settles the source.

## Replay and scope

Run `python3 -B full254.py`. The finite checks replay the opening equations, the base calculation with open operands and recognition at several levels. The doubling and descent arguments are mathematical. The recognizer looks for F F and for literal level terms satisfying the divergence inequality on a demanded spine. Search depth and syntax size are bounded. Failure to recognize an input says nothing about its normalization. In particular this does not settle row 42, whose operator discards the middle argument of a different three-argument application.
