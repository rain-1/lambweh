# Reading a composition word backwards

*Lambweh note 239 · [Replay](../grade239.py) · [Starting panel](../results/round219/remaining47_237.csv)*

**Rows 452, 455, 497 and 550 reach weak head but have no full β-normal form.** We seek full β-normal forms. Rows 452, 455 and 550 use every binder, so for these three by [note 34](34-nonerasing.md) it suffices to find an infinite reduction. For these three we may follow any subterm, even one deep inside an operand. Row 497 needs a separate argument because it erases operands.

    452  01000110100001100001110000001111001111100111010
    455  01000110100001100001110000001111100111100111010

The first two are (λu.u u) F, with

    F x     = x H(x)
    H(x) y  = x U(P(x,y))
    U(v) z  = [v,z]
    P(x,y)  = [y,x] for 452 and [x,y] for 455.

Brackets denote composition, outermost operator first, with a single letter denoting itself. Each composite is a lambda applying the letters to a fresh variable. Working with flattened lists is justified up to β since both associations of a composite reduce to this lambda. We can choose the flattened presentation whenever convenient. Equivalently, whenever applying a composition to an operand, just open the original grouping by β. No single letter has to be identified with its η-expansion. In particular U(v) is λz t.v(z t).

## The suffix test

Use two mutually inductive classes of finite words. Prefixes before the indicated suffix are arbitrary. A **tail** is a list of zero or more letters U(w₁),…,U(wₙ). Its payload list W is w₁,…,wₙ concatenated in order. When applying the tail to z we obtain [W,z], by peeling U from right to left.

* G ends in F followed by a tail, or H(Q) followed by a tail with Q in R.
* R satisfies G. For an F ending there must be at least one tail letter. Whenever a tail is nonempty its final payload must be in G.

Read these tests recursively on smaller subexpressions, including Q. In either class adding a prefix leaves membership unchanged. Appending U letters preserves G. We claim F X has no full normal form for every X in R **within the nonerasing fragment**. The hypothesis on the fragment is required to pass from the infinite reduction to absence of a normal form.

### Peeling an R operator

For Q in R and Z in G, the application Q U(Z) reduces to a term containing F X′ with X′ in R.

If the ending of Q is F with payload list W, we obtain F [W,U(Z)]. W ends in a G word, so the bracketed expression lies in R. If the ending is H(Q′), the subcall becomes

    H(Q′) [W,U(Z)] → Q′ U(P(Q′,[W,U(Z)])).

The new payload is in G. When Q′ is last this follows from Q′ in R. When [W,U(Z)] is last and W is nonempty, use the G word at the end of W. With empty W we have [Q′,U(Z)] and use closure under appending U. Thus induction on Q′ finishes the peel.

### The return

Starting at F X, expand once to X H(X).

* If X ends with H(Q) and a tail, this exposes Q U(P(Q,[W,H(X)])). The payload belongs to G because Q is in R and H(X) is a G ending. Apply the peeling lemma.
* Otherwise the F ending exposes F Y for Y=[W,H(X)]. Here W is nonempty and ends in a G word. Expand F Y to Y H(Y), containing H(X) H(Y), hence X U(P(X,H(Y))). Since Y ends in H(X) with X in R and has empty tail, Y belongs to R. Thus H(Y) belongs to G, and the peeling lemma applies to X.

Either way we have another F call on an R argument after at least one contraction. This gives the infinite reduction. The order of the two words in P can be chosen either way throughout the proof.

## Executable discovery of the starting call

Run `python3 -B grade239.py`. As in [note 235](235-grade.md), evaluate applications on a shared graph of values. Use the equations above, with composition applied from right to left. At each completed outer value open its body on a new rigid name. A single neutral marker suffices for all variable-headed applications, since no operation can examine their payload and neither suffix test accepts the marker as F, H or U. Previously computed applications can be replayed for any realization of the marker by induction over completed calls.

Search inside these evaluations for F X where X ends in F and at least one U, and its final U payload also ends in F followed by zero or more U. This is the simplest special case of R. The check finds the following witnesses before opening more than three binders.

| Row | Openings | Interned values | X index from zero |
|---:|---:|---:|---:|
| 452 | 3 | 83 | 82 |
| 455 | 1 | 253 | 252 |

Each hypothetical strongly normalizing program would remain strongly normalizing under reduction and under application to fresh variables. The latter follows since the fresh variable cannot contribute a redex and substitutes for a bound variable by renaming. Every subterm in this replay would then be strongly normalizing. The infinite reduction refutes that possibility. The induction is handwritten. The checker verifies the sources and finds the initial words.

