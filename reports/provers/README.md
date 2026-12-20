# Lambweh's automatic provers

**Fifteen algorithm guides for halting, divergence and the limits of proof search.** Each chapter follows a proof from the representation of a program through the search, the soundness argument and a runnable check. The [research notebook](../README.md) records how these ideas were discovered. This guide groups them by what they do.

If you read just three, start with [control flow](04-flow.md) for the broadest reach, [positive iterates](09-iterates.md) for a nine-judgment halting proof, and [the six-state grammar](12-words.md) for a complete classification of an infinite family.

## First experiment

Let D = λx.x x and Ω = D D. The following two commands ask about **the same closed program**, λz.Ω. Run them from the repository root with Python 3.11 or later.

```sh
python3 survey.py head --term 00010001101000011010
python3 survey.py full --term 00010001101000011010
```

The first returns `halt` in zero β-steps. The second returns `diverge`. Its required body is Ω, which contracts to itself. For comparison, (λx.λz.z) Ω has a full normal form because it discards Ω. These examples explain why the choice of where to look for an infinite computation is as important as finding the loop.

* **Head** means weak-head normal form (WHNF) by call by name. Follow the left spine and contract the leading redex. Leave unevaluated operands alone. Count one step per head β-contraction. A closed term halts in N steps if it first exposes an unapplied lambda after exactly N contractions. Divergence means an infinite sequence of such contractions.
* **Full** means existence of a finite β-normal form, including under lambdas and in operands of variable heads. Normal order finds one whenever it exists. Full divergence excludes every such form. A full halt implies a head halt. A head divergence implies full divergence.
* **Unknown** includes exhausted searches and failed sufficient conditions. A possible abstract return can be spurious. A proof that a particular proof system cannot succeed still leaves the program's behavior to be established separately.

Applications associate to the left. Substitution avoids capture. No η rule is assumed. In [binary lambda calculus](../../blc.py), `00` introduces a lambda, `01` introduces an application with two consecutive children, and index i uses i+1 ones followed by zero. Index zero is the nearest binder. In the Python examples `0` is that variable, `(body,)` a lambda, and `(left, right)` an application. Thus `(0,)` encodes I = λx.x as `0010`.

## Find a prover by the obstacle

| Chapter | Verdict or quantity | Why keep this method? |
|---|---|---|
| [1 · Execution and compressed costs](01-execution.md) | Head, either verdict and exact time for halts | A stack can grow predictably. A calculation of 125,557,300,843,682,497 steps can fit in 379 proof rows. |
| [2 · Guarded weight](02-weight.md) | Head divergence | One tree traversal checks a preserved inequality even without a repeating state. |
| [3 · Shared demand](03-shared.md) | Head or full, either verdict | A necessary subcomputation can repeat while the enclosing expression grows. |
| [4 · Control flow](04-flow.md) | Head or full divergence | A finite graph can include every possible return and still leave the root empty. |
| [5 · Bounded stacks and CTL](05-bounded-stack.md) | Head or full divergence | A finite relation recovers the alternatives lost by truncating the stack. |
| [6 · Finite models and probes](06-probes.md) | Head divergence and restricted proof minima | Decide all one-probe tables together, or solve for any fixed probe budget using order constraints. |
| [7 · Learning operand colours](07-colours.md) | Head or full divergence | Failed proofs identify which arguments need separate addresses. Each collision diagram can rule out a whole set of tables. |
| [8 · Neutral templates](08-neutral.md) | Full halt and normal-form size | Count copies and binder shifts algebraically without printing the output. |
| [9 · Positive iterates](09-iterates.md) | Full halt | Induct on a hidden iteration length even when its arithmetic is inaccessible. |
| [10 · Finite orbits](10-orbits.md) | Head or full divergence | Observe an unbounded stack on one chosen argument and prove a descent in hypothetical halting time. |
| [11 · Growing-stack periods](11-periods.md) | Full divergence | Turn a repeating instruction trace into a checked invariant over arbitrary older stacks. |
| [12 · Word grammars](12-words.md) | Full divergence and selected full halts | Synthesize a finite automaton closed under all possible next words. |
| [13 · Application grammars](13-application.md) | Full halt | Derive a law of application and prove every finite tree over a discovered leaf normalizes. |
| [14 · Recursive syntax and flow](14-recursive-syntax.md) | Head or full divergence | Add recursive productions to one proof and check all finite expansions simultaneously. |
| [15 · Finite-chain cutoffs](15-cutoffs.md) | Proof-system membership | For two syntax fragments, decide whether **any** finite chain can prove divergence on the input. |

