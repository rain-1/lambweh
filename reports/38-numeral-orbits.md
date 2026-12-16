# Exponentiation without building the exponent

*Lambweh note 38 · Weak head and full beta normalization at 44 bits*

Consider the two programs below. Here 2 is a Church numeral, D x = x x, and application associates to the left.

    U x = x (x 2) (x x)
    D U → U U → U (U 2) (U U)

The last argument is a copy of the computation we started with. **The program reaches a lambda, yet has no beta-normal form.** Each fact has a short proof. The interesting part is how an automated search can infer the first one without expanding the arithmetic.

## Two classes, one missing product

Use beta convertibility throughout. Let N be the positive Church numerals, where Cₙ f x = fⁿ x. For a fixed closed generator F let O be its positive composition powers, represented by λz.Fᵏ z for k ≥ 1. We require F itself to be a lambda, so the first power reduces to a copy of F up to alpha-renaming.

The [inference procedure](../church_sets.py) checks that F = λx.M is in beta-normal form, M has head x, and M is built by application from x and positive Church literals. These conditions imply two useful closure properties.

* Substitute a numeral for x. Every application still denotes a numeral, since Cₘ Cₙ reduces to C_(n^m) for positive m,n.
* Substitute a neutral normal form for x. All replaced occurrences have a variable at their head, so no redex is created. The result is again a neutral normal form. Thus any finite iteration on a fresh variable normalizes, and every member of O has a normal form.

We now have three entries of an application table.

| Function class | Argument N | Argument O |
|---|---|---|
| N | N | O |
| O | N | to infer |

A numeral acting on a positive iterate multiplies the iteration count. A positive iterate acting on a numeral stays in N by the first closure property.

To fill the last square, give x class O and try to classify M using **only the other three squares**. If this yields N, then F applied to any iterate gives a numeral, and every subsequent application of F preserves that class. If it yields O, the same induction stays in O. Either success proves the missing rule without circular reasoning. Failure leaves the square unavailable. For instance U above needs the missing square to type x x. Even so, U (U 2) belongs to N by the three established rules.

A numeral applied to any single argument has a lambda reduct. For a full proof the procedure accepts this shortcut only when the argument is a variable, which leaves a normalizable body. Existence of a lambda reduct implies weak-head termination by standardization. Full normalization implies the same weak-head conclusion. The procedure never needs the value of the exponent.

## The other verdict

Every binder in U U uses its parameter. The non-erasing normalization theorem used in [note 34](34-nonerasing.md) says that a weakly normalizing lambda-I term is strongly normalizing. The displayed return gives an infinite beta reduction by repeating inside the surviving copy. Thus U U has no normal form. The [search](../church_sets.py) also recognizes this obstruction when a bounded spine reduction of a non-erasing term reproduces its source through applications. The non-erasing hypothesis matters. An arbitrary subterm could be discarded. The test is specific to full normalization.

## Trying a different order

Three late full-normalization goals also admit a finite evaluation with a very different allocation pattern. The [eager checker](../eager_nf.py) interns closures and evaluates both children of an application before applying a known lambda. It quotes a lambda by probing its body with a fresh variable. This is a positive test only. Failure includes the case where an unused argument diverges.

For the existence question, all already normalized neutral expressions can be represented by one atom. A variable introduced during quotation stays rigid for that entire check. An application headed by a rigid variable can join this class once its argument has also been shown to normalize. None of these applications can turn into a beta redex during that check. By induction over completed calls, an abstract lambda represents a lambda reduct with the recorded environment, and an atom represents an expression reducible to a neutral normal form. Quotation under a binder and the neutral-argument check then justify the full result. This abstraction discards the actual normal form and its size. It would be inappropriate for measuring normal form size or call-by-name steps.

The three runs allocated 419, 425 and 1,009 node slots including the atom. The last input was `01000110100001100110000001110000111100111010`. The choice of evaluation order was inspired by [Limb's positive demand evaluator](https://github.com/bVidDa/Limb/blob/d684526ef4251484065b0332c2cf70b672a81344/crates/limb-prove/src/demand_pos.rs).

## Checking

    python3 -m unittest test_44.Methods44.test_lazy_split test_44.Methods44.test_eager
    python3 finish44.py

The second command replays the 16 proofs complementary to the pinned Limb census, including two numeral-class proofs. In the full 44-bit archive, the class method contributes 25 full and 14 weak-head goal proofs. These counts depend on the order of the search.
