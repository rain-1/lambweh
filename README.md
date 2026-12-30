# Lambweh

**[J wins the running Church-index competition through 32 bits](reports/278-champion.md)** · [What does J compute?](reports/279-diagonal.md) · [Exact numerical domains in Lean](formal/period/Domains.lean) · [Growth bounds](reports/276-reversal.md) · [Census comparison](reports/277-champion.md)

**[The 48- and 50-bit comparisons in Lean](reports/272-period.md)** · [Record programs](bblambda-46-48-50.md) · [Theorems](formal/period/Record.lean) · [Replay](formal/period/replay.sh)

**[Swapping two arguments reverses the order at four copies](reports/271-crossing.md)** · [Why the seventh copy fails](reports/271b-loop.md) · [Mixed trees](reports/271-mixed.md) · [Why almost all large mixed trees diverge under full normalization](reports/273-density.md)

**[Holdouts and champions in binary lambda calculus](output/pdf/lambweh-frontier.pdf)** · Working paper through 50 bits. [Read online](paper/frontier.md) · [5,255 open inputs](results/paper270/holdouts.csv) · [Counts and leaders](results/paper270/sizes.csv)

**[New leaders at 48 and 50 bits](reports/269-literals.md)** · Row 404 and its padded copy overtake both previous leaders. [Growth proof](reports/264b-melo.md) · [Automatic discovery](reports/264c-discovery.md) · [39 decisions](results/archive50/hits269.csv) · [Replay](round269.py)

**[The triple square leads the 50-bit archive](reports/263-ranking.md)** · 67,618,483,069 classified normalizers compared. [125 new decisions at 48 and 50 bits](results/archive50/hits.csv) · [Open list at 50](results/archive50/remaining50.csv) · [Replay](replay263.sh)

**[Three full questions left at 47 bits](reports/257-frontiers.md)** · [The fourteen-step copier invariant](reports/256-copier.md) settles 232. [Open list](results/round219/remaining47_257.csv) · [Replay](replay257.sh)

**[Six full questions left at 47 bits](reports/252-frontiers.md)** · Eight new divergence proofs including [unbounded arities](reports/250-heads.md). [A common machine for 232 and 547](reports/251-reverse.md) · [Open list](results/round219/remaining47_252.csv) · [Replay](replay252.sh)

