# Working together on BBλ

**Three closed 43-bit inputs remain open for full beta normalization in this comparison.** All three halt at weak head. The open question concerns the computation under the returned lambda.

We ran both projects on goblin. [Lambweh](https://github.com/rain-1/lambweh/tree/1ef4d61) left 24 programs open. [David Beteta’s Limb](https://github.com/bVidDa/Limb/tree/d684526ef4251484065b0332c2cf70b672a81344) left 14. Lambweh answers 11 of Limb’s questions and Limb answers 21 of Lambweh’s. The two censuses gave no conflicting decisions on 840,914,719 inputs. This comparison was made here using publicly available code. It describes the pinned runs.

[Comparison and replay](reports/33-comparison.md) · [35-row ledger](results/coordination43.csv) · [Three input strings](results/joint43-open.txt) · [Open issues](https://github.com/rain-1/lambweh/issues)

## Two research problems

Each input has the form (λx.x x) F and therefore reaches F F in one step. Application associates left. These are the exact original programs.

| BLC | F | H |
|---|---|---|
| `0100011010000101100000000110010111101011010` | λx.x H x | λa b c.c (a c b) |
| `0100011010000101100000000111100110011101010` | λx.x H x | λa b c.a (c (b c)) |
| `0100011010000110010110000000011110011101010` | λx.x (x H x) | λa b c.a (b c) |

**First two inputs.** Try one induction for both. They share the outer law and differ in which argument takes control in H. An interesting intermediate result would be a hypothesis about the arguments that a normalizing call must also normalize.

**Third input.** H is composition. Try following composition words under binders. [Note 25](reports/25-composition.md) supplies an argument-count technique for related weak-head cases. Here it is essential to justify why each descent remains necessary for a full normal form.

Before starting, search issues for the original bit string. A short issue naming the family, method and next checkpoint is enough to coordinate. Different methods on the same case are useful independent checks. Mark a pause or handoff in the issue so others can pick it up. A failed attempt is useful when it identifies an obstruction or provides a counterexample to a proposed invariant.

## Proof exchange

**For someone using Limb**, the [eleven Lambweh proofs](results/lambweh43-frontier.json) can be replayed in seconds from this repository with Python and no solver.

    python3 verify_joint43.py

| Cases | Verdict | Method |
|---:|---|---|
| 2 | Normalizes | [Iteration](reports/23-iteration.md) and [beta-only type proofs](reports/32-beta-types.md) |
| 2 | Normalizes | [Even blocks of Church numerals](reports/26-even-blocks.md) |
| 4 | No normal form | [Identity and threshold inductions](reports/27-relay.md) |
| 2 | No normal form | [Flow analysis](reports/11-census.md) |
| 1 | No normal form | [Syntactic weight](weight.py) |

**For someone using Lambweh**, the [21 Limb certificates](results/limb43-frontier.certs) are ready for the Lean checker. Follow [the short build instructions](reports/33-comparison.md#short-replay), then run

    python3 verify_joint43.py ../Limb

Replay the incoming evidence before counting a new result. A disagreement goes first in the queue. A success unique to one project is a candidate for a certificate translation. Cases open in both projects are candidates for new methods.

## At 44 bits and beyond

1. Freeze one revision of each prover and run the first search independently. Save the original bit strings of the unresolved inputs and the proof method for each resolved hard case. Keeping the first pass independent lets us measure the benefit of exchanging proofs.
2. Use a key consisting of **original BLC text and question**. Distinguish weak-head evaluation, existence of a full beta-normal form and exact normal-form size. Preserve leading zeros. A reduced goal or a project-specific index can be an additional field.
3. Exchange exceptions and portable proof objects. Compare the complete negative sets and open sets when both universes are exhaustive. For a partial run, absence means unknown. Keep the revision, budgets, exact command and verifier with each result.
4. Divide expensive searches by **proof family**. Split brute-force jobs into disjoint ranges or [goal shards](reports/20-survey.md#reproduction) only when there is a measurable reason. Save the budget and the smallest certificate actually found. A first success gives an upper bound on proof difficulty.
