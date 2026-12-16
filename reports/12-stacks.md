# Seven proofs by forcing a prefix

*Lambweh note 12 · 16 December 2026 · BBλ(42)*

These seven [42-bit holdouts](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit#gid=1544675322) have no full beta-normal form. The arguments use call-by-name head cost. Application associates left. Each section defines its own F. K x denotes the syntax λu.x with u fresh. A superscript on a template means nesting. A suffix in square brackets with an exponent means repeated separate stack arguments.

We use one principle throughout. From a term with finite head cost, a genuine head contraction strictly decreases the cost. Internal beta contractions and taking a forced operator prefix cannot increase it, by [note 4](04-replacing-a-stack.md). A sequence of rounds each containing a genuine head step is therefore impossible if it continues forever. Auxiliary calculations may contract internal redexes deliberately. None require eta contraction.

## #145 · An identity hidden under 31 steps

The term reaches F F F, where F x y →* x y (x x (K y)). Define

    L(x) = F (K x)         L = L(F)         A = F L
    U(x) = F F (K x)       W(y) = L L (K y).

Head contraction and simplification give

    L(x) z →* x (x (K z))
    U(x) →* L(x) U(K x) →* x (x (K U(K x))).

Consequently U(K x) reduces to x, U(F) to A and U(A) to A (A (K A)). The key identity is

    W(K x) →³¹ x.

Here is a short way to audit the endpoint. Write V = L(L), with L in the argument denoting the fixed term F (K F). Then L L reduces to F V. With t = K²x we get

    F V t →* V t (V V (K t)).
    V t →* L (L (K t)) →* F (L(L(K t))).

Equivalently, follow the symbolic spine mechanically. The first 27 head contractions of L L (K²x) expose K⁴x with four arguments. The next four discard all of them. [The checker](../nf_families.py) substitutes an opaque atom for x and executes exactly 31 head contractions.

For arbitrary y,

    A y →* L y W(y)
        →* y (y (K W(y))) (L(y) L(y) (K W(y))).

So A y forces y. At y = K A, the first constant drops its operand. Also L(K A) z reduces to A. The resulting term reduces to A (A (K W(K A))) and hence A (A (K A)). This forces A (K A) again at smaller cost. Finally F F F reduces to F U(F) U(U(F)), hence to F A U(A). This forces A U(A), then U(A), then the cycle just proved.

## #164 · The function that keeps its first argument alive

Here F x y →* x (x (x y) (K y)). Set G = F F and P₀ = G, Pᵢ₊₁ = F Pᵢ. The initial term M = F F F reduces to F A with A = F G (K F). It returns a lambda. We show that reading its body requires a diverging computation.

For arbitrary u, F (K u) t reduces to u, so **G (K u) reduces to F u**. In particular G (K F) reduces to G. Next

    A →* G (G (G (K F)) (K² F)) →* G (G G (K² F)).

**Forwarding lemma.** Pᵢ u v reaches u with at least two arguments, without inspecting u or v. First, put D = F (F u) (K u), Z = F u (F u (K u)) (K² u), and B = D (D v) (K v). Then

    G u v →* F D v →* D B →* F u Z B →* u (u (u Z) (K Z)) B.

For the induction step Pᵢ₊₁ u v reaches Pᵢ (Pᵢ (Pᵢ u) (K u)) v. Apply the forwarding lemma twice to reach Pᵢ u with at least two arguments and once more to reach u. All pre-existing trailing arguments survive.

Suppose G x y has finite head cost with x = Pₙ. In the displayed base calculation the prefix x (x (x Z) (K Z)) B forces Z with at least two arguments by repeated forwarding. But

    Z = Pₙ₊₁ (Pₙ₊₁ (K x)) (K² x).

Forward once to reach Pₙ₊₁ (K x) with at least two arguments. Use the intermediate stage of the induction step to descend to P₁ (K x) with at least two arguments. This reaches

    G (G (G (K x)) (K² x)) v

for some v, keeping any suffix. Forward once. This exposes G (G (K x)) (K² x) with more arguments. Inside it G (K x) reduces to F x = Pₙ₊₁. We have forced **G Pₙ₊₁ (K² x)** at strictly smaller finite cost. This is impossible by induction on that cost.

Finally, F A applied to a fresh variable forces A with one argument. The reduction of A above and one forwarding step force G G (K² F). This is the impossible n = 0 case. Thus M has no normal form.

## #318 · Two discarded arguments

The term reaches F F with

    F x → x (K² x) T(x)       T(x) z → x z (K z).

Put Tₙ = Tⁿ(F). Then Tₙ z reaches F z followed by n copies of K z. For 3 ≤ j ≤ n+2,

    Tₙ (Kʲ Tₙ) →* Tₙ [Kʲ⁺¹ Tₙ]^(n+2−j) →* Tₙ.

The first step sequence spends two arguments from F and another j−2 from the n copies. The last reduction is descending induction on j, starting with zero copies. Now

    Tₘ Tₙ →* Tₙ (K² Tₙ) Tₙ₊₁ [K Tₙ]^m
          →* Tₙ [K³ Tₙ]^n Tₙ₊₁ [K Tₙ]^m
          →* Tₙ Tₙ₊₁ [K Tₙ]^m.

Start with m = n = 0. The pair keeps returning with the second index increased.

## #409 · The parity of a leftover constant

Again start at F F. This time

    F x → x (x (K T(x)))       T(x) z → x z (K² z).

Use Tₙ = Tⁿ(F). To pass from F Tₙ to the next forced prefix we need

    Tₙ (K Tₙ₊₁) →* Tₙ₊₁ [K³ Tₙ₊₁]^n →* Tₙ₊₁.

The first reduction uses F (K x) →* x. Write m = n+1. For odd j with 3 ≤ j ≤ m+1,

    Tₘ (Kʲ Tₘ) →* Tₘ [Kʲ⁺² Tₘ]^(m+1−j).

For even m the top j is m+1, giving Tₘ. Descending by two keeps this outcome. For odd m ≥ 3, j = m leaves one operand of exponent m+2. Applying Tₘ to that operand returns K Tₘ, one constant left over. Each lower odd j leaves an odd number of copies. In pairs the first yields K Tₘ and the second restores Tₘ. Thus a single exponent-three operand yields K Tₘ, but the actual number n = m−1 is even. At m = 1 there are no operands. This proves the needed reduction in every case.

Now F Tₙ takes a head step to Tₙ (Tₙ (K Tₙ₊₁)). Expose the F prefix of Tₙ, drop the suffix, and perform the finite simplification in the operand. This forces F Tₙ₊₁ at smaller cost.

## #386 and #387 · A swap changes the cancellation law

In both cases F x → x T(x), T(x) y → x B(y), starting from F F. Write C(x) = K² x. The difference is

    #386   B(x) y → y C(x) y
    #387   B(x) y → x C(y) y.

For **#386**, B(x) B(y) reduces to x B(y), since B(y) C(x) B(y) exposes C(x) with three arguments. Therefore a word X formed by nesting B and T around F, containing d letters T, satisfies

    X B(y) →* F B^(d+1)(y).

Each B cancels and each T inserts one B on the argument. Another consequence, for q ≥ 1, is F B^q(C(y)) →* y. Indeed set Z = B^q(C(y)). Unfold F Z to Z T(Z). The first B exposes T(Z) and hence Z B(C(B^(q−1)(C(y)))) T(Z). Cancel the q letters B. The head C(y) discards the two remaining arguments.

F F reaches F B(T²(F)). At round m ≥ 1 write Z = B^m(X) with X starting in T and containing m+1 letters T. Unfold F Z to Z T(Z). For i from m down to 1,

    B^i(X) T(Z)
      →* Z B(C(B^(i−1)(X))) T(Z)
      →* F B^(m+2)(C(B^(i−1)(X))) T(Z)
      →* B^(i−1)(X) T(Z).

At zero we have X T(Z). Its leading T inserts a B, so the word calculation yields F B^(m+1)(T(Z)). This is the next round.

For **#387**, put D(x) = B(T²(x)). Then

    D(x) y →* x B(B(C(y))) y →* x y y

when y is a syntactic lambda. Indeed B(B(C(y))) reduces under its binder to λz.y z, which beta-reduces to y by contracting the application of the known lambda. Each D therefore appends a copy of the operand. Write X = Dⁿ(F). F X reaches X T(X) and hence forces F T(X). This reaches X B(T²(X)) = X D(X), which forces F D(X). Start with n = 0.

## #334 · An infinite ladder of strict functions

Here S x y z →* z (x z), F x → x (x S) x. Define R(x) = λz.z (x z), R₀ = S and Rᵢ₊₁ = R(Rᵢ). Let C,D,E be R₁,R₂,R₃, P = λz.z C and B = R(F). In particular S x y reduces to R(x).

The finite conversions are

    F S = P       F P = E       F (S F) = B
    B C = E       F E = R₄.

All five sides on the left and their corresponding right sides have small common beta reducts, checked by [nf_stacks.py](../nf_stacks.py). For example F P reaches P (P S) P, then D P, then C (P C), then C D and E. For F E put U = S (S S) and V = S U. Then E S reduces to S V, E (S V) to R(V), and R(V) E to E (V E). Here V E reduces to R(U), which reduces to P under its binder. E P reduces to E C and then R₄.

Now F F reaches F (F S) F, convertible to E F, then to F (F B). For the inner argument,

    F B → B (B S) B →* R(P) B →* B (B C) →* B E → E (F E).

It suffices to rule out a normal form of F (E R₄) by confluence. F forces its argument. For positive i, Rᵢ z reduces to i nested applications of z to the seed S z. For j ≥ 1, Rⱼ (S Rⱼ) reduces to Rⱼ₊₁ because S Rⱼ discards its next argument. Thus for i,j ≥ 2,

    Rᵢ Rⱼ →* Rⱼ^(i−1) (Rⱼ₊₁).

The exponent here is iteration as a function. Every Rⱼ forces its argument, so the innermost Rⱼ Rⱼ₊₁ would have smaller finite head cost. The pair (3,4) starts an infinite ascent.

## Checks and scope

Run `python3 frontier42.py --pilot`. [nf_stacks.py](../nf_stacks.py) checks symbolic head identities and the five small conversions. [nf_families.py](../nf_families.py) matches the two triple applications and checks the 31-step identity. The recurrences above justify the infinite extension. The code does not formalize these inductions.