**[14 full questions left at 47 bits](reports/247-frontiers.md)** · 11 new decisions including [a hidden Church numeral](reports/244-grade.md#254-a-hidden-church-numeral-with-a-moving-seed) and [two-argument probe synthesis](reports/246-relays.md). [Open list](results/round219/remaining47_247.csv) · [Replay](replay247.sh)

**[25 full questions left at 47 bits](reports/242-frontiers.md)** · 21 new divergence proofs including [a synthesized comparison table](reports/241-probes.md) and [binary subtraction](reports/240-heads.md#504-binary-subtraction-by-constant-wrappers). [Remaining programs](results/round219/remaining47_242.csv) · [Replay](replay242.sh)

**[46 full questions left at 47 bits](reports/237-frontiers.md)** · 28 new decisions including [fourteen operator proofs](reports/236-tables.md) and four normalizers. [Remaining programs](results/round219/remaining47_237.csv) · [Replay](replay237.sh)

**[Fourteen decisions at 47 bits](reports/232-frontiers.md)** · [Two new normalizers](reports/230-grade.md) belong to an infinite family. [Identity probes](reports/231-probes.md) and [a table of forward pointers](reports/231b-pointers.md) expose hidden divergence. The new methods settle 78 sources across four widths. [74 remaining](results/round219/remaining47_232.csv) · [Replay](replay232.sh)

**[Five full questions left at 46 bits](reports/227-frontiers.md)** · Case [3](reports/226-three.md) implements strict comparison. Case [14](reports/225-full.md) counts down twice in binary on an infinite branch. Case [32](reports/224-relay.md) needs at least 323,076,126 head contractions if it returns. [Five programs](results/round219/remaining46_227.csv) · [Replay](replay227.sh)

**[Seven open at 46 bits, 88 at 47](reports/223-frontiers.md)** · Cases [5](reports/221-full.md) and [7](reports/220-heads.md) diverge at different stages. [Two families and sharper grades](reports/222-search.md) settle ten 47-bit programs. [The largest of fourteen recovered normalizers](reports/219-scores.md) falls between towers of six and seven twos. [46-bit list](results/round219/remaining46.csv) · [47-bit list](results/round219/remaining47.csv) · [Replay](replay223.sh)

**[Nine full questions left at 46 bits](reports/218-frontiers.md)** · Cases [6](reports/215-six.md), [11](reports/216-eleven.md) and [28](reports/217-words.md) are solved. The $2^{4096}$ lower bound has become a proof that case 28 never reaches its first lambda. Its [counter proof generalizes to two unbounded lengths](reports/217c-family.md). The three methods settle 589 inputs across five panels. [Nine open programs](results/round218/remaining46.csv) · [Replay](replay218.sh)

**[Twelve left at 46 bits, 625 at 49](reports/214-frontiers.md)** · Seven of the [eight runtime powers](reports/212-power.md) have no full normal form. [Symbolic grades](reports/213-grades.md) settle 46 sources across both lengths. [46-bit case 28](reports/213f-words.md) needs at least $2^{4096}$ head steps if it ever returns a lambda. [46-bit list](results/round214/remaining46.csv) · [49-bit list](results/round214/remaining49.csv) · [Replay](replay214.sh)

**[1,323 more 49-bit decisions](reports/211-runtime49.md)** · Seven programs manufacture numerals at runtime. [Six bits buy another level of iteration](reports/210-iterate49.md), and [one operand survives every erasure](reports/208b-doubling.md). All 76 new normalizers fall below Melo. [688 open programs](results/runtime49/remaining.csv) · [Full ledger](results/runtime49/ledger.csv) · [Replay](reports/211-runtime49.md#replay)

**[Ranking the 47–49-bit archives](reports/207-archive.md)** · A [47-bit tree](reports/205-archive48.md) beats the listed 48-bit spine, and a [48-bit numeral](reports/205b-odd.md) beats its fifteen-copy relative. The [49-bit audit](reports/206-benchmark49.md) finds no larger answer than Melo's. [131 additional decisions](results/archive47/decisions.csv) · [Reproduce the comparison](reports/207-archive.md#replay)

**[Lean proof of a larger output in 46 bits](reports/203-square-lean.md)** · Start with the listed 48-bit program’s entire normal-form length and replace it by two raised to that power a million times. The 46-bit output still wins. [Lean theorems](formal/square/Comparison.lean) · [Replay](formal/square/replay.sh) · One unused binder also improves the concrete 48-bit entry at exactly 48 bits.

**[A 46-bit nested square beats the listed 48-bit spine](reports/202-nested-square.md)** · The [size audit at 44, 45 and 46 bits](reports/197-audit.md) finds a unique winner at each exact length among the classified normalizers. The [46-bit search](reports/196-frontier46.md) reduces 33 specialist cases to [19 open programs](results/reconcile46/full46.csv). The ranking uses computer-assisted mathematics. Limb’s Lean verifier covers 92 individual decisions in the 46-bit batch.

**[45-A has no full β-normal form](reports/189-reachable.md)** · It reaches weak head in 26 steps. A [Lean proof](formal/census/Reachable.lean) follows a class of arguments that always returns another call. [The automatic prover](reports/190-trees.md) also classifies every application tree of copies of its 31-bit operand. [Only 45-C remains at exactly 45 bits](VERIFICATION.md), with 44-A still open below it. Run `bash formal/census/replay-reachable.sh` with Lean 4.37.1.

**[45-B has no full β-normal form](reports/184-infinite-prefix.md)** · [Lean proof](formal/census/InfinitePrefix.lean) · Each round adds a permanent outer lambda. Run `bash formal/census/replay-prefix.sh` to check this decision on its own.

**[Eight earlier Lean proofs at 45 bits](reports/180-eight.md)** · The previous classifier covered 2,933,097,198 closed 45-bit programs. [Its three exceptions](results/formal/45/eight/remaining.csv) include 45-B. Soundness uses ordinary Lean axioms and coverage uses native evaluation. [Replay](formal/census/README.md#checking-the-eight) · [Five branching calls in the infinite fan](reports/181-five-branches.md) · [Two checked normalization proofs](reports/182-checked-cuts.md) · [Earlier census](reports/179-verifying-45.md)

**[Verification through 44 bits](reports/175-verifying-44.md)** · Lean checks a full β-normalization classifier with one [explicit exception](Holdout44.lean). Coverage uses native evaluation. [Replay the proofs](formal/census/README.md) · [Inventory](results/formal/44/inventory.csv) · [Fourteen contractions expose five twos](reports/176-five-twos.md)

**[Which halting algorithms earn their place?](reports/163-halting-comparison.md)** · 26 configurations, 1,962 known normalizers and 90 negative controls. [Lazy closures and shared reduction](reports/164-lazy-halt.md) settle 177 additional full questions. [Comparison data and updated holdouts](results/halting/)

**[Rank two, unbounded width](reports/162-width.md)** · A new symbolic induction settles two 48-bit programs and their two 50-bit wrappers. [Width certificates and updated holdouts](results/width/)

**[An induction that forces unbounded intersection rank](reports/160-triangular-rank.md)** · Three more 50-bit programs have no full normal form. [The 44-bit mystery](reports/161-rank-siblings.md) remains open. Any top-free typing needs at least four components in its first domain. [Certificates and remaining holdouts](results/unbounded/)

**[A 47-bit program of minimum intersection rank 131,082](reports/158-rank-iterator.md)** · The [44-bit mystery](reports/157-parameterized.md) is still open. Any top-free typing now needs rank at least ten. [Two inductive divergence rules and a rank search](reports/159-rank-relays.md) settle 33 more programs. [Certificates, exact normal-order costs and remaining holdouts](results/parameterized/)

**[Compressed rank inference settles 167 of 8,447 holdouts](reports/154-compressed.md)** · 75 strong proofs reach minimum ranks up to 23. [Two 47-bit programs](reports/155-compression.md) perform thirteen iterations of $t\mapsto t^{2^t}$. [The erasing search](reports/156-erasing.md) proves 92 more normalizations, including 49 with an infinite reduction path. [Certificates and updated holdouts](results/compressed/)

**[Ten new strong-normalization proofs and 444 minimum ranks](reports/151-ranks.md)** · The [48-bit discovery](reports/152-rank-cost.md) computes nine iterations of an exponential map. Two infinite families separate rank from search cost. [Two hidden infinite paths](reports/153-discarded.md) settle the last strong-normalization questions from the previous 195. [Rank data, certificates and updated holdouts](results/ranks/)

**[195 full-normalization proofs](reports/148-intersections.md)** · Intersection types and a larger simple-type search settle 195 programs on the comparable 45–50 bit lists. [The first follow-up](reports/150-paths.md) proves 190 strongly normalize and finds three infinite reductions. Meet [a 47-bit iterator and a 49-bit program with no simply typed reduct](reports/149-return.md). [Archived holdouts and replayable proofs](results/intersections/)

**[Ask about any closed program through 50 bits](reports/142-lookup50.md)** · The optional index uses 51 MB in addition to the earlier data. Build once from this checkout, then keep the process open for bulk queries. For a single program, try the [new 45-bit divergence proof](reports/143a-tower-feedback.md).

    python3 build_lookup50.py
    python3 lookup.py --through50 010001100110100000000111100101111010011110110

**[3,290 more programs settled](reports/143-swarm.md)** · The comparable sweep leaves [38 at 45](results/swarm/remaining45.csv), [123 at 46](results/swarm/remaining46.csv), [686 at 47](results/swarm/remaining47.csv), [1,355 at 48](results/swarm/remaining48.csv), [2,879 at 49](results/swarm/remaining49.csv) and [5,935 at 50](results/swarm/remaining50.csv). The separate intensive lists have [five full questions at 45](results/swarm/specialist45.csv), [36 at 46](results/swarm/specialist46.csv) and [13 archived weak-head questions at 46](results/optional/head46.csv).

**[Explore 2,094 proof challenges](reports/144-discovery.md)** · [Download the interactive explorer](https://github.com/rain-1/lambweh/raw/master/results/discovery/explorer.html) and open it locally. Compare [nine methods](reports/147-coverage.md), try [the tasks](results/discovery/tasks.csv), meet [an identity without a normal form](reports/145-numeral-identity.md), or change [two bits on an extraordinary clock](reports/146-curiosities.md).

**Across the projects** · [Church Growth finds 368 missing inputs](https://github.com/rain-1/church-growth/blob/main/reports/166-through50.md) using the closed index. [Scheme Specialization Lab](https://github.com/rain-1/scheme-specialization-lab/blob/codex/memo-addresses/reports/refinement/ADDRESS.md) uses static facts about cache addresses to remove redundant checks.

## Earlier experiments

**[92,774 more programs settled at 45–50 bits](reports/137-thin.md)** · The combined sweep leaves [41](results/thin/remaining45.csv), [141](results/thin/remaining46.csv), [921](results/thin/remaining47.csv), [1,734](results/thin/remaining48.csv), [3,795](results/thin/remaining49.csv) and [7,674](results/thin/remaining50.csv) programs open. Read about [lazy flow](reports/138-lazy-flow.md) and [two indices that add and double](reports/140-doubling-pairs.md). [Replay the results](replay_thin.sh).

**[A wrapper hides a 37-bit diverger](reports/139-eta.md)** · On the separate intensive 46-bit list, row 14 returns a lambda but has no full normal form. [37 full questions remain](results/thin/specialist46.csv). The [six 45-bit full questions](results/composition/remaining45.csv) and [13 archived 46-bit weak-head questions](results/optional/head46.csv) remain open.

**[Closed programs through 50 bits](reports/135-through50.md)** · The two new sizes add 104,068,210,552 programs. [Closure-family proofs](reports/133-graph-sweep.md) settle 774 more inputs after the baseline pass. Download the remaining questions at [49 bits](results/sweep/remaining49.csv.gz) and [50 bits](results/sweep/remaining50.csv.gz).

**[A wait with 2,295,533,577,842 digits](reports/134-fixed-clock.md)** · Two 49-bit programs take exactly the same number of weak-head steps to return six bits. A recurrence on two coefficients explains the timing.

**[Closed programs through 48 bits](reports/130-sweep.md)** · The bounded sweep covers 37,986,944,084 closed programs at 45–48 bits. It leaves 22,078 missing at least one verdict, including [6,318 at 47](results/sweep/open47.csv) and [12,694 at 48](results/sweep/open48.csv). The older specialist lists below remain separate. [Downloadable ledgers](results/sweep/) · [Restartable census](replay_sweep.sh)

**How long can it take to return the identity?** [A parity theorem](reports/131-reversed-parity.md) explains a 249-digit wait. [Six application states](reports/132-identity-layers.md) explain a 5,100-digit one. The [largest weak-head time measured in this sweep](reports/130-sweep.md#timing-the-original-programs) has 19,730 digits.

**[The 44-bit holdout and Tromp’s question](reports/README.md#tromp-and-the-44-bit-holdout)** · [H normalizes](reports/78-tromp-bound.md), as does [Y U](reports/85-tromp-shield.md). The full problem remains open. See the [Lean 4 statement](Holdout44.lean), [shared closure proofs](reports/99-graph-bank.md), [automatic induction](reports/100-graph-induction.md) and [nested return patterns](reports/101-graph-returns.md).

**[A guide to Lambweh's automatic provers](reports/provers/README.md)** · Twenty-four chapters with worked examples, proofs and runnable checks. The nine newer chapters cover [application tables](reports/provers/16-calls.md), [stack induction](reports/provers/19-towers.md), [automatic lemma discovery](reports/provers/21-lemmas.md), [return sets with erasure](reports/provers/23-returns.md) and [composition proofs](reports/provers/24-composition.md), among other methods.

**Seven new decisions at 46 bits.** [Return bounds with unused arguments](reports/127-optional.md) settle six programs, including weak-head divergence of row 31. [A growing suffix](reports/128-boxes.md) settles row 53. [Row 33](reports/129-diagonal.md) remains open. Numbers refer to the [69-row input](results/arguments/remaining46.csv). [38 full questions](results/optional/remaining46.csv) · [13 weak-head questions](results/optional/head46.csv) · [Proof ledger](results/optional/proofs.json) · Replay with `python3 optional_returns.py`.

**All three 45-bit composition cases resolved.** [Cases 11 and 12 normalize](reports/125-rigid-cuts.md) by splitting words at rigid variables. [Case 13 diverges under full normalization](reports/126-last-letter.md) by a loop that tracks the last letter. The numbers refer to the [14-row input](results/arguments/remaining45.csv). [Six full questions remain at 45 bits](results/composition/remaining45.csv) · [Proof ledger](results/composition/proofs.json) · Replay with `python3 composition_proofs.py`.

**[Five full decisions at 45 bits and 24 at 46](reports/121-returns.md)** · The new calculus discovers bounds on return values and [a four-step grammar proof](reports/123-wrappers.md). Case 8 has a [53-digit output size](reports/122-swap.md). [Nine full questions at 45](results/returns/remaining45.csv) · [45 at 46](results/returns/remaining46.csv) · [Separate 46-bit head list](results/returns/head46.csv) · [Original composition reduction](reports/124-composition-rounds.md) · Replay with `python3 return_bounds.py`.

**[The last three weak-head questions on the published 45-bit full frontier](reports/118-fold.md)** · Cases 3, 12 and 13 in the [earlier stack numbering](results/stacks/remaining45.csv) all diverge. A [weighted path test](reports/119-delays.md) also resolves 46-bit case 53. A [two-kind application table](reports/120-bridge.md) handles an infinite family. All 61 archived 45-bit inputs have weak-head verdicts, with [14 full questions](results/arguments/remaining45.csv) still open. Separate head-only records remain outside this check. [46-bit frontier](results/arguments/remaining46.csv) · Replay with `python3 argument_bounds.py`.

**[28 more decisions at 45 and 46 bits](reports/112-towers.md)** · The new [45-bit](results/towers/remaining45.csv) and [46-bit](results/towers/remaining46.csv) frontiers have 17 and 70 open full questions. Read about [two identical enormous outputs](reports/113-right-application.md), [induction on a comparison](reports/114-skew.md), [an exponential interval](reports/115-forwarding.md), [finite buffers](reports/116-buffer.md) and [a factorial clock](reports/117-factorial.md). Replay all 115 inputs with `python3 tower_induction.py`.

**[Ten new stack proofs](reports/109-stack-induction.md)** · Nine decisions at 45 bits and one at 46 leave [23](results/stacks/remaining45.csv) and [92](results/stacks/remaining46.csv) full questions respectively. One stack [gains a square every round](reports/110-square-stack.md). For the open 44-bit case, [fourteen arithmetic updates](reports/111-triple-stack.md) recover its 129,098 leading lambdas. Replay with `python3 stack_induction.py` and `python3 triple_stack.py --compare`.

**[The binomial tree never ends](reports/107-infinite-fan.md)** · Case 22 at 45 bits halts at weak head in 24 steps and has no full normal form. All [261 children](reports/104-all-children.md) diverge in full normalization. An automatic induction proves that the [256-way split](reports/105-return-fan.md) continues forever. [The checkpoint recurrence](reports/108-fan-clock.md) · [32 remaining at 45 bits](results/fans/remaining45.csv) · Run `python3 fan_induction.py` to check the proof or `python3 discover_fan.py` to regenerate the diagram.

**[A different 47-bit record question](reports/106-runtime.md)** · A short Church numeral calculation separates the 151-bit example from both the runtime and output-size records.

**[Beyond the last 44-bit holdout](reports/101-neighbours.md)** · A 45-bit neighbour takes 1,376,482 head contractions and has a 21-call proof cycle. [Skipped arguments](reports/98-skips.md), [a Padovan sequence](reports/99-padovan.md) and [two uses of an application table](reports/100-call-table.md) resolve nine more programs. That search left [33 inputs at 45 bits](results/branches/remaining45.csv) and [93 at 46 bits](results/branches/remaining46.csv).

**[149 digits of work for 151 bits of output](reports/102-deep47.md)** · The initial 47-bit scan covers 10,275,069,737 closed programs. A targeted follow-up proves 3,666 full divergences and 37 normalizations in a [sample of 6,321](results/branches/panel47.jsonl.gz). [Five 47-bit programs that act like squaring](reports/103-fixed-iterate.md) · [Exact costs for 30 normalizers](results/branches/costs47.csv) · Run `python3 branch_frontier.py` and `python3 deep47.py` to replay the new evidence.

**[Six ordinal records in 38 bits](reports/97-ordinals.md)** · The first six entries of Tromp’s proposed sequence survive an exhaustive search of 82,811,806 programs. [Replay ledger](results/ordinals.csv)

**[Recursive grammars resolve 12 more programs](reports/96-grammar-frontier.md)** · [Six states decide a whole word language](reports/94-word-grammar.md) · [Application becomes exponentiation and addition](reports/95-application-grammar.md) · [17 replayable proofs](results/grammars/proofs.json)

**[Learning tables from failed proofs](reports/91-learn-flow.md)** · [Fourteen more programs resolved and fifteen exact colour minima](reports/92-learn-results.md) · [A two-parameter family with an exponential halting edge](reports/93-power-flow.md) · [Replayable proofs](results/learn_flow/proofs.json)

**[Flow with finite application labels](reports/89-model-flow.md)** · A four-label model that never proves divergence on its own gives a strict separation when combined with flow. [Nine open full-normalization cases resolved at 45–46 bits](reports/90-model-results.md) · [Replayable proofs](results/model_flow/proofs.json) · [Independent decider matrix](reports/87-reach.md)

**[Finite-chain membership settled for all 12,000 ledger divergers](reports/85-prefixed.md)** · 8,401 members and 3,599 exclusions. [Counts and last five cases](results/probes/complete.json) · [A broader decidability theorem](reports/86-operators.md) · [The earlier 383 cases](reports/84-saturation.md)

**[Finite-chain proofs of divergence in binary lambda calculus](output/pdf/finite-chains.pdf)** · [Paper source](paper/finite-chains.md) · [Five minimal 25-bit counterexamples](reports/81-five-at-25.md) · [Three probes and the 4,002 holdouts](reports/82-chain-barrier.md)

**[How many probes does a divergence proof need?](reports/80-probes.md)** · [Finite order synthesis](reports/79-probe-order.md) classifies [all 68 witnesses](results/probes/holdouts.csv) and finds 2,121 additional two-probe proofs on the ledger panel. [Generated Scheme policy](results/probes/policy.scm)

**[Rediscovering pair with Scheme Specialization Lab](reports/77-mix.md)** · A generated compiler and [a new divergence prover](reports/78-single-probe.md) that finds the smallest proof across all finite one-probe chains. [Measurements](results/mix/bench.json)

**[Tromp’s question about the 44-bit holdout](reports/77-tromp-size.md)** · The size of S has [11,912 digits](results/tromp-s.txt). [H normalizes](reports/78-tromp-bound.md). R remains open with [one equivalent test](reports/81-tromp-transfer.md) and [a necessary self-application](reports/82-tromp-self.md). The same operation admits [arbitrarily late first failures](reports/80-tromp-map.md). The [asymmetry theorem](reports/83-tromp-order.md) separates U and Y. [Two calls suffice for Y U](reports/84-tromp-relay.md). Replay with `python3 tromp.py`, `python3 tromp_order.py` and `python3 tromp_relay.py`.

**[Exact closed-term and Church lookup](reports/76-lookup.md)** · The [26 MB index](results/closed.blcdb) covers all 3,392,860,908 closed programs through 44 bits. Weak-head evaluation is decided throughout, including [a new census at 42 bits](reports/74-head42.md). Full normalization has [one open case](results/open44.csv). The optional companion adds the Church-input census through 44 bits and running maximum records through 37. [Decider comparison and a new three-label proof](reports/75-chain.md)

    python3 lookup.py 0010 010001101000011010 00010001101000011010
    # Optional, with the Church Growth repository alongside Lambweh
    python3 build_church.py ../church-growth
    python3 lookup.py --tail 000101100001101000011010

**[A proposed exact BBλ(43)](reports/score43.md)** · The comparison gives a unique winner among 840,914,719 programs. At 45 and 46 bits, [a new rule for positive iterates](reports/iterate-classes.md) proves 53 further normalizations. After [the recursive grammar search](reports/96-grammar-frontier.md), the remaining full frontiers have [39 inputs at 45 bits](results/grammars/remaining45.csv) and [96 at 46 bits](results/grammars/remaining46.csv).

**[Complete weak-head census at exactly 44 bits](reports/50-complete-head44.md)** · Of 1,573,331,752 closed programs, **1,571,466,839 halt** and **1,864,913 diverge** at weak head. For full beta-normalization, **1,567,074,167 halt** and **6,257,584 diverge**. [One case remains](results/open44.csv). [Original joint frontier](results/frontier44.csv) · [Reproduction](reports/40-survey44.md#replaying-the-evidence)

[Composition](reports/42-three-layers.md), [passing a predecessor](reports/43-passing.md), [a restart argument](reports/45-restart.md), [an exponential stack](reports/46-exponent-stack.md), [a growing word](reports/47-unary-pump.md), [a continuation chain](reports/48-forcing-chain.md), [a forced cycle](reports/49-erase-cycle.md), [a long period](reports/50-complete-head44.md), [an infinite branch](reports/51-rigid-branch.md), [a cycle after abstraction](reports/53-box-cycle.md) and [two growing-stack periods](reports/56-turn-period.md) resolve thirteen of the 14 programs left after proof exchange with David Beteta's Limb. Run `python3 advance44.py --discover` with a C++17 compiler to search the original frontier again and replay the new certificates.

The [five-layer program](reports/44-suffix-orbit.md) reaches a lambda in 27 weak-head steps. [A new induction](reports/45-restart.md) proves that it has no full normal form without deciding how long the fifth layer lasts.

The last open program takes 16 steps to expose a lambda. After 1,002,616 head contractions it has [129,098 leading lambdas and 15 arguments](reports/41-head-projection.md). Its [first fourteen arguments recur 81 times](reports/55-sibling-obligations.md). [Two nested copying proofs](reports/58-nested-copies.md) and [a split at rigid prefixes](reports/59-rigid-split.md) give nineteen questions. [An automatic comparison reduces these to three](reports/63-three-questions.md), including a [37-constructor subterm](results/core44.blc).

Inside that subterm is a [187-bit test](results/fragile44.blc) where [all 47 single cuts normalize](reports/65-eight-copies.md). The intact test remains open. [Cutting just the middle copy](reports/69-middle.md) shows that if the original program normalizes, it takes more than **2^(10^891)** ordinary normal-order beta steps and its answer has height above **2^2961** variable heads even with subtree sharing.

[A short guide to the last 44-bit program](reports/inside-44.md) · [Proofs, saved terms, experiments and two further tests](reports/73-holdout44.md)

Other methods include [a one-unit change in a divergence invariant](reports/39-delay-rates.md) and [halting by closure under exponentiation](reports/38-numeral-orbits.md). Run `python3 finish44.py` to check the 16 proofs answering gaps in the pinned Limb census.

**[Full normalization decided at exactly 43 bits](reports/34-nonerasing.md).** Of 840,914,719 closed programs, **837,753,659** have a beta-normal form and **3,161,060** do not. [Comparing Lambweh with David Beteta’s Limb](reports/33-comparison.md) left three shared holdouts. All three halt at weak head. [Three automatic inductions](nonerasing.py) settle what happens under the lambdas. Run `python3 score43.py ../Limb` to include the score comparison in the full replay.

Run `python3 finish43.py --discover` to rediscover and replay the [last three proofs](results/nonerasing43.json). [Full replay instructions](reports/34-nonerasing.md#reproduction-and-trust) · [Proof difficulty and Fibonacci numbers](reports/34b-fibonacci.md) · [Collaboration and proof exchange](COORDINATION.md)

**[Complete weak-head census at exactly 43 bits](reports/29-complete-head.md).** Of 840,914,719 closed programs, 839,955,425 halt and 959,294 diverge. [The final 35](results/head43-progress.csv) include [two halters with enormous intermediate numerals](reports/26-even-blocks.md). [A finite-orbit induction](reports/30-probe-orbits.md) and [two halting rules](reports/31-finite-actions.md) left [24 full-normalization cases in the archived run](results/full43-open.csv). Run `./replay43.sh` to verify the census or `python3 advance43.py trial` to rerun [the new procedures](reports/README.md) on the [previous frontier](reports/20-survey.md). [The search tool](survey.py) accepts individual bit strings and can distribute shared goals across machines.

**[Proposed solution for BBλ(42)](BB42.md).** [Exact score and upper bound](reports/14-score.md) · [Census and proof costs](reports/11-census.md) · [Seven stack arguments](reports/12-stacks.md) · [The last holdout](reports/13-descent.md). Run `./replay42.sh` for the full computer-assisted argument, or `python3 frontier42.py --pilot` for the last 41. The hand inductions require human review.

**BBλ pilot.** [Note 10](reports/10-bblambda.md) and the [42-bit holdout file](results/bb42.json) concern full beta-normal forms. Replay with `python3 bb42.py`. The main census below concerns weak-head evaluation.

[Research notes](reports/README.md) · [Machine-readable census](results/bits.jsonl) · [Proof ledger](results/ledger.csv)

An exhaustive search for small closed programs whose weak-head behaviour is hard to prove. Python 3.10+, the standard library suffices for the Python certificates. Limb certificates use its native Lean checker. New finite table synthesis uses z3-solver (tested with 5.5.0.0). The supplied runs used Python 3.13.5 on goblin.

## What counts as a step?

Use de Bruijn indices starting at zero. BLC encodes an abstraction as `00 body`, application as `01 function argument`, and index i as i+1 ones followed by zero. Only closed terms with no trailing bits are admitted. Alpha-renamings have one encoding.

Read applications left-associatively. With any number of trailing arguments, the sole evaluation rule is

    (λx.M) A B₁ … Bₖ  →  M[x := A] B₁ … Bₖ

Substitution avoids capture. A term halts in **exactly N** steps if N applications of this deterministic rule first expose an unapplied lambda. A closed term diverges if the rule can be applied infinitely often. A resource cutoff gives **unknown**. This is call-by-name. No reductions occur under lambdas or in unneeded arguments. The count excludes machine bookkeeping and does not credit sharing.

For D = λx.x x and Ω = D D, Ω loops in one step, λz.Ω halts in zero, and (λx.λy.y) Ω halts in one.

## Census

| Closed terms | Total | Halt | Proved divergent | Unknown |
|---|---:|---:|---:|---:|
| Through 31 bits | 1,170,376 | 1,169,097 | 1,279 | 0 |
| Exactly 32 bits | 978,447 | 977,206 | 1,241 | 0 |
| Exactly 33 bits | 1,761,907 | 1,760,518 | 1,389 | 0 |
| Through 33 bits | 3,910,730 | 3,906,821 | 3,909 | 0 |
| Through 36 bits | 24,325,850 | 24,298,093 | 27,757 | 0 |
| Exactly 37 bits | 20,414,058 | 20,391,738 | 22,320 | 0 |
| Through 37 bits | 44,739,908 | 44,689,831 | 50,077 | 0 |
| Exactly 38 bits | 38,071,898 | 38,025,615 | 46,283 | 0 |
| Exactly 39 bits | 70,125,402 | 70,051,096 | 74,306 | 0 |
| Through 39 bits | 152,937,208 | 152,766,542 | 170,666 | 0 |
| Exactly 40 bits | 130,880,047 | 130,729,744 | 150,303 | 0 |
| Through 40 bits | 283,817,255 | 283,496,286 | 320,969 | 0 |
| Exactly 41 bits | 242,222,714 | 241,955,520 | 267,194 | 0 |
| **Through 41 bits** | **526,039,969** | **525,451,806** | **588,163** | **0** |
| Through depth 4 | 3,377 | 3,212 | 165 | 0 |
| Through depth 5 | 12,016,393 | 10,542,094 | 1,474,299 | 0 |

The longest halt at exactly 41 bits takes **19,945,032,665,873** steps. Its encoding is `01000101101010000001011100111001110100010`. A 559-row graph proof and affine closure evaluation agree. The record through 41 bits remains the 40-bit champion.

At 41 bits the initial evaluator left 77,353 cutoffs. Basic divergence checks reduced these to 4,269. Longer execution resolved 530, induction 2,198, pattern matching 331, flow analysis 961 and alias analysis 174. Among the final 75, weight proofs settled 42 (two after simplification), finite algebras 23, and graph evaluation three. [Note 8](reports/08-two-states.md) derives an exact formula covering two of these halts. [Note 9](reports/09-seven.md) proves divergence of the remaining seven. Their ledger steps give the entry point of the induction or the return step for a repeated pair. One pair uses internal simplification.

At 40 bits the two longest halts have [exact symbolic costs and a proved ordering](reports/07-church.md). The last 58 cases yielded 19 weight proofs, 2 after simplification, 17 finite algebras, 14 graph halts, 3 Church halts and [3 stack inductions](reports/06-word-stacks.md). [Note 5](reports/05-stripes.md) classifies an infinite family containing the previous record holder.

The longest verified halt through 39 bits takes **125,557,300,843,682,497** head steps. Its [379-row proof and exact cost method](reports/03-long-halts.md) use shared subcomputations. One divergence rule uses [induction on two indices](reports/04-replacing-a-stack.md). [Note 2](reports/02-balanced-stacks.md) explains a limit of finite interpretations.

The two orderings overlap. A variable has depth 0, a lambda adds 1, and application adds 1 to the greater child depth. With k variables in scope the count through depth h is

    C(0,k) = k
    C(h+1,k) = k + C(h,k+1) + C(h,k)²

So depth 6 already contains 144,768,669,765,041 terms including shallower ones. Exact depth h is the difference between adjacent cumulative rows. Bit length gives a finer frontier. Each encoding has a unique parse, and the generator splits applications at every possible pair of child lengths. Counts are checked against a separate recurrence.

## How the divergence arguments work

Write H(t) for the number of remaining head steps if t halts. A head step strictly decreases H. Three other operations cannot increase it.

* Discard trailing arguments. Evaluation must first expose a lambda on the remaining prefix.
* In (λx.x M₁ … Mₖ) A, demand A. One head step puts A at the head.
* Contract an arbitrary beta redex. To see this, induct on H for a parallel beta reduction. A lambda stays a lambda. If the head redex is contracted in parallel the result is a parallel reduct of the head successor. Otherwise a single head step reaches such a reduct, by compatibility of parallel reduction with substitution. Apply induction to the successor. This also covers a sequence of internal simplifications.

The proof search uses these facts as follows.

1. **loop** and **pump** record an earlier head and its ordered arguments. Seeing it again after positive head progress, with zero or more additional trailing arguments, contradicts finite H.
2. **simplified** uses the same check with a bottom-up beta pass between head steps. Only actual head steps provide strict progress.
3. **duplicate** checks an invariant. Mark variables good, mark applications of good terms good, and mark a lambda good when its body starts with an application of two good terms, with arbitrary trailing arguments. Substitution of a good term for a variable preserves goodness by structural induction. A closed good function applied to a good argument always steps to another good application prefix, possibly followed by junk. Thus a head step is always available. This test may fire after simplification.
4. **demand** follows forced subterms, spine prefixes and selected beta contractions. Each edge to a new search state includes a head step. Returning to an ancestor would strictly decrease H around a cycle.

These are mathematical proof arguments implemented in Python. They rely on the search code and have no external proof-assistant certification. The classifiers are incomplete. A failed proof says nothing about whether a term eventually halts.

## Measuring difficulty

[The ledger](results/ledger.csv) lists every term through 41 bits that escaped the initial halting check. In the original run through 33 bits the first successful divergence rule accounts for 2,289 exact loops, 832 growing spines, 652 invariant proofs, 101 simplified repetitions and 23 demand proofs. Two others halt late. The last 12 required the additional searches below. Rule order matters. These figures measure the reach of this prover, not shortest possible proofs.

For direct loops and pumps, steps is the detection step, start is the earlier step and growth is the number of extra arguments. For simplified and duplicate proofs, steps counts head steps in the simplified search. Demand proofs have no length recorded. For late halts and dag rows the count is exact. For weight, algebra and layers it is the number of head steps before the proof applies. For shrink_weight it counts steps on the simplified term. One 32-bit term, (λx.x x) (λx.x (x (x (x (λy.y))))), takes 427 steps.

[Bit results](results/bits.jsonl) give exact-length rows. The counts and longest examples are from the initial evaluator alone. Refinement subdivides initial cutoffs. Late halts are a subset of refinement's unknown count. The final unknown list excludes all successful follow-ups. Each later field names a disjoint set of resolutions after refinement.

## Reproduce

Run the tests in the checkout with the supplied results directory. For fresh enumeration, use a separate directory containing the Python files.

```sh
python3 -m unittest
python3 blc.py run 010001101000011010
python3 refine.py --term 01000110100001100110011000110
python3 blc.py count 6
for n in $(seq 4 38); do python3 blc.py bits "$n" > "bits$n.json"; done
python3 lengths.py 39 > bits39.json
python3 lengths.py 40 > bits40.json
python3 lengths.py 41 > bits41.json
python3 refine.py $(ls -v bits*.json) > initial.jsonl
python3 retry.py initial.jsonl > replay.jsonl
python3 induction.py replay.jsonl > proved.jsonl
# patterns.py takes individual JSON files. Split the multirow input.
split -l 1 -d proved.jsonl row-
python3 patterns.py row-* > patterns.jsonl
python3 flow.py patterns.jsonl > flow.jsonl
python3 alias_flow.py flow.jsonl > pending.jsonl
sed -n '34p' pending.jsonl | python3 frontier.py /dev/stdin > frontier.jsonl
python3 -m venv solver
solver/bin/pip install z3-solver
head -36 pending.jsonl > prior.jsonl
tail -2 pending.jsonl > last-two.jsonl
solver/bin/python resolve.py prior.jsonl > first-pass.jsonl
solver/bin/python resolve.py --states 8 first-pass.jsonl > bits.jsonl
solver/bin/python complete.py last-two.jsonl >> bits.jsonl
python3 verify.py bits.jsonl ledger.csv
python3 blc.py depth 5 --workers 7 > raw.json
python3 refine.py --workers 8 raw.json > d5.jsonl
python3 depth.py d5.jsonl > first.json
python3 patterns.py first.json > dp.json
python3 flow.py dp.json > df.json
python3 alias_flow.py df.json > da.json
python3 finish.py da.json > depth5.jsonl
```

The initial evaluator uses 128 head steps and a 20,000-node traversal budget starting at step four. Refinement tries up to 32 simplified steps and a bounded demand search. For the bit census only, retry runs a Krivine machine for up to 100,000 beta steps or one million machine transitions. At 39, 40 and 41 bits, [lengths.py](lengths.py) counts the 61,375,764, 114,502,330 and 212,332,524 outer lambdas respectively by the exact syntax recurrence. All halt in zero steps. Verification checks that count, replays direct and late halts by whole-tree substitution, and checks the dag halts by both graph derivations and affine closure evaluation. It reruns the divergence rules or checks stored certificates. Earlier rows were fully enumerated. Rule order and solver choices can change which certificate appears first. Keep assertions enabled. The enumerator caches subtrees, so larger sizes can exhaust memory.

For a split replay of the 41-bit row, run the following in a fresh directory containing the Python files and the stored bit census. The first command does the full scan and can run while proof search is ongoing. Use only the fresh intermediate file, since the second command trusts its direct evaluations. Both stages together cover the same checks as verify.py. Ledger order may differ.

```sh
python3 split_verify.py scan 41 > scan41
tail -1 results/bits.jsonl > final41
python3 split_verify.py final41 scan41 ledger41.csv
```

## What resolved the last 12 through 33 bits?

The extra search in [induction.py](induction.py) takes a short head trace, examines prefixes and forced arguments, and tries the following proofs. The targets, input bits and proof parameters are in the 32- and 33-bit rows of [the census](results/bits.jsonl).

**A growing argument that never matters.** The symbolic rule replaces one or more identical arguments with a fresh opaque constant X. It stops before inspecting X. If after positive progress the computation forces another instance of the original pattern, the proof works for every closed replacement of X. The new parameter may be larger every time. Four terms yielded to this rule.

**An unbounded interval between returns.** Consider the 32-bit program `01000110001100001011010000110110`. Write

    W(a) = λy.y a
    F    = λx.x x (W(x))
    a₀   = λz.F
    aₙ₊₁ = W(aₙ)

The input takes one step to F a₀. For any closed x,

    F x        → x x W(x)
    W(x) W(x)  → W(x) x → x x
    a₀ a₀      → F

Thus F aₙ reaches F aₙ₊₁ in exactly 2n+2 steps. Every round is longer. The peel rule discovers this by tracing F X to P(X) C(X) with X opaque. It checks P(C(X)) →* P(X) and P(a₀) →* F. Induction then gives the infinite sequence. Here P(X) = X X and C(X) = W(X). This proof settled one term in the bit census and 167 in the depth follow-up.

**A loop masked by internal redexes.** Four terms needed a single selected contraction between head runs (inner). Three required a short search over several contractions (internal). For example, let F = λx.x (λy.x (x (λz.y))). Then F F steps to F (λy.F (F (λz.y))). In the argument, F (λz.y) reduces to y in two steps. One more contraction turns λy.F y back into F. This is beta reduction because F is a lambda. No eta rule is assumed. We have returned to F F after strict head progress. The internal reductions are proof steps only.

### Depth follow-up

[Depth 5 results](results/depth5.jsonl) start with 408,794 initial cutoffs. Refinement left 7,270. The depth-specific run used 5,000 beta steps or 50,000 Krivine transitions, then tried symbolic and peel proofs over six trace states. It found 446 more halts, 1,296 symbolic proofs and 167 peeling proofs. The longest halt found at that stage took 2,828 steps. This left 5,361 for the follow-up below. The full internal search was only run on the bit holdouts. The depth run did not receive the separate whole-tree replay used for the bit census.

## Finishing depth 5

| Method | Resolved | Remaining |
|---|---:|---:|
| Initial depth follow-up | | 5,361 |
| Shrink redexes and reuse earlier rules | 322 | 5,039 |
| Generalized repetition | 120 | 4,919 |
| Context-sensitive flow analysis | 4,908 | 11 |
| Preserve aliases and refine addresses | 9 | 2 |
| Cached evaluation, confirmed without caching | 2 | 0 |

[Pattern search](patterns.py) erases mismatching subtrees when comparing an earlier state with a later forced state. Each occurrence of -1 can represent an arbitrary subterm, including one with locally bound indices. A transition can substitute into a hole, which remains a hole. It cannot inspect a hole. The proof succeeds only if replay with the generalized pattern still makes positive head progress and forces another instance. Simply detecting similarity is insufficient.

[Flow analysis](flow.py) computes sets of possible lambda closures. Each program point has a syntax location, a tuple of addresses for its environment and a context recording up to k recent application sites. A closure stores a lambda location and its captured environment. Flowing a function to an application activates the operand and body. The operand's possible results flow to the parameter address. The body results flow to the application. Variables inherit the results at their address. Lambda sites return their own closures.

This is a finite overestimate. By induction on a finite big-step evaluation derivation, each returned closure must belong to the set for the corresponding site. For a variable the relevant derivation evaluates its suspended argument. For an application the function derivation supplies the closure and the body derivation supplies the result. Consequently a closed solution with an empty root set rules out every finite evaluation. An empty set before closure proves nothing. [The checker](check_flow.py) validates all local inclusions, lambda facts, activation obligations and root emptiness independently of the worklist order. It shares the syntax representation with the analyzer. Work limits and a nonempty root leave the case open.

The [alias variant](alias_flow.py) lets a variable argument keep its existing address, avoiding a merge of unrelated values. Other modes choose addresses using the captured environment or argument origins. The checker validates the same obligations for each choice. These proofs are checked in memory and the results store parameters to regenerate them.

The final two terms have a common function F = λx.λy.x y (y x). Let I = λz.z and Y = F (F F). The programs reduce in one step to F I Y and F F I Y respectively.

| Original program | Steps including the first | Distinct evaluated applications |
|---|---:|---:|
| `01000101100010011001101000000101110100110110` | 1,291,252 | 195 |
| `010001010110100010011001101000000101110100110110` | 1,292,750 | 226 |

[Memoization](memo.py) records a WHNF and its full cost. If evaluating M takes n steps to λx.B, and evaluating B[x := N] takes m, then M N costs n+1+m even on cache hits. Both counts were confirmed by [interned closures](closures.py) and an uncached [Krivine machine](retry.py). The cached field in the depth row records these two exceptions.

## Resolving the five 37-bit holdouts

[Trace samples](results/frontier.jsonl) capture pending argument counts immediately before selected beta contractions, and the largest stack so far. Every term is D F with D = λx.x x and F = λx.x (λy.B). Write K y = λz.y, with z fresh.

| B in sample order | Peak stack through 10,000,000 steps |
|---|---:|
| y (x (x (K y))) | 297 |
| x (y (x (K y))) | 378,306 |
| x (y (λz.λw.w) y) | 47 |
| x (x (K y) y) | 1,686,290 |
| x (K y) (x y) | 23,239 |

All five diverge. Their proof objects are in the `certificates` field of the last [bit census row](results/bits.jsonl). The traces above are historical observations only. To replay the certificates and audit the census with no solver installed, run `python3 audit.py`. To search for a proof of another closed term, use `solver/bin/python resolve.py --term BITS`. With `--states 1` this skips SMT synthesis and runs the standard-library rules. Use `--states 8` to include the flat preorder search with a top element. A null result means unknown.

### A syntax test for cases 1, 2, 4 and 5

The [weight rule](weight.py) checks each variable occurrence. From the body of its binder down to that occurrence, require strictly more applications than intervening lambdas. The binder itself is excluded. Unused binders impose no condition. Then compute

    w(variable) = 0
    w(λx.M)     = 1 + w(M)
    w(M N)      = max(0, w(M) − 1, w(N) − 1)

**Zero weight plus the occurrence condition implies divergence.** A head redex has weight max(w(M), w(A) − 1) for (λx.M) A. After substitution each copy of A contributes at most w(A) − 1 at the root of M, since its path has at least one more application than lambda. The zero floors on the path already contributed to w(M). All other contributions are unchanged. Thus the weight cannot increase. This inequality persists under trailing applications by monotonicity. The substituted argument is closed, so all its occurrences retain their internal binding paths, as do the surviving occurrences of M. Hence the condition is preserved too. A closed term with zero weight cannot be a lambda and must have a next head step.

For each of the four inputs, D and F both have weight 1, so D F has weight 0. The deepest uses of x in B still have more applications than lambdas between them and their binder. Each use of y under K has at least two applications above it inside B. All four proofs work before the first reduction. The extra condition matters since (λx.x) (λx.x) has weight zero and halts.

[Coverage](rule_coverage.py) measures overlap with earlier proofs. Through 37 bits the rule alone proves 13,798 divergences without stepping and another 7,596 after up to eight head steps. These overlap the ledger's first successful methods. The rule also failed to certify either million-step halter, as required.

### A four-element algebra for case 3

Here J = λz.λw.w contains an unguarded variable. After D F → F F, write G(x) = λy.x (y J y), so F = λx.x (G(x)). Use four labels. Zero means no possible WHNF. The preorder has 0 below every label and no other comparisons except equality. Give J label 1, the identity label 2, F label 3 and G(x) labels [3,1,2,3] for x = 0,1,2,3 respectively.

| Function label applied to argument | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 2 | 2 | 2 | 2 |
| 2 | 0 | 1 | 2 | 3 |
| 3 | 0 | 2 | 2 | 0 |

Read the table twice to see that **(y J) y has label y** for every y. Thus the body of G(x) has the label of x y. For nonzero x this matches the row of G(x). For x = 0 the body has label 0, below every entry of that row. The body of F has labels [0,2,2,0], exactly row 3. Finally F F has label 0.

[Search](synthesize.py) builds constraints from the actual lambda syntax, including open subterms indexed by every assignment to their free variables. [Checking](algebra.py) reconstructs those subterms and exhaustively verifies the stored table without invoking Z3. Every lambda label must be nonzero, the body label must be below the application entry for each argument, application must be monotone in its function position, and no nonzero label can be below zero.

To see soundness, interpret a closed evaluation with environments of suspended arguments. Each suspension is labeled by its expression in its captured environment. Induct on any finite evaluation derivation. A lambda returns itself. A variable forces its suspension and inherits its bound. In an application, the returned function closure has label below the function expression's label by induction. Bind the parameter to the original argument suspension. The body bound and left monotonicity put the result below the application label. Thus any returned lambda would have a nonzero label below the root label, impossible at zero. This proof uses no assumption that arguments terminate.