These chapters focus on Lambweh's closed-term provers. The selection includes methods with broad empirical coverage, methods with rare independent wins, and methods that establish uniform family theorems. Some chapters cover several related implementations. The [notebook](../README.md) also contains more specialized inductions, historical searches and individual holdout analyses.

## Which ideas earned their place?

The [independent comparison](../87-reach.md) tested 25 methods on a pooled set of 31,200 distinct known head divergers and 2,215 halting controls. The union recovered 29,536 divergers. No method fired on a control. Each row below groups methods by family. A sole win means that no other **tested family** proved that term.

| Family in the historical matrix | Distinct head divergence proofs | Sole family wins |
|---|---:|---:|
| Control flow including forwarding | 28,640 | 8,795 |
| Guarded weight | 11,868 | 553 |
| Productivity, pair and all single counters | 11,862 | 0 |
| Six fixed two-probe tables | 10,168 | 281 |
| Execution with cycle or stack growth | 8,815 | 12 |
| Other fixed chains | 7,057 | 0 |

Counts overlap. Eight individual columns suffice for the union, with six possible minimum portfolios. Freezing the five selected on the old ledger alone loses 33 wins elsewhere. Even a method with no sole wins can be an inexpensive first pass. For an actual subsumption theorem see [why one probe transfers to flow and two can escape](../88-flow-separation.md).

The specialist experiments deliberately sampled rare rules. On 70 head goals the shared machine led with 15 recovered verdicts. On 101 full goals CTL led with 22. Orbit induction recovered only six full verdicts, yet five were unique. The [raw observations](../../results/reach/head.csv) and [specialist results](../../results/reach/deep_full.csv) are historical, budgeted and selected. These figures cannot estimate success on a random new program. Later learning and grammar results come from different frontiers and should be reported separately.

## Follow one discovery across three chapters

The 46-bit input `0100011001100110100001100000011110011100111010` makes a useful case study.

1. [Flow](04-flow.md) explains how two arguments sharing an address can introduce a possible return. Distinguish that obstruction from simply running out of work.
2. [Learning](07-colours.md) uses the collisions to find a three-colour table. Run its example to see a possible return disappear.
3. [Recursive syntax](14-recursive-syntax.md) shortens the term to a 41-bit template and lets two powers vary independently. The whole quadrant h ≥ 3, n ≥ 1 diverges. The adjacent n = 0 edge halts with exponential time for h ≥ 3.

The successful learned table and the eventual grammar use different allocations. What carries across is the question of which distinctions must survive abstraction.

## Replay and proof difficulty

Run each chapter's Python block from the repository root. The cutoff example and optional order synthesis use `z3-solver`. The short tree example checks the translation only. Full period replay uses a C++17 compiler and substantially more resources. [Survey](../../survey.py) dispatches many proofs found by [tactics](../../tactics.py). The newest grammar experiments also have a [dedicated runner](../../grammar_frontier.py) and [saved certificates](../../results/grammars/proofs.json).

* **Explicit witnesses** include a cost graph, CTL state set, finite table or word automaton. The verifier can check local conditions without repeating candidate discovery.
* **Replay recipes** record choices such as a policy, history depth or prefix. The verifier reconstructs a derivation. A count of sites or judgments alone cannot establish the verdict.
* **Exclusions and minima** need an argument covering all smaller witnesses or every possible witness in the class. A successful example gives only an upper bound. Distinguish checked tables from exclusions that rely on a solver's unsatisfiability result.

For proof difficulty, keep the input, evaluation mode, preprocessing, proof language, search budget, certificate size and replay work together. Six states are provably minimal for the particular deterministic language in chapter 12. The 240 nodes in chapter 11 describe one pattern we found. The 379 rows in chapter 1 certify an exact execution time. These numbers answer different mathematical questions.
