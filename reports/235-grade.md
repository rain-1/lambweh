# Two composition pumps, one under 149 openings

*Lambweh note 235 · [Replay](../grade235.py) · [Panel](../results/round219/remaining47_232.csv)*

**47-bit rows 370 and 548 reach weak head but have no full β-normal form.** Start with 548.

    01000110100001100110010110000000011110011101010
    (λu.u u) F
    F = λx.x (x (x B x))
    B = λx y z.x (y z)

Use β without η. Every binder occurs, so by the [nonerasing theorem](34-nonerasing.md) it suffices to exhibit any infinite reduction. This lets us keep just one operand of F's expansion.

## The pump

Write U(x) for B x reduced once, and C(x,y) for the composition λz.x(y z). Then U(x) y reduces to C(x,y), and C(x,y) z reduces to x(y z).

Call an operator unary here if it is U(x) for any x, or a composition of two unary operators. Call an operator a wrapper if it is U(x) with x unary, or a composition of two wrappers. A prefix over t means t itself or C(a,p) for an arbitrary a and a prefix p over t. A unary prefix additionally requires every such a to be unary.

* Applying a unary operator to t gives a prefix over t. Applying a wrapper gives a unary prefix over t. Both facts follow by induction, applying the right component of a composition first.
* If p is a unary prefix over t, then p B reduces to a prefix over t B. Expand its composition nodes from the right and use the first fact.
* If the rightmost leaf of a composition A is F, then A x reduces to a term containing F x. Each outer composition simply encloses that call in another application.

Now suppose v B reduces to a prefix over C(A,D), with A ending at F and D a wrapper. Then F v reduces in one step to a term containing (v B) v. Peel the prefix in operator position to expose C(A,D) v, then A (D v). This contains after reduction **F p**, where p is a unary prefix over v. Crucially p B again has the required prefix over the *same* C(A,D). This proves the infinite reduction by induction. We never need to compute how large p gets.

## A growing sequence of wrappers for row 370

    01000110100001011001011000000001111001110101010
    (λu.u u) G
    G x = x (x B x) x

This source also uses every binder. Here is a different pump. Write brackets for composition, with the first letter outermost, and let superscripts count iteration. Set

    A = [U²(G), U²(G), G]       R = [U(A), U(B)]
    y₀ = [U(A), U(R)]
    yₙ₊₁ = [Uⁿ(yₙ), yₙ, B].

We show that G U(yₙ) has a reduct containing G U(yₙ₊₁). The replay detects an application of G to precisely U(y₀) in the evaluation of G G, before any opening. This suffices to start the induction.

First, yₙ w reduces to a composition with prefix Wₙ and final letter Uⁿ(w), where W₀ is the two-letter list A,R. Indeed y₀ w reduces to [A,R,w]. Since y₁ w reduces to y₀ (y₀ (U w)), W₁ repeats W₀ twice. For n≥1 prepend Uⁿ⁻¹(yₙ) to Wₙ to obtain Wₙ₊₁, by expanding yₙ₊₁ w as Uⁿ(yₙ) (yₙ (U w)). These are right-associated compositions. In particular every Wₙ ends in A,R.

Now abbreviate y=yₙ. Expanding G U(y) gives a term containing

    (y (U²(y))) U(y).

Indeed U(y) B gives [y,B], which on U(y) gives y (U²(y)). The outer U(y) turns the result into a composition, applied to the final U(y). By the prefix law this contains after reduction A (R t), where

    t = [Uⁿ⁺¹(y), U(y)].

This follows by applying the last letter Uⁿ⁺²(y) to U(y). Expand A to expose G (R t), and reduce R t to v=[A,B,t]. Expand G v to expose v B. But v B reduces to A (B (t B)), containing G U(t B), and

    t B →* [Uⁿ(y), y, B] = yₙ₊₁.

This closes the induction. Every round has a genuine contraction. No bound on n was assumed.

## Finding the witness

Run `python3 -B grade235.py`. The checker uses the two composition rules above and the literal equations B x → U(x) and F x → x (x (x B x)). It evaluates applications by first obtaining values for the two children and then applying the rules recursively, with memoization. It can stop on the very first witness, including one inside an operand of a pending call. In particular at F v it evaluates v B first and checks the pump condition before attempting the rest.

A single marker represents any variable-headed term. Applying the marker returns a marker. This records the actual neutral application while forgetting its name and payload. The equations never inspect the payload or compare rigid names. Consequently any completed cached derivation works for all realizations of the markers by induction on its construction. Matching the pump only uses constructor tags. A marker cannot masquerade as F or U.

For 370 replace the F equation with the G equation above. The successful seed is node 12 with 37 interned nodes. The same algorithm checks for the other pump as well.

Starting at F F, whenever a value is obtained, apply it to a fresh variable and continue. This is safe because strong normalization is preserved by application to a fresh variable, which only renames a binder if a head redex is exposed. The successful run has made **149 openings** when it finds the witness. The interning table then has 13,272 nodes, and node 13,261 is the C(A,D) at the base of the prefix. The search budgets limit discovery only. No recursion-limit failure is evidence for a verdict. The proof uses a finite computational witness and handwritten induction, without Lean verification.
