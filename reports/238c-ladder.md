# The subterm that passes on its own obligation

*Lambweh note 238c · [Symbolic checks](../ladder238.py) · [47-bit panel](../results/round219/remaining47_237.csv)*

**Row 222 has a weak head but no full β-normal form.** We use β-reduction without η.

    01000110001100001000110100000011100111001111010
    (λa.a (λb.a)) U
    U = λa.(λb.b b) (λb c.b (b (a c)))

Write K(t) for a constant abstraction and S = U U. The program contracts to U K(U). Since the inner abstraction then simplifies to M = λb c.b (b U), the result reduces to M M. Under the first binder this gives M (M U), where M U reduces to K(U S). Thus the source reduces to K²(U S). From now on every binder is used, so an infinite reduction inside U S suffices by the [nonerasing theorem](34-nonerasing.md).

## Three observations on a single expansion

Define L(x) = λb c.b (b (x c)) and R(x,y,t) = x y (x y (x t)). Then

    U x y   →* L(x) (L(x) (x y))
    U x y z →* R(x,y,R(x,y,x z)).

The second identity follows by opening both L applications. In particular this expansion contains the nested term x (x z). We need three consequences.

* At x = U the call S y z therefore contains U (U z) after reduction.
* At x = S the expansion of U S y z contains S y (S (S z)).
* At x = U a, the expansion contains U a (U a z). Reducing this subterm by the **first** identity exposes a (U a z).

All calculations apply under fresh binders. For example, U x already reduces to a two-binder abstraction with the second displayed body. No argument is being invented to force a call.

## The hereditary property

Say a has property P if for every t, a t reduces to a term containing U (U t). The first observation shows P for S y regardless of y. If a has P then U a b has P for any b. Indeed U a b t contains a t after the expansion, and the same property applies there.

Now start at U (U a) for any nonerasing a with P. Under the two binders the third observation gives a (U a z). By P we have a new subterm

    U (U (U a z)).

Its new parameter U a z still has P. Each round performs genuine contractions and the argument can repeat under the newly opened binders. Thus this entire family has no full normal form.

For the source use the second observation under the binders of U S. Apply P for S y to its operand S (S z). This exposes U (U a) with a = S (S z), which itself has P. The infinite reduction starts here.

Run `python3 -B ladder238.py`. The finite checks exercise the opening, both identities and each subterm inclusion. The recognizer checks the source opening and also recognizes a family of hereditary parameters in nonerasing cores. Filtered 49-bit row 240 is the padded copy. The unbounded induction is handwritten.
