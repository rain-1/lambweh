# Every closed 43-bit program has a weak-head verdict

*Lambweh note 29 · 16 December 2026 · Computer-assisted classification*

> This is the original weak-head completion snapshot. [Note 30](30-probe-orbits.md) resolves another four full-normalization cases.

Of **840,914,719** closed binary lambda calculus programs of **exactly 43 bits**, the census gives **839,955,425 halts** and **959,294 divergers** under weak-head call-by-name evaluation. All 35 open weak-head cases from [note 20](20-survey.md) now have proofs. Two halt and 33 diverge.

A step contracts the head redex in a spine (λx.M) N A₁ … Aₖ, substituting N for x without evaluating it first. Halting in n steps means that after exactly n such steps the first unapplied lambda is exposed. A bare lambda halts in zero. Divergence means there is a next head contraction after every finite prefix of the run. In particular a divergent subterm inside an unused argument or an unapplied lambda is insufficient.

| Question at exactly 43 bits | Yes | No | Open |
|---|---:|---:|---:|
| Reaches weak head | 839,955,425 | 959,294 | **0** |
| Has a full beta-normal form | 837,753,657 | 3,161,032 | **30** |

A full normal form implies a weak-head halt. Subtracting the weak-head divergers from the full negatives leaves 2,201,738 programs that halt at weak head but lack full normal forms. The [30 remaining full questions](https://github.com/rain-1/lambweh/blob/a93af488afb9c60550dd30c39a71db7ca7e796f7/results/full43-open.csv) all concern weak-head halters. No claim about BBλ(43) scores, longest running time, or completion of other bit lengths follows.

## What resolved the last 35?

| Automatic method | Weak-head cases | Full cases | Main idea |
|---|---:|---:|---|
| [Argument ranks](21-credit.md) | 7 | 3 | Check the worst permissible ranks at one stack height. |
| [Cycles in demanded calls](22-shared.md) | 2 | 12 | Repeated pending subproblems survive changes to the outer term. |
| [Finite iteration](23-iteration.md) | 0 | 9 | Prove every finite iterate normalizes without expanding the count. |
| [Forwarding](24-forwarding.md) | 9 | 7 | Discover translated stacks or prove that a layer can be removed. |
| [Composition](25-composition.md) | 5 | 6 | Calculate how many arguments each prefix consumes and supplies. |
| [Even blocks](26-even-blocks.md) | 2 | 2 | Prove halting while the Church numerals keep growing. |
| [Identity arguments](27-relay.md) | 8 | 9 | Strengthen the induction to say what a terminating subcall returns. |
| [Two identity tests](28-doubling.md) | 2 | 2 | A suffix can be invisible on one input, or an action can square on a finite set. |
| **Resolved** | **35** | **50** | |

The columns describe separate questions with overlapping inputs. See the [weak-head ledger](../results/head43-progress.csv) and [full ledger](https://github.com/rain-1/lambweh/blob/a93af488afb9c60550dd30c39a71db7ca7e796f7/results/full43-progress.csv). Each has the original program, reduced proof goal, outcome, successful method and any additional successes from this batch. Each new success had only one method returning an answer in this bounded comparison. This is evidence about the current procedures and budgets. It gives no lower bound on all possible proofs.

The [two halters](26-even-blocks.md) are a useful warning against ranking by timeouts. In one derivation a single intermediate list contains 2^65536 copies of a function. Removing two copies at a time proves termination even though the next numeral can be much larger. A short proof can therefore coexist with an impractical direct evaluation.

## Automation and proof difficulty

The search takes syntax as input. None of the new procedures consult the ledgers or recognize bit strings. Some infer an induction from the term. Others check sufficient laws for a family whose induction was designed by hand. For example the forwarding procedure finds a drop of two levels, finds the right place to begin its induction, and checks three small base cases. The square procedure checks two local equations and an identity. The mathematical reason those suffice is supplied in its note.

The head result uses the earlier exhaustive pipeline on goblin. [Note 20](20-survey.md) gives both C++ passes and the earlier solver searches. Of 3,169,421 first-pass survivors, the head filter proves 2,209,761 halts and leaves 10,697 undecided. These collapse to 5,663 distinct goals. The final proof map resolves those 10,697 original programs as 366 halts and 10,331 divergers. The other 948,963 survivors already had head-divergence proofs in the filter. This accounts for every program with its original multiplicity.

The finite certificates are heterogeneous. Some record a model, some parameters for deterministic recomputation and some the hypotheses of a theorem proved on paper. A replay trusts the enumeration, reductions, checker implementations and mathematical inductions. This is a computer-assisted result with shared search and replay code. Independent implementations and proof-assistant formalizations would increase confidence.

**Archive check.** The SHA-256 hashes of all ten 43-bit result files matched the originals on goblin after reconnecting. A fresh copy of the workspace on goblin passed all 59 tests and both census replays.

## Reproduce on goblin

For the exact original results use Git revision a93af48. From the project root with Python 3.13 and an OpenMP C++17 compiler, use

    ./replay43.sh
    python3 -m unittest test_43 test_survey

The first command enumerates the census again, checks residual hashes, verifies the [head](../results/head43.json.gz) and [full](https://github.com/rain-1/lambweh/blob/a93af488afb9c60550dd30c39a71db7ca7e796f7/results/full43.json.gz) proof maps against their goals and compares the unresolved lists. Replay requires no SMT solver. The original [head](../results/head43-initial.json.gz) and [full](https://github.com/rain-1/lambweh/blob/a93af488afb9c60550dd30c39a71db7ca7e796f7/results/full43-initial.json.gz) snapshots remain available.

To reproduce just the new search without any of its new answers as input, choose a separate output directory.

    python3 advance43.py trial
    diff -u results/head43-progress.csv trial/head43-progress.csv
    diff -u results/full43-progress.csv trial/full43-progress.csv

This reads only the earlier snapshots and their open lists, invokes every new method on each open goal, checks each answer and rejects conflicting results. It preserves earlier proof objects. For discovery from scratch use the full portfolio.

    ./replay43.sh --search fresh
    ./replay43.sh --search with-models --smt

Only the second command uses Z3. Finite search limits can change the set of discovered proofs. The classification uses the archived models from multiple searches. It does not depend on any single fresh run rediscovering every one.
