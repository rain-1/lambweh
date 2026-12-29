# When the arity grows forever

*Lambweh note 250 · [checker](../heads250.py) · [panel](../results/round219/remaining47_247.csv)*

**Rows 170 and 264 diverge at weak head.** Use ordinary call by name without η.

    01000101101010000101100000000001111110011011010    (λu.u u u) G
    01000110011010000101100000000001111110011011010    (λu.u (u u)) G

The fourteen landmarks of [note 245](245-heads.md) suggested looking for a fifteenth. We can bypass that question. The useful invariant is a profile of the *next* arity when the current arguments run out. Two arities may be large, yet their difference stays in a tiny interval.

## Calculus

Use compatible β contractions for ordinary arrows. Write ↝ for reaching a term with possible trailing operands. Use fresh binders in every definition.

    K(t) = λw.t                 B(t) = λc d.t (d c)
    H(t) = K(K(B(t)))          G = λx.x H(x) x
    Q₀ = G G                    Qₙ₊₁ = λx.B(Qₙ) (x G)

    L(x) = G x                  T(x) = x G
    W(x) = T(L(x))              M(x,y) = x y G
    J(x) = M(L(x),x)

    R₀(a) = L(a)
    Rₖ₊₁(a) = λx.Rₖ(M(x,a))

The two programs reduce to L(Q₀) by [note 230](230-grade.md). The finite bridge below gives L(Q₀) ↝ J(Q₃). Thus it suffices to prove J(Q₃) divergent.

Here are the ordinary R laws, with X = Rₖ(a).

    T(X) → Rₖ₋₁(W(a))                                     k ≥ 1
    M(X,y) → Rₖ₋₂(W(M(y,a)))                              k ≥ 2
    M(X,y) → W(M(y,a))                                    k = 1
    L(X) → Rₖ₋₂(Rₖ₋₂(W(Rₖ₋₁(J(a)))))                       k ≥ 2

The first three follow by substitution. For the last, X H(X) X gives Rₖ₋₂(X (B(X)) G) because H(X) a G reduces to B(X). Now B(X) a G reduces to X (G a), which gives Rₖ₋₁(J(a)). At the bottom we need only

    L(R₁(z)) ↝ z                   L(R₁(R₁(z))) ↝ z.

The finite open replays below check both.

For k ≥ 4 put q = Qₖ₋₁. The Q laws are

    M(q,y) → Rₖ₋₂(W(T(y)))
    L(q) → Rₖ₋₂(Rₖ₋₂(Rₖ₋₂(W(Rₖ₋₁(Qₖ))))).

Indeed Qₙ x reduces to Rₙ(x G) by induction. Thus the first equation follows, and q H(q) q gives Rₖ₋₂(M(q,K(B(q)))). The M law gives the second R with seed G (B(q)) G. For the third, G (B(q)) reduces to q c where c = λx.q (x H(B(q))). Then c G reduces to q (B(B(q))), hence to Rₖ₋₁(Qₖ) since B(B(q)) G reduces to Qₖ. This explains all **three** copies.

## A finite grammar with integer indices

All nonpositive indices of the profile letters A, B, C, D, E mean the same class Z. A profile B below is a type, distinct from the explicit term B(t). These are syntactic derivations. Read each line as permitting the displayed term at that type. For positive i the canonical forms are

    Aᵢ    Rᵢ(Aᵢ₋₂)
    Bᵢ    Rᵢ(Aᵢ)
    Cᵢ    Rᵢ(Aᵢ₋₁)
    Dᵢ    Rᵢ(Bᵢ)
    Eᵢ    Rᵢ(a) where a has type Aⱼ or Cⱼ for j ≤ i,
          or a = Qᵢ₊₁ when i ≥ 2.

