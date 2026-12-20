# Testing the other direction on 4,002 divergers

[Note 79](79-probe-order.md) decides whether a finite monotone chain with a fixed budget of binder probes proves a term divergent. What if we let the number of probes grow without bound? The [new procedure](../chain_barrier.py) tries to prove that even then, no chain works. This is a separate question from proving that the term diverges.

## An example where an inner contraction matters

As usual, evaluation is weak head, call by name. With D = λx.x x, I = λx.x and K(U) = λz.U for fresh z, the 27-bit term `010001100100110001000011010` is (λx.x (K(x) I)) D. It reaches U = D (K(D) I). The next two head contractions go to (K(D) I) (K(D) I) and back to U. Thus it diverges.

Use a finite chain with 0 and ⊤ constant application rows, monotone in both coordinates. Lambda labels are the least positive bounds on their bodies at all inputs. Write d and i for the labels of D and I. Suppose U gets zero. Then d 0 = 0. The label w of K(D) has w 0 ≥ d > 0, forcing w > d. Therefore w i ≥ d i ≥ i i ≥ i, and U has label d (w i) ≥ d i ≥ i > 0. Contradiction. Zero persists under head reduction by the body inequality and monotonicity. Thus no head prefix of the 27-bit term can help. Yet contracting inside U's operand yields D D, which has a three-label proof. This example separates head cuts from other preprocessing.

## Necessary conditions for an arbitrary finite chain

As in [note 81](81-five-at-25.md), let s be the least positive label with s 0 ≥ s. Let h be the greatest label taking 0 to 0. Then h < s. Label every closed subterm with a symbolic integer. Use the same name for repeated closed syntax. Require a zero at the root and positive labels for lambdas.

* For each observed application y = f x, require y > 0 when f > h, and y ≥ s when f ≥ s.
* For every sampled body b of lambda g at q, require y ≥ b whenever f ≥ g and x ≥ q. This follows by the lambda bound and both monotonicities.
* At q=0 a positive body forces g > h. When g < s its body at 0 must be strictly below g by the definition of s.

These are the **ground** tests. The initial probes are zero and the closed subterm labels. Newly exposed lambdas are also instantiated at zero. These test points are necessary conditions only. We impose no limit on how many other labels or probes a proposed chain could have.

The **boundary** pass adds the diagonal g g for each original closed lambda. If g g < s, introduce c ≥ g, the greatest x with g x < s. There is such a c by finiteness. The body of g at c must be below s. For every observed application require

    f ≥ g and x ≥ g   ⇒   f x ≥ s or (g g < s and x ≤ c).

If the diagonal is large this follows by monotonicity. Otherwise it follows by maximality. This is the automatic version of the argument for the five minimal failures. The new name c need not be below s.

The **extra** pass follows two further rounds of explicit operator and operand pairs and compares observed applications coordinatewise. Each extra implication is true in every chain. If a certificate existed, the actual labels and chosen witnesses would solve all these constraints simultaneously. Thus an unsatisfiable conjunction excludes all such certificates. Satisfiability, or any solver limit, is inconclusive.

## Experiment

Start with the exact 4,002 blanks in the at-most-two column of the [sample ledger](../results/probes/ledger.csv), sorted by size then bit string. All are known weak-head divergers. Three probes add 385 proofs. Four probes add 18. The exclusion counts are first successes in the stated stage order.

| Outcome | Inputs |
|---|---:|
| Minimum three probes | 385 |
| Minimum four probes | 18 |
| Ground exclusion | 1,520 |
| Further boundary exclusions | 1,171 |
| Further extra exclusions | 525 |
| Open beyond four probes | 383 |

The three-probe winners have minimum sizes of four, five, six and seven labels on 106, 201, 71 and 7 inputs respectively. The four-probe counts for five, six and seven labels are 5, 8 and 5. We minimize at the smallest successful probe budget. The first three-probe addition is `0100010110000100101001101000011010` at 34 bits. The smallest remaining open instance is `01000110100001100001011100011010` at 32 bits. These are sample minima.

[All 4,002 outcomes and positive certificates](../results/probes/three.jsonl) · [Counts and first examples](../results/probes/three.json) · [Paper](../output/pdf/finite-chains.pdf)

## Replay and trust

Run `python3 three_probes.py` for the inventory and positive certificates. Install z3-solver (tested with 5.5.0.0) for `python3 three_probes.py --audit` to recheck the lower bounds, unrestricted exclusions and open rows. Use `--discover` to repeat the size-ordered classification from scratch. To inspect one input use `python3 chain_barrier.py 0100011010000101100011010`.

Each positive certificate is a table, replayable without Z3. The negative computations rely on the solver. The five sharp lower bounds of note 81 also have a proof by hand. None of the exclusions establishes operational divergence. The 383 open instances already diverge, and only their status in this proof system is unknown.
