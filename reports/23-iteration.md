# When the iterator is too large to print

*Lambweh note 23 · Full beta normalization only*

Let Cₙ = λf x.fⁿ x for n positive. One of the 43-bit goals has the form

    (λx.x x x x (λa b.a)) C₂.

The four numerals collapse to a positive numeral by Cₘ Cₙ →β* C_(n^m). The final argument has a different type of behavior. One can still conclude full normalization without materializing the result.

## A sufficient rule

Let H = λx.M be beta normal and suppose x never occurs as the immediate operator of an application. If N is normal then M[N/x] is normal. A newly introduced redex would have to put a substituted occurrence directly in operator position. This remains true under all inner binders with capture avoided. Iterating H on a fresh variable therefore produces a normal result after any finite number of iterations. Consequently Cₙ H has a full normal form, including for n known only to be positive and finite.

## Removing a redundant argument

Some inputs use λf x z.f (f x) z. Before the numeral calculation [iteration.py](../iteration.py) contracts η redexes λz.U z with z fresh for U. Here is why a positive full-normalization proof transfers back.

Suppose M reduces by beta to a normal form. Mark a single expansion U ↦ λz.U z in M. Allow copies of a marked wrapper around any subtree, including nested wrappers, with fresh variables. Simulate each step of the original normalization inside this expanded tree. At the selected application the expanded operator might have wrappers around a lambda. Applying these wrappers to the operand strips them by beta steps. Contract the exposed lambda. Capture-free substitution copies or erases wrappers and leaves an expansion of the original contractum. Reductions deeper in a subtree work under its wrappers.

At the end an expanded normal form normalizes by structural induction. An expanded neutral spine reduces to a neutral spine up to its outer wrappers, since a wrapped operator sheds its wrappers when applied. To normalize a wrapper around an already normalized term L, normalize λz.L z. If L is a lambda the extra contraction just substitutes a fresh variable, preserving normality. This proves the transfer for one expansion and hence for any finite sequence by reversal.

This argument cannot be used to transfer a negative weak-head result. For example λz.Ω z already is a weak-head value. The checker accepts this positive rule only in full mode. The arithmetic passes in [nf_powers.py](../nf_powers.py) represent large finite positive numerals symbolically. A budget failure proves nothing.

    python3 -m unittest test_43.Frontier.test_map
    python3 advance43.py new-proofs

The last command reruns the frontier. Nine formerly open full goals use this rule.