Thus A, B and C embed in E at the same index. The following additional formation rules permit suspended operations. For a Z first argument, L, T and M (any second argument) give Z. Otherwise i is positive.

    L(Eᵢ)                    Bᵢ₋₂
    T(Bᵢ)                    Aᵢ₋₁
    T(Aᵢ)                    Eᵢ₋₁
    L(Qᵢ₊₁)                  Dᵢ                 i ≥ 2

    M(Aᵢ,Aⱼ)                 Eᵢ₋₂               −3 ≤ j−i ≤ 1
    M(Cᵢ,Aᵢ₋₂)               Eᵢ₋₂
    M(Qᵢ₋₁,Bᵢ₋₂)             Eᵢ₋₂               i ≥ 4
    M(Bᵢ,Aᵢ₊₂ or Cᵢ₊₂)        Cᵢ₋₂
    M(Dᵢ,Qᵢ₊₁)               Cᵢ₋₂               i ≥ 2

Consequently W(Eᵢ) has type Aᵢ₋₃. J applied to Aᵢ or Cᵢ has type Cᵢ₋₄. J(Qᵢ₋₁) has type Cᵢ₋₄ for i ≥ 4. In particular J(Q₃) has type Z.

## Why the rules close

Check each operation on a canonical first argument. For positive output index the displayed reductions give the specified canonical form. At zero they give another Z expression or a demanded Z prefix.

* For T the new seed W(a) has type Aᵢ₋₃ on B inputs and Aᵢ₋₅ on A inputs. If i = 1 the outer R₀ is L on Z.
* For L on E with i ≥ 2, J(a) has type C at index at most i−1, even for the exceptional seed Qᵢ₊₁ of grade i+2. Thus Rᵢ₋₁(J(a)) has type Eᵢ₋₁. Applying W produces Aᵢ₋₄. The two outer copies of Rᵢ₋₂ give Aᵢ₋₂ and then Bᵢ₋₂. At i = 2 these copies are L on Z. At i = 1 the seed is Z or reduces to R₁(Z) by the A₁ and C₁ clauses. Use the respective bottom laws.
* For L on Qᵢ₊₁ the innermost Rᵢ₊₁(Qᵢ₊₂) is Eᵢ₊₁. Its W is Aᵢ₋₂. The three Rᵢ give Aᵢ, Bᵢ, Dᵢ.
* For M on two A inputs, the inner pair after swapping is (Aⱼ,Aᵢ₋₂). The difference d = j−i becomes −2−d, reflecting the interval [−3,1] onto itself. Hence the inner M has type Eⱼ₋₂ and W gives Aⱼ₋₅, low enough for the new Eᵢ₋₂. For the C input the swapped pair is (Aᵢ₋₂,Aᵢ₋₁), at difference one. In either case a nonpositive first index of the inner pair suffices immediately. For i ≤ 2 the W is Z and any outer R₀ preserves Z.
* For M on Q the seed W(T(Bᵢ₋₂)) has type Aᵢ₋₆, as required.
* For the last two M rules, the swapped pair is respectively (Aᵢ₊₂ or Cᵢ₊₂,Aᵢ) or (Qᵢ₊₁,Bᵢ). Each gives Eᵢ. Thus W gives Aᵢ₋₃, exactly the seed of Cᵢ₋₂. At i ≤ 2 this W is Z, sufficient again.

Positive canonicalization now follows by induction on the finite typing derivation. Canonicalize only the first argument of an operation and apply the checked equation. The resulting outer constructor is already canonical, regardless of suspended computations inside its seed.

Suppose a Z expression reaches a lambda. Minimize its weak-head cost, then its derivation size. If its outer operation takes a Z first argument, that argument is demanded, with no greater cost and smaller derivation. Otherwise canonicalize the positive first argument compatibly, including the positive seed in the bottom case if needed. These contractions cannot increase finite cost by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Now each indicated operation on a canonical argument starts with a forced head contraction. Subsequent compatible contractions and discarding trailing operands cannot increase cost. We get a Z expression of strictly smaller cost, a contradiction.

## Finite checks and scope

Run `python3 -B heads250.py`. The bridge interpreter uses the equations of [note 245](245-heads.md) with R₁(z) x → G (x z G). It records a partially applied B(t) as the closure λd.t (d c) after receiving c. For the common start and the two open bottom laws the target prefixes occur at machine indices 235, 15 and 36. These are interpreter indices, not β costs. The open probes stop before consuming the variable, so substitution is unrestricted. The panel recognizer searches for the common start on a demanded spine. The unbounded grammar proof is handwritten. No claim about the exact future landmark sequence is needed.