## Row 550 doubles the composition length

    01000110100001100110010110001000000111001111010
    (λu.u u) L
    L x = x (x (x I R(x)))
    R(x) y = [y,x]
    I = λz.z

Here we allow **η contractions as proof shortcuts only**. In fact if a term has finite maximum β-reduction length m, η contraction cannot increase it. To see this, induct on m. After contracting λz.t z to t, consider any proposed β step. If the step acts on t as the operator newly exposed by η, contract the original abstraction on the same operand, obtaining the proposed redex, then take the step. Otherwise the β step already existed and can be taken first. The resulting term reaches the proposed answer by contracting the residual copies of the η redex (possibly zero). All these residuals are still valid by capture avoidance. The induction hypothesis applies to each of them since a β step has already reduced the bound. This proves the assertion, including the base case where no β step can be proposed. We use only forward β and η contractions below. A sequence with infinitely many β steps excludes strong β-normalization and hence, for this nonerasing source, full β-normalization.

Let P denote any nonempty composition tree of L letters. Then P I contracts to I, by induction using L I →* R(I) →* I. Also R(P) I →* P. Directly expand L to obtain

    L P      →* P (P R(P))
    L R(P)   →* [[P R²(P), P], P]
    L R²(P)  →* W(P) = [[[R³(P), P], R(P)], R(P)]
    W(P) I   →* [P [P,P], R²(P)].

For the last identity the two innermost right actions give R(P) (R(P) I) →* [P,P]. Apply P to this and finally R³(P). These are the symbolic calculations checked in `doubling`.

First, L L contracts to L (L R(L)). Use the second and third identities inside that expression to obtain L [[W(L),L],L]. Expanding the outer L exposes the subterm [[W(L),L],L] I, which contracts to W(L) I, hence exposes **L [L,L]**.

Now if P contains at least two letters, L P reduces to P (P R(P)), containing L (L R(P)) by opening the two compositions. The inner L R(P) contains after reduction P R²(P), itself exposing L (L R²(P)). By the third identity this gives L W(P), whose expansion contains W(P) I. The fourth identity therefore exposes P [P,P], hence **L [P,P]**. Every round doubles the number of letters. We may choose to keep [P,P] as a single composition tree throughout the next round. No expression needs to be expanded by η.

## Row 497 and the cost of erasing constants

    01000110100001100101100000000001100111111011010
    (λu.u u) A
    K(t) = λw.t
    J(t) = λz.z t
    D(t) = λd e.e(t d)
    A x  = x (x K²(D(x)) x)

This source erases arguments, so an infinite reduction alone would prove too little. Instead we will expose successively more occurrences of J, each a lambda with a **rigid** head. Put B₀=A and Bₙ₊₁=D(Bₙ). The key equations are

    Bₙ u →* Jⁿ(A u)
    A K(t) →* t
    A J(t) →* J(t t)
    Jⁿ(t) Jⁿ(t) →* t t.

The first follows by induction from D(v) u → J(v u). For the third, expanding A gives J(t) (J(t) K²(D(J(t))) J(t)). The outer J passes t to the expression in parentheses. The inner J passes t to the double constant, and the next operand J(t) consumes the second constant. We get D(J(t)) t →* J(J(t) t) →* J(t t). The fourth follows by cancelling a pair of J wrappers at a time. The replay checks these local reductions using fresh markers.

A A → A (A K²(B₁) A) →* A B₁. For n≥1 write B=Bₙ and V=Bₙ₊₁. Then

    A B → B (B K²(V) B)
        →* Jⁿ(A (Jⁿ(K(V)) B))
        →* Jⁿ(A (B Jⁿ⁻¹(K(V))))
        →* Jⁿ(A (Jⁿ(A Jⁿ⁻¹(K(V))))).

The innermost A Jⁿ⁻¹(K(V)) reduces to V at n=1 and J(V) at n≥2 by the third and fourth equations. Denote the result by T. For n positive, A Jⁿ(T) reduces to J(T T), hence J(V V). Consequently

    A Bₙ →* Jⁿ⁺¹(V V) →* J²ⁿ⁺²(A Bₙ₊₁).

Here the last exponent is 2n+2. A finite normal form of J(t) must contain a strictly smaller normal form for t since the head z cannot erase its operand. By confluence the return forces an infinite strict descent of normal-form sizes if A B₁ normalizes. This excludes a full normal form, while the first return already explains the weak-head answer.
