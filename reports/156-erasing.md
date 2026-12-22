# A loop in the part about to disappear

*Lambweh note 156 · [Compressed inference](154-compressed.md) · [Erasing certificates](../results/compressed/weak-proofs.json.gz) · [Infinite paths](../results/compressed/paths.json)*

We found 92 more full normal forms by relaxing one premise. In 49 cases the premise we had been trying to prove was impossible. This is a useful reason to run both searches.

## A 47-bit fork in the reduction

    01000110010110101000000111001011100001111011010

Write $K a$ as an abbreviation for $\lambda z.a$ with $z$ fresh. Put

$$
E=\lambda x y.x\big((x\,(K(x y)))\, y\big),\quad C=E E,\quad
P=(\lambda x.x((x x)x))E .
$$

**Claim.** Leftmost-outermost reduction of $P$ reaches a full β-normal form. There is also an infinite β path when we allow reductions anywhere. The first claim has a [finite compressed typing certificate](../results/compressed/weak-proofs.json.gz) at search ceiling five, using 637 states to represent 322,912,990,088,073 visits. The second can be seen directly.

First $P\to E(C E)$. Focus on $C E$. It contracts in two steps to $E(E(K C)E)$. Write $A=K C$ and focus on the inner $E A E$. In two further steps it becomes

$$
A\big((A\,(K(A E)))\,E\big).
$$

The outer $A$ is a constant function. Its next head contraction would discard the entire argument. Enter that argument instead. The single contraction $(A\,(K(A E)))\,E\to C E$ restores the original focus. It is closed, so we can repeat the five contractions in the new context forever. Every program with a reduct containing this closed subterm admits the same path.

In contrast, for **any** $y$ we have $C y\to^* E(E y)$ by choosing that erasure. Indeed $C y$ becomes $E(E(K(E y))y)$ and the inner call returns $E y$ by discarding its argument. Even this innocuous rewrite can lose the infinite path. The identity alone would not prove the full claim.

## An erasing rule with a safe boundary

Use the strict intersection rules of [note 148](148-intersections.md). A *clean* type contains no empty intersection anywhere. A typing with a clean result and no free assumptions proves full normalization. Internal empty domains are admissible for this purpose. Recall why. Interpret the atom as all terms with a β-normal form, an intersection as set intersection and an arrow as the functions taking every argument in the domain to the codomain. Empty intersection accepts anything. By induction on clean types their interpretations contain all variable-headed spines with normalizable arguments and contain only normalizable terms. For the latter direction apply a function to a fresh variable and use normalization of the resulting application. The ordinary substitution induction for the typing rules now gives the claim. This uses pure β reduction and confluence. Requiring only a weak-head value would be a different question.

Start with [the rank machine](154-compressed.md). At an **applied** lambda with a positive ceiling, drop the requirement to check an unused operand. When no typed occurrences demand it, give the binder the empty domain and supply no premise for that application. This also covers a syntactically used name whose only uses are in other skipped premises. At ceiling zero we still enforce a simple singleton arrow. An unapplied unused lambda can always take the atom as its domain component.

**Why no empty domain can escape.** Expand the finite, replayed graph into a tree with fresh local parameters as in note 154. The invariant is that after consuming its pending arguments each call produces a clean answer. Its demands on independent variables without a supplied argument are clean too. Demands on a suspended operand may include empty domains because they are discharged locally at an actual application.

* A simple cut uses only singleton arrows. Each operand has a clean answer and the equations ensure the required simple types match.
* A neutral variable receives a chain of singleton arrows over the clean completed answers for its operands, ending in a simple type. This makes its demand clean. Simple names have the extra equalities checked by the certificate.
* A suspended variable visits its actual operand with the pending arguments of this occurrence. The induction hypothesis applies to the result after those applications. The type needed **before** them may contain empty domains. It goes to the applied binder, together with the matching operand proof. Forwarding through an alias just repeats that correspondence.
* An applied abstraction collects exactly these demands. Its possibly empty domain is immediately consumed by the application, leaving the completed body answer. At an unapplied abstraction the bound variable was independent or simple. Its demands are clean, so we can close the body with a nonempty clean domain, using a dummy atom if necessary.
* An application merely moves an operand onto the pending stack. The completed answer and all remaining assumptions come from its operator call.

Hence the root has a clean type. In particular we cannot drop a neutral head's argument just because it is troublesome. Doing so would let $\lambda x.x\,\Omega$ through. The tests reject this term as well as $\lambda x.\Omega$ in the erasing search.

## Experiment

We revisited 6,303 inputs containing an unused binder after the initial strong sweep through rank 18. The [matrix](../results/compressed/weak-matrix.csv) records the first success or resource stop, or a completed unsuccessful search through 18. We found 90 proofs here. The [extension](../results/compressed/weak-extra-matrix.csv) from 19 to 24 for the 2,327 completed unsuccessful cases yielded two further proofs, 780 resource stops and 1,545 completed unsuccessful searches. The positive parameter is the search ceiling, with **no** minimum-rank claim for this relaxation. A failed search is inconclusive.

| Bits | New full proofs | With an infinite path | Strong question still open |
|---:|---:|---:|---:|
| 47 | 5 | 5 | 0 |
| 48 | 13 | 9 | 4 |
| 49 | 23 | 12 | 11 |
| 50 | 51 | 23 | 28 |
| Total | **92** | **49** | **43** |

The 49 counterexamples to strong normalization were found by [focused search](153-discarded.md) with a 3,000-state limit and its default depth bound. Replay checks each closed repeat and a nontrivial contraction on the repeated segment. No inference about the other 43 follows from failing to find a loop. All 92 had a prior weak-head halt. The new fact in each case is termination of full normal order.

    python3 compressed_rank.py 01000110010110101000000111001011100001111011010 2 --weak
    python3 -m unittest test_compressed_rank.Compressed.test_erasure
    python3 compressed_replay.py

The replay command checks both kinds of evidence for the 47-bit example and all the others. See [note 154](154-compressed.md) for a fresh search.
