# Lambweh research notes

[Jump to the parallel series on Tromp and the 44-bit holdout](#tromp-and-the-44-bit-holdout)

**[Automatic prover guide](provers/README.md)** · For a tour organized by algorithm, start here. Twenty-four chapters explain how the provers search, why their verdicts follow and where their approaches differ. [Chapters 16–24](provers/README.md#reading-the-newer-proofs) cover the newer investigations through note 132.

Notes 1–9 count weak-head call-by-name beta steps. Notes 10–16 study full beta-normal forms. Notes 17–37 develop automatic methods and study both questions at 43 bits. Notes 38–73 cover the 44-bit search. For the last holdout, start with the [short guide](inside-44.md) or the [proofs, data and experiments](73-holdout44.md). Each note states the scope of its claims. A search timeout is always inconclusive.

At 45 and 46 bits, [proving an iteration without knowing its length](iterate-classes.md) gives 53 new normalization proofs from the archived frontiers.

1. [Five tiny divergers and a sharp four-label bound](01-five-divergers.md) — A syntactic invariant settles four cases. The fifth needs exactly four labels in a specified class of proofs.
2. [A 70-bit program that defeats every finite table in our calculus](02-balanced-stacks.md) — A growing stack gives both a divergence proof and an impossibility proof for the earlier method.
3. [A 39-bit program, 125 quadrillion steps, 379 judgments](03-long-halts.md) — Compressed proofs of exact halting times and a closed formula for a family of long halters.
4. [Replacing a stack with a deeper stack](04-replacing-a-stack.md) — A finite descending induction that exposes an infinite computation.
5. [One quarter of an infinite family halts](05-stripes.md) — A periodic classification, a growth lower bound and a trillion-digit step count.
6. [Swaps, layers and growing words](06-word-stacks.md) — Three divergence inductions at 40 bits.
7. [From 125 quadrillion steps to a tower of powers](07-church.md) — Exact symbolic costs and a comparison proof for the two longest halts through 40 bits.
8. [Two states and a counter](08-two-states.md) — Exact halting times for a 41-bit family by powering two affine transitions.
9. [The last seven at 41 bits](09-seven.md) — An exponential stack, a triangular recurrence, three long repetitions and two unbounded compositions.
10. [Counting normal forms without writing them down](10-bblambda.md) — Full beta-normalization, a template theorem and a pilot on 113 public BBλ(42) holdouts.
11. [A census and two ways to prove divergence beneath a lambda](11-census.md) — All 452,574,468 closed 42-bit inputs, two full-normalization analyses and proof costs.
12. [Seven proofs by forcing a prefix](12-stacks.md) — A 31-step identity, a forwarding lemma, parity, cancellation and a ladder of strict functions.
13. [The last holdout and a descending chain of normal forms](13-descent.md) — #356, preservation under arbitrary argument lists, and related families.
14. [A proposed value for BBλ(42)](14-score.md) — An exact score recurrence and a comparison covering the full census.
15. [Three trailing arguments are necessary and sufficient for one proof of #356](15-width.md) — A sharp limit for a full-normalization induction, with an 18-step counterexample below the limit.
16. [Finding the induction hypothesis for #356](16-demand.md) — Automatic discovery of the required implications and their derivations.
17. [Doubling the number of arguments a layer can eat](17-indexed.md) — A sharp exponential threshold and synchronized cancellation.
18. [When the next call always has enough arguments](18-gain.md) — Inferring a recurrence from symbolic calls and separating a halt from divergence.
19. [A whole family behind a 39-digit halt](19-tower-halt.md) — A 371-row exact cost and a general closure theorem for halting.
20. [What is still open at 43 bits?](20-survey.md) — Both inventories, the contribution of each new method, replay and distributed search.
21. [How many arguments does the second operand need?](21-credit.md) — One worst-case inequality handles every bracketing of three or more copies.
22. [A demand cycle inside a growing term](22-shared.md) — When a repeated pending request really implies divergence.
23. [When the iterator is too large to print](23-iteration.md) — A positive full-normalization rule with eta contraction.
24. [Finding a smaller copy of the question](24-forwarding.md) — An automatic induction with a discovered period and base cases.
25. [A reserve that can grow with the word](25-composition.md) — Composition words with a variable argument budget.
26. [The two halters among the last 35](26-even-blocks.md) — A decreasing number of blocks with increasingly large even numerals.
27. [When a forced subproblem returns the identity](27-relay.md) — Two thresholds and a strengthened conclusion for finite calls.
28. [A growing suffix and a function that squares itself](28-doubling.md) — Two finite observations that control infinite computations.
29. [Every closed 43-bit program has a weak-head verdict](29-complete-head.md) — The complete lazy census, method coverage, replay and the remaining full-normalization cases.
30. [An infinite stack with a three-state test](30-probe-orbits.md) — Nested finite orbits settle four full-normalization holdouts.
31. [Two ways to count an iteration without performing it](31-finite-actions.md) — Two infinite families of halters, including a 262,155-bit normal form.
32. [A beta-only route for the two iteration proofs](32-beta-types.md) — Simple types give portable proofs for two of the four positive answers.
33. [Comparing Lambweh and Limb on 840,914,719 inputs](33-comparison.md) — The joint census, certificate exchange, trust boundaries and replay.
34. [Three inductions finish the 43-bit normalization census](34-nonerasing.md) — The last three shared inputs, non-erasing reductions and a proof replay from raw BLC.
    * [A proposed exact BBλ(43) and the price of a binder](score43.md) — A size recurrence and strict comparison for the two largest iterators, with a replay of the whole upper bound.
    * [How much search can one induction save?](34b-fibonacci.md) — An exact cost of 2n contractions and a Fibonacci count of the entire reduction graph.

### A second route through the three shared cases

35. [A finite invariant for an unbounded stack](35-ctl.md) — A comparison with BB.lhs and mxdys, 18 CTL certificates and a proof-size experiment.
36. [The first pair survives exponentially many regroupings](36-packing.md) — A composition law forces an infinite head computation under binders.
37. [A stack that pays for its next traversal](37-pair-stack.md) — A rigid head selects a necessary argument with a growing supply of pairs.

### Exactly 44 bits

[What lives inside 44 bits?](inside-44.md) follows the final holdout from its first contraction to the ternary clock, the eight-copy experiment and the six remaining pairs in one subproblem.

38. [Exponentiation without building the exponent](38-numeral-orbits.md) — Infer a missing entry in a two-class application table and separate the two verdicts on one program.
39. [The missing unit in a divergence proof](39-delay-rates.md) — One extra unit of slack closes a self-application inequality for a family of weak-head divergers.
39b. [How much of a divergence proof survives at weak head?](39b-head-invariants.md) — Strict arrow tables, numerical grades, complete developments and a projected recurrence.
40. [Fourteen programs left at 44 bits](40-survey44.md) — Two exhaustive censuses, 61 complementary answers and two more proofs on closed subproblems.
41. [Sixteen steps, then 129,098 binders](41-head-projection.md) — Two calculations agree on the head variable and its 15 arguments. Full normalization remains open.
42. [Discard one operand and recover three layers of composition](42-three-layers.md) — A prefix pays for three successive unboxings. One 44-bit program leaves both lists.
43. [Pass the previous word through a box](43-passing.md) — Three forced calls reconstruct the predecessor relation and resolve the last weak-head-only holdout.
44. [A delay of 2, 7, 37, then 161,914](44-suffix-orbit.md) — A symbolic calculation explains late returns in an open λI term. Five layers last over three million transitions.
45. [The exception starts the computation over](45-restart.md) — A grammar and a three-step restart settle the five-layer program even if all layers return.
46. [Twelve stack transitions, more than 2^(2^513) head steps](46-exponent-stack.md) — Read a stack of iterates, count a huge weak-head halt exactly, and derive its full normal form.
47. [A growing word and a missing equation](47-unary-pump.md) — Infer a second reduction from a blocked call, then prove both reductions survive a twelve-letter insertion.
48. [Follow the first argument all the way back](48-forcing-chain.md) — A delayed operand is forced by a chain of continuations. Both groupings of self-application diverge.
49. [A loop in front of another loop](49-erase-cycle.md) — Two independent probes distinguish a demanded cycle from an eager computation that could be erased.
50. [Every closed 44-bit program has a weak-head verdict](50-complete-head44.md) — An isolated 35,698-step period finishes the census. Five full-normalization questions remain.
51. [An infinite branch held in place by a variable](51-rigid-branch.md) — Two constant functions cancel at every layer, forcing an infinite descent in normal-form size.
52. [Four tree rules for two open programs](52-turn-trees.md) — A full-normalization question becomes an exact boundedness question for the number of leaves.
53. [Eight marks around a cut loop](53-box-cycle.md) — Replacing deep boxes by variables reveals an 18-edge cycle. A nonerasing mark count certifies full divergence.
54. [A stack that triples the price of an answer](54-forced-size.md) — A multiplicity invariant and a separate count of rigid variables bound the size of any finite answers to the three open questions.
55. [Eighty-one copies of fourteen arguments](55-sibling-obligations.md) — Two checks on suspended terms reduce separate lists of three and fifteen arguments to one question apiece.
56. [A loop that never needs its old stack](56-turn-period.md) — Keep just the common tree pattern across a proposed period. Two symbolic returns prove divergence, one spanning 32,297,348 transitions.
57. [A sibling that makes a 39,552-bit number of copies](57-rigid-copies.md) — If the final 44-bit program normalizes, normal order takes at least 2^1,066,757,232,088 contractions. One suspended argument suffices for the verdict.
58. [A copying proof inside a copying proof](58-nested-copies.md) — The fifth argument suffices. Any full normal form of the last 44-bit holdout would have a path too long for 64-bit node indices even with perfect subtree sharing.
59. [Cutting the last 44-bit case into independent questions](59-rigid-split.md) — A splitter recovers five independent open terms. Divergence of the saved 124-constructor term would settle the case.
60. [What changes in a block of 1,474,514 heads?](60-return-traces.md) — Across 134 measured blocks, only three to six initial observations fall outside a common suffix. Two hypotheses for the changing arguments remain open.
61. [The same ternary clock at two scales](61-ternary-clock.md) — Two blocks agree up to eight changed lead-ins and two insertions across more than 6 × 10²⁰ paired ticks. Any normal form would have height greater than 2^173.
62. [The extra child appears three heads from the end](62-three-scales.md) — A local rule predicts which unary heads gain a variable argument across three scales and 34 ternary carries. Any normal form of the last case has height above 2^394.
63. [Nineteen questions become three](63-three-questions.md) — One expansion supplies both missing words from the eighth argument. A 37-constructor subterm is equivalent to the entire fifth split.
64. [A self-call hidden behind a strict variable order](64-hidden-call.md) — A counterexample to a termination conjecture gives an automatic divergence test for λI terms.
65. [Remove any one of eight copies and it normalizes](65-eight-copies.md) — A 187-bit test inside the final case. Both factors and all 47 single cuts normalize.
66. [A 103-state proof and a 175-digit exponent](66-affine-counts.md) — Affine counts certify the exact bit lengths for 47 cuts. Any full answer to the last 44-bit case costs more than 2^(3 × 10^174) ordinary normal-order steps.
67. [Counting just one name on a path](67-marked-height.md) — Tracking the head of each neutral argument gives a path with more than 2^581 marked heads. The path survives restoring the three cuts.
68. [An arbitrary suffix disappears, then a single letter stops it](68-reset.md) — Universal normalization proofs for infinite families. One trailing A reduces all deeper cases to the same open question.
69. [An 892-digit exponent from cutting only the middle copy](69-middle.md) — A 333-state proof gives conditional bounds above 2^(10^891) for the cost and 2^2961 for the height of the last 44-bit case.
70. [A normal argument that makes the shortcut diverge](70-counterexample.md) — Two normal functions preserve endomorphisms but fail on closed, ordered normal arguments. A second pair of probes exposes literal Ω.
71. [Finding the exact calls behind a normalization proof](71-tests.md) — Four trailing B's are necessary and sufficient for preservation. A closed ordered input isolates each length in an infinite family of linear tests.
72. [Six pairs inside the last 44-bit program](72-six-pairs.md) — A necessary subproblem is equivalent to 90 calls. An independent replay and four weakenings reduce them to twelve.
73. [The last 44-bit program, from the census to two small tests](73-holdout44.md) — A map of the proofs and experiments, a factor shared by ten rows and a single cut that exposes two explicit calls.
74. [Closing the weak-head gap at 42 bits](74-head42.md) checks the last 18 cases by recovering weak-head proofs from a full-normalization archive.
75. [Compiling a divergence proof into three labels](75-chain.md) gives a strict subsumption, a uniform Church tail bound and paired decider measurements.
76. [An exact, extensible lookup for both censuses](76-lookup.md) describes the compressed indexes, trusted overlays, performance and reproduction.
77. [Can a self-applicable specializer rediscover pair?](77-mix.md) proves the optimal fixed binder probes and separates every default height. Scheme Specialization Lab generates the deciders.
78. [The smallest divergence proof in an infinite family of tables](78-single-probe.md) replaces all one-probe tables by a bitset search, computes the exact minimum label count and realizes every finite pattern of successful counters.
79. [Eliminating the table from divergence proof search](79-probe-order.md) gives a finite order representation and an exact decision procedure for the existence of a proof at any fixed probe budget.
80. [The 68 holdouts and a strict hierarchy of probes](80-probes.md) gives exact minima, a family separating every level and an unbounded saving in labels from one extra probe.
81. [Five 25-bit divergers outside every finite monotone chain](81-five-at-25.md) gives the sharp minimum, a common proof, two permanent failures and a standalone exhaustive check.
82. [Testing the other direction on 4,002 divergers](82-chain-barrier.md) finds 403 additional proofs, excludes all finite chains on 3,216 terms and isolates 383 open cases.
83. [A finite cutoff with no probe budget](83-compression.md) proves decidability for closed abstractions and a class of variable captures by rounding application outputs down.
84. [The last small square and the first growing square](84-saturation.md) uses two diagonal thresholds to exclude 378 of the remaining 383 cases and leaves five open from 39 bits.
85. [The five remaining cases and the first place a closure stops growing](85-prefixed.md) closes the ledger with two prefixed-point arguments, including a growing 39-bit computation outside every finite chain after every head prefix.
86. [Let the operators keep their labels](86-operators.md) proves a probe cutoff for arbitrary captures in operator position, extending the decidable fragment from 2,311 to 4,987 ledger terms.
87. [Which proofs travel?](87-reach.md) measures independent coverage, exact minimum portfolios and the fate of apparent subsumptions on larger panels.
88. [Two probes beat any fixed call history](88-flow-separation.md) proves that one probe transfers to flow, then gives a family where a single two-probe table defeats every fixed depth.
89. [A table that proves nothing on its own](89-model-flow.md) combines application labels with flow and proves a four-label minimum for a family that escapes every fixed history and every finite monotone chain.
90. [Nine open programs fall to flow with model labels](90-model-results.md) resolves nine full questions at 45–46 bits, measures 179 further wins on the old matrix and minimizes the model sets used by the new proofs.
91. [Learning a table from a failed proof](91-learn-flow.md) extracts ground equations from abstract returns and splits conflicting transitions while preserving every previous distinction.
92. [Fourteen more programs and fifteen exact colour minima](92-learn-results.md) measures the search and independently excludes all smaller tables for the new proofs at histories zero and one.
93. [An exponential edge and a quadrant of divergence](93-power-flow.md) generalizes a 46-bit holdout to two independent powers and classifies every pair, including exact head times on the terminating boundary.
94. [Six states decide a language of nested lambdas](94-word-grammar.md) synthesizes a minimal deterministic grammar shared by two 45-bit holdouts and classifies every word, including its terminating exceptions.
95. [A grammar in which application is exponentiation and addition](95-application-grammar.md) proves three 46-bit programs normalize, derives a tower on Church inputs and counts copies of variables in the result.
96. [Growing a recursive grammar from a computation](96-grammar-frontier.md) certifies infinitely many finite expansions of seven residuals and accounts for 12 new source verdicts across all three methods.
97. [Six ordinal records in 38 bits](97-ordinals.md) checks the first six entries of Tromp’s proposed sequence using rigid constructors, identity projection and symbolic bounds on every branch.
98. [A skipped argument forces an infinite branch](98-skips.md) tracks which argument survives repeated erasure in a 45-bit program.
99. [A Padovan sequence down the first branch](99-padovan.md) proves divergence at 46 bits and derives the entire arity sequence from nested words.
100. [One table, two meanings of a cycle](100-call-table.md) proves full normalization by quotation, full divergence by nonerasing cycles and weak-head divergence by consistent equations.
101. [Two heads with fifteen arguments](101-neighbours.md) compares the 44-bit holdout to a 45-bit relative and records nine new decisions at 45–46 bits.
102. [A 47-bit program takes 149 digits of work to print 151 bits](102-deep47.md) reconstructs the output and compares proof size and exact runtime in a sample of 6,321 programs.
103. [Five different squaring operations hiding in 47 bits](103-fixed-iterate.md) reduces five programs to 256 iterations apiece and counts their full outputs by tracking how far variable references move under binders.
104. [All 261 children ask the same question](104-all-children.md) isolates a single closed factor equivalent to each argument of the wide head in 45-bit case 22.
105. [A binomial tree inside 45 bits](105-return-fan.md) finds 256 disjoint paths and verifies a 110-digit number of successive rounds with a reusable graph transformation.
106. [A different 47-bit record question](106-runtime.md) bounds ordinary normal-order steps from below by counting how many times a binder can copy its operand.
107. [The binomial tree never ends](107-infinite-fan.md) proves full divergence of 45-bit case 22 by discovering eight stack summaries and a growing chain of unary returns.
108. [A clock that multiplies by about 54 trillion](108-fan-clock.md) derives an exact second-order recurrence for the gaps between checkpoints of the infinite tree.
109. [When one stack overtakes another](109-stack-induction.md) proves nine divergences by comparing chains of arguments, including a transfer to 46 bits.
110. [A stack that gains a square every round](110-square-stack.md) proves that a 45-bit function diverges on every argument by counting how many calls a token can forward.
111. [Why there are 129,098 lambdas](111-triple-stack.md) derives the 44-bit head by arithmetic, extends the calculation to an infinite family and pairs two variables in any full normal form.
112. [Two counters hiding in a lambda term](112-towers.md) introduces 28 decisions on the 45- and 46-bit frontiers and explains twelve proofs by synchronized iteration.
113. [Two programs with the same enormous normal form](113-right-application.md) proves closure under application for a class containing every positive Church numeral and calculates three outputs.
114. [A comparison that proves its own recurrence](114-skew.md) uses the diagonal of an asymmetric comparison to prove the next row.
115. [An interval of calls that can never return](115-forwarding.md) traps an execution between exponential boundaries and proves five further divergences by tracking which arguments survive.
116. [An arbitrarily large stack controlled by a finite buffer](116-buffer.md) counts spare slots and proves that a finite traversal always ends at capacity.
117. [A factorial clock in 46 bits](117-factorial.md) gives the exact gaps between successive stack checkpoints, including a floor of Euler’s number times a factorial.
118. [Five questions for a stack of arbitrary length](118-fold.md) proves weak-head divergence of 45-bit case 3 by discovering the extra hypotheses needed to extend a stack by two entries.
119. [How far is a variable from the root?](119-delays.md) derives a weighted path test that proves 45-bit case 12 and transfers to 46-bit case 53.
120. [Two kinds of argument at every level](120-bridge.md) proves 45-bit case 13 for every positive exponent and tests the rule on 3,873 variations.
121. [What could a finite application possibly return?](121-returns.md) generates and checks simultaneous bounds on finite returns, proving 27 full divergences across 45 and 46 bits.
122. [A 45-bit program with a 53-digit output size](122-swap.md) proves normalization twice and counts the index shifts in a compact word calculation.
123. [Let a failed call propose the next lemma](123-wrappers.md) discovers a grammar for case 10 and measures the reach of the head and full application calculi.
124. [Three open programs become one finite-round problem](124-composition-rounds.md) reduces cases 11–13 to a demand tree and proves termination of an entire class of branches.
125. [Two rigid variables can hide an arbitrarily large calculation](125-rigid-cuts.md) proves full normalization of cases 11 and 12 by cutting composition words, with proof heights 9,400 and 303.
126. [An infinite reduction that remembers one letter](126-last-letter.md) proves full divergence of case 13 and an infinite family by following three adjacent pairs.
127. [Let a call finish without evaluating its argument](127-optional.md) extends return bounds to programs with erasure, proving six divergences at 46 bits.
128. [Four peels and three more boxes](128-boxes.md) proves full divergence of row 53 by tracking a growing suffix across an infinite family.
129. [An exponential stack inside an open program](129-diagonal.md) derives the exact arguments generated by a diagonal operator in row 33 and isolates the missing induction.
130. [Closed programs through 48 bits](130-sweep.md) gives the partition proof, census, proof ledgers, open questions and timings for a bounded sweep of 37,986,944,084 programs.
131. [A 249-digit wait for the identity](131-reversed-parity.md) proves the exact output of a reversed iterator family by a parity law with two exceptional cases.
132. [A 259-digit wait, a six-state proof](132-identity-layers.md) proves a cancellation law for layers of mixed exponents and uncovers a 5,100-digit wait.

## Tromp and the 44-bit holdout

These 25 notes developed in parallel with the main series. Both use numbers 77–101. References within the Tromp and graph notes follow the numbering below. The original filenames and links are preserved.

Start with the [44-bit problem in Lean 4](../Holdout44.lean) or the [introductory guide](inside-44.md). The last three notes describe the automatic proof techniques developed during this investigation.

77. [John Tromp's second application of TTA](77-tromp-size.md) computes all 11,912 digits of the normal-form size of S by tracking variable depths.
78. [An enormous normal form inside a possibly divergent program](78-tromp-bound.md) proves H normalizes and gives a lower bound above 2^(10^1000) on first-parameter uses.
79. [The seven children of R reduce to one](79-tromp-r.md) isolates the fourth child and proves the last three cut obligations.
80. [The first failure of Tromp's operation can be arbitrarily late](80-tromp-map.md) embeds repeated self-application and constructs a closed normal starting point for every first failure.
81. [How to remove the fourth child's outer calculation](81-tromp-transfer.md) proves two transfer laws and reduces R to one equivalent open test.
82. [A normalizing term that must survive self-application](82-tromp-self.md) shows that divergence of (H x) (S x) or (H x) (H x) would settle the 44-bit holdout and proves the reversed cut normalizes.
83. [U preserves normalization. Y does not.](83-tromp-order.md) gives the domain of U and a 52-bit normal Z such that Z Y normalizes and Y Z diverges.
84. [Y U in two calls](84-tromp-relay.md) isolates a composition square, removes a repeated argument and reduces 56 calls to two open tests.
85. [Both calls close. Y U has a full normal form.](85-tromp-shield.md) proves the two original calls and gives a direct proof using a new rule for partial applications.
86. [A 548-letter expression that can be removed indefinitely](86-tromp-wrapper.md) proves a four-test invariant for arbitrary arguments and shortens the Y U proof.
87. [Self-application of Y reduces to three calls](87-tromp-nine.md) gives the nine-input action of Y X, a two-input reduction and a replay from three necessary tests.
88. [Three self-application tests share one calculation](88-tromp-eight.md) proves two application laws for S and transfers the three tests into eight instances of a common problem.
89. [The entire outer computation disappears](89-tromp-absorb.md) proves an equivalence for arbitrary parameters, using a symbolic test for inert arguments.
90. [Six fixed calls inside self-application](90-tromp-common.md) separates the remaining tests for Y Y and proves a seventh fixed call normalizes.
91. [Two arguments suffice, and one does not](91-tromp-binary.md) proves a domain theorem for F X Q and gives a 38-bit separating function.
92. [Twelve calls for the smallest test, three tests for the six](92-tromp-twelve.md) extracts exact calls on an unknown function and reduces the fixed part of the Y Y criterion.
93. [The two inner normal forms and the shared call](93-tromp-specialize.md) proves two necessary subterms normalize and identifies repeated obligations on the actual input β.
94. [Four tests disappear by cutting a single argument](94-tromp-rows.md) reconstructs the twelve generators as three rows and proves either larger row implies the smallest for arbitrary Q.
95. [Two applications of one operator](95-tromp-observe.md) checks the 76-call families, reduces the smallest generator to its shared premise and proves that both remaining applications already require that premise.
96. [The domain of h has a fixed part and a six-test part](96-tromp-domain.md) proves that normalization of h alone forces the shared premise and extracts four tests for h itself.
97. [Four boxes suffice and three do not](97-tromp-boxes.md) gives sharp depth separations and a 561-call proof reducing the entire smallest row to normalization of h.
98. [A repeated operation inside the larger argument](98-tromp-arguments.md) reconstructs both parameters, simplifies the larger one and gives a common family of argument tests.
99. [What can we reuse when a term appears twice?](99-graph-bank.md) describes the interned closure graph, replayed proof bank and a comparison on 404 archived hard goals.
100. [When one unknown blocks a loop proof](100-graph-induction.md) derives two growing divergence proofs automatically by finding a common induction on a stack prefix.
101. [Four nested returns share one 22-parameter pattern](101-graph-returns.md) gives replayable symbolic families of 2, 8, 26 and 80 heads and measures sharing in the 44-bit holdout.
133. [Does the loop start before the first lambda?](133-graph-sweep.md) replays closure-family proofs on the sweep and distinguishes head loops from divergence under a binder.
134. [A wait with 2,295,533,577,842 digits](134-fixed-clock.md) proves the exact weak-head clock for two 49-bit programs returning six bits.
135. [Closed programs at 49 and 50 bits](135-through50.md) records the enumeration of 104,068,210,552 more inputs, the proof counts and 774 additional graph decisions.
136. [Five copies and an exact score](136-five-copies.md) computes the 48-bit candidate’s output size and proves left association uniquely maximizes it among all 14 bracketings.
137. [Reducing the 45–50 bit holdouts](137-thin.md) settles 92,774 more programs and distinguishes the two remaining lists at 46 bits.
138. [Which suspended arguments can a proof ignore?](138-lazy-flow.md) proves the demand-driven flow rule and explains its independent certificate checker.
139. [A wrapper hides the doubling lemma](139-eta.md) resolves row 14 of the 38 full questions at 46 bits by transferring a result from 37 bits.
140. [Two indices turn into their sum](140-doubling-pairs.md) discovers a common divergence induction for 54 inputs from the two most repeated 46-bit goals.
141. [Three programs, sixteen steps, three different answers](141-neighbours.md) collects all 51 nearest closed neighbours of the 44-bit holdout and ten variants with the same syntax tree shape.
142. [Ask about any closed program through 50 bits](142-lookup50.md) combines bounded native evaluation with compressed residual answers, costs and output sizes.
143. [One more bit of context and 3,290 fewer holdouts](143-swarm.md) gives Boolean address selection and the updated 45–50 bit lists. [Note 143a](143a-tower-feedback.md) resolves one of six specialist 45-bit questions by an exponential recurrence.
144. [How difficult is a tiny program?](144-discovery.md) gives a reusable 2,094-question benchmark and a self-contained explorer of the nine independent searches.
145. [An identity on numerals that cannot normalize](145-numeral-identity.md) explains the exceptional neighbour in a sample of 1,481 closed programs.
146. [A two-bit edit takes a trillion digits off the clock](146-curiosities.md) explores every nearest neighbour of the 49-bit six-bit-output clock.
147. [Which provers would we lose by pruning the portfolio?](147-coverage.md) measures all subsets, tests an apparent subsumption on another corpus, and recovers proofs by shortening the stored environment.
148. [Can intersection types find new halters?](148-intersections.md) develops a small checker, compares five searches with simple typing and settles 195 more programs through 50 bits.
149. [Two applications bring us back to a numeral](149-return.md) gives the exact 47-bit return map and a 63-node strong proof for a term with no simply typed reduct.
150. [Infinite paths inside programs with normal forms](150-paths.md) finds three self-reproducing subterms and two more strong proofs by revisiting erasures.
151. [How deep an intersection does a program need?](151-ranks.md) describes rank-bounded inference, the argument for the lower bounds, and ten new strong proofs.
152. [A cheap high rank and an expensive low rank](152-rank-cost.md) compares 444 minimum ranks, proves two contrasting families, and computes the exact 48-bit return map.
153. [Two infinite paths hidden by erasure](153-discarded.md) settles the last two strong-normalization questions from note 150 by finding recurring subterms.
154. [Compressing rank inference without sharing the wrong type](154-compressed.md) settles 167 interrupted programs, including a strong proof of minimum rank 23.
155. [Thirteen iterations hiding behind a constant](155-compression.md) computes two 47-bit normal forms and proves an exact exponential saving on iterated self-application.
156. [A loop in the part about to disappear](156-erasing.md) finds 92 full normalizers including 49 with infinite reduction paths.
157. [Three observations inside the 44-bit mystery](157-parameterized.md) force a minimum rank of at least ten, conditional on typability, and three components at the first binder.
158. [A 47-bit program of minimum intersection rank 131,082](158-rank-iterator.md) derives an exact rank formula for a family of Church iterators without unfolding their powers.
159. [When finishing a countdown creates a larger one](159-rank-relays.md) gives two inductive divergence rules and the 33 new decisions from the rank experiments.
160. [A countdown whose proof rank grows without bound](160-triangular-rank.md) derives a symbolic stack invariant and proves full divergence for three more 50-bit programs.
161. [A smallest type that cannot make the call](161-rank-siblings.md) raises the 44-bit first-domain width bound to four and shows exactly how much rank survives in two finite projections.
162. [Rank two, unbounded width](162-width.md) gives a square-root width law and proves full divergence for four more programs.
163. [Which halting algorithms earn their place?](163-halting-comparison.md) compares 26 configurations on 1,962 distinct normalizers and tests portfolios with equal total CPU budgets.
164. [How little of the normal form must we keep?](164-lazy-halt.md) explains lazy closure sharing, 177 more full halts and a 541-digit normal-order step count.

## Formal verification at 44 and 45 bits

[The original four holdouts in BLC and named lambda notation](../VERIFICATION.md)

175. [Can we check three billion answers without listing three billion proofs?](175-verifying-44.md) gives a Lean coverage theorem through 44 bits, one explicit exception, the native trust boundary and two certificate bugs found by replay.
176. [Fourteen contractions expose five twos](176-five-twos.md) proves an exact Church numeral of value 2^65536 and gives a reusable normalization test for application trees.
177. [How expensive is one step back from the 44-bit mystery?](177-inverse.md) converts infinitely many inverse substitutions to a finite test. The sharp answer is 50 bits.
178. [Two stacks of swaps, one subtraction](178-two-counters.md) proves a 45-bit divergence and an exact quadratic clock for every second return.
179. [Verifying one more bit](179-verifying-45.md) extends the Lean classifier to 45 bits with 11 formal exceptions. Five individual kernel proofs close gaps in the automatic search.
180. [Eight proofs bring the two 45-bit frontiers together](180-eight.md) transfers six negative and two positive answers to Lean. That stage left three full questions at 45 bits.
181. [Five branching calls in a proof of the infinite fan](181-five-branches.md) uses one return-set theorem for a concrete cycle and two abstract tables. The largest needs multiple answers at just five keys.
182. [Normalization certificates with two rigid barriers](182-checked-cuts.md) checks two large proofs by a single composition rule, including the cases previously handled by a separate depth argument.

## The original four full-normalization exceptions

184. [The 217-step holdout grows an infinite lambda prefix](184-infinite-prefix.md) proves that 45-B has no full β-normal form. Each pair of index changes leaves one more permanent outer lambda.
185. [The 44-bit problem as extinction in a forest](185-ternary-extinction.md) gives a finite generation rule, an initial population of 86,355 and an exact weighted offspring count for 44-A.
186. [The argument that 45-A appends twice](186-append.md) reduces 45-A to one call whose operator and operand both normalize, and exhibits a counterexample to a stronger closure claim.
187. [Five unused binders and a second iteration problem](187-delayed-composition.md) relates 45-C to a modified 44-A operator, proves a five-binder lower bound and gives an ordered-tree criterion that respects erasure.

## Transferring Church Growth results

188. [Counting binder crossings and sharing head reductions](188-weighted.md) fills all 95 missing cost pairs in the 177-program normalization benchmark. [Exact sizes and step counts](../results/halting/weighted.csv)
189. [A class of arguments that always returns another call](189-reachable.md) proves in Lean that 45-A has no full normal form, leaving just 45-C at exactly 45 bits.
190. [Three survivors among infinitely many trees](190-trees.md) discovers a grammar of reachable arguments and automatically classifies all application trees of a 31-bit leaf.

## Full normalization at 46 bits and three size comparisons

191. [Two selectors force each other to keep moving](191-selectors.md) classifies every application tree of an erasing leaf and solves two 46-bit programs.
192. [The unique leader among known 44-bit normalizers](192-score44.md) compares 1,567,074,167 programs with a single four-copy spine.
193. [A box remembers the previous word](193-boxes.md) proves that a visible or once-buried letter keeps the head computation alive.
194. [Two lengths, one multiplied by three and one by seven](194-box-clocks.md) preserves a suffix through a growing composition.
195. [Two permanent binders per round](195-prefix.md) finds a cancellation law that builds arbitrarily long lambda prefixes.
196. [Nineteen full-normalization questions at exactly 46 bits](196-frontier46.md) joins the two searches and replays 92 Limb certificates. [Open inputs](../results/reconcile46/full46.csv)
197. [Scoring the classified normalizers at 44, 45 and 46 bits](197-audit.md) gives the three winners and accounts for every classified positive source.
198. [Three unboxings and an argument that must be used](198-box-stack.md) proves weak-head divergence for specialist row 22.
199. [Putting a size on the two rigid-cut proofs](199-score-cuts.md) charges a hidden block by how much it can multiply its future operand.
200. [A size bound from the cost of replaying a normalization proof](200-bounds.md) uses the finite work of a prover that discards sizes.
201. [Fourteen 46-bit competitors and an exceptional square](201-appenders.md) bounds fourteen relatives of the winning program.
202. [A 46-bit nested square beats the listed 48-bit spine](202-nested-square.md) derives two improved 46-bit examples, the winning recurrence and an improved 48-bit lower bound.
203. [A million exponentiations short](203-square-lean.md) verifies the 46-bit nested square and the listed 48-bit spine in Lean, from their BLC encodings to a tower gap between their full normal-form lengths.
204. [A 47-bit winner recovered from a 49-bit census](204-archive47.md) transfers an exhaustive comparison by padding and bounds a recursive type by a weighted stack. [Three calls erase two layers of appenders](204b-three.md) gives the first of four exact answers at 48 bits.
205. [An induction counter and a hidden 47-bit tree](205-archive48.md) derives an output bound from a proof that forgets iteration counts. [An odd count eats the next argument](205b-odd.md) beats a fifteen-copy spine. [A long row of identical pairs](205c-blocks.md) changes its effect after one pass.
206. [Putting the nested square between two clocks](206-benchmark49.md) proves two tower gaps and rules out the archived 49-bit normalizers as challengers to Melo. [Two changes of seed](206b-square.md) solves a fourth deep 48-bit orbit.
207. [The largest outputs in the 47–49-bit normalization archives](207-archive.md) combines the proofs, derives new bounds for multiset rankings and recursive types, and reconciles [131 decisions](../results/archive47/decisions.csv).
208. [Powers hiding in the operands](208-runtime49.md) detects seven synthesized Church numerals, proves a recursive stack rule and computes an exact score. [Doubling a power under a rigid head](208b-doubling.md) tracks one surviving call through arbitrarily many erasures.
209. [Three disguises of one 48-bit program](209-transfer49.md) transfers and extends Church Growth proofs to 511 sources.
210. [Six bits buy another level of iteration](210-iterate49.md) gives exact normal forms for an infinite family. [Counting a neutral twice](210b-readback.md) prices 21 demand normalizers with linear weights.
211. [Can a 49-bit program manufacture its missing numeral?](211-runtime49.md) reconciles 1,323 more decisions and lists [688 open programs](../results/runtime49/remaining.csv). [An upper bound from a proof that discards the answer](211b-budget.md) bounds all 48 directly certified positive scores.
212. [Seven of the last eight runtime powers](212-power.md) collects [a grammar for reversed two](212a-reverse.md), [two countdowns and a doubling clock](212b-external.md), [cycles with checked assumptions](212c-operands.md) and [a period-three sequence of seeds](212d-residues.md).
213. [Let a lambda have grade zero](213-grades.md) settles five 46-bit programs and 41 at 49 bits. [Strictness under every argument stack](213b-strict.md) and [an iterator that pays for its next level](213e-height.md) settle two more. The open cases yield [nested feedback laws](213c-feedback.md), [a constant that disappears](213d-resets.md) and [a lower bound of $2^{4096}$ weak-head steps](213f-words.md).
214. [Twelve open at 46 bits, 625 at 49](214-frontiers.md) reconciles 70 full-divergence decisions with [the 707 earlier unknowns](../results/round214/ledger.csv).
215. [Two calls suffice to force an infinite readout](215-six.md) solves case 6 with three recursively defined classes of arguments.
216. [Eleven falls to five grade calculations](216-eleven.md) interleaves local reduction with inference of symbolic bounds.
217. [A computation longer than $2^{4096}$ that never returns](217-words.md) proves weak-head divergence of case 28 using [a finite counter test](217a-counters.md), [a parity switch](217b-algebra.md) and [a regular language of successful proofs](217c-family.md).
218. [Three 46-bit proofs and the programs they also settle](218-frontiers.md) brings the 46-bit list to [nine](../results/round218/remaining46.csv) and tests the methods at 47 through 50 bits.
219. [Which of the fourteen wins?](219-scores.md) derives an exact cost recurrence for a word that doubles and appends 64 operators at each step.
220. [A function that renews its own calling convention](220-heads.md) solves case 7 and explains the 857 arguments of case 32.
221. [A diverging combinator language with only two live arguments](221-full.md) solves case 5 even though an instruction can consume ten arguments.
222. [Constant towers and a self-applying triangle](222-search.md) proves two infinite families divergent and tests two grade improvements independently.
223. [Seven left at 46 bits, 88 at 47](223-frontiers.md) reconciles both panels and transfers 19 decisions to 49 bits.
224. [A hundred thousand returns through a stack of templates](224-relay.md) gives a lower bound for case 32 using 38 of the 846 returned operands.
225. [A binary countdown on an infinite branch](225-full.md) solves case 14 with gaps of 3, 7, 15, 31 and beyond.
226. [A comparison test inside a diverger](226-three.md) proves that case 3 never returns a lambda.
227. [Five full questions left at 46 bits](227-frontiers.md) projects recurring calls onto the arguments that matter and tests two divergence families through 50 bits.
228. [Three live arguments in a composition machine](228-heads.md) solves 47-bit rows 120 and 559.
229. [One copy suffices for the countdown](229-full.md) resolves row 25 and two larger relatives.
230. [Two pairs of 47-bit questions](230-grade.md) proves full normalization for every application tree of a single operator and identifies a common reduct for two open programs.
231. [Seven divergers from two tests on an operator](231-probes.md) develops identity probes and exponential cancellation thresholds. [A table whose numbers point to returns](231b-pointers.md) resolves rows 474 and 476.
232. [Fourteen decisions at 47 bits](232-frontiers.md) brings the list to [74](../results/round219/remaining47_232.csv) and tests the methods through 50 bits.
233. [Five infinite climbs](233-heads.md) and [a normalization proof by words](233b-word.md) resolve six 47-bit programs.
234. [Constant resets turn application into arithmetic](234-full.md) prices three normal forms. [Three infinite descents](234b-extra.md) rule out three others.
235. [Two composition pumps](235-grade.md) finds a witness under 149 openings in row 548.
236. [Tables of operator answers](236-tables.md) and [the order of the waiting arguments](236a-lists.md) prove fourteen weak-head divergences.
237. [Forty-six full questions left at 47 bits](237-frontiers.md) records 28 decisions there and 35 at larger widths.
238. [Three ladders of growing wrappers](238-full.md), [two word obstructions](238b-words.md) and [a hereditary subterm](238c-ladder.md) exclude six 47-bit normal forms.
239. [Reading a composition word backwards](239-grade.md) covers two suffix proofs, an infinite rigid branch and a doubling law.
240. [Five ways to renew a square root, and binary subtraction](240-heads.md) proves six weak-head divergences.
241. [Synthesizing a comparison](241-probes.md) tests sixteen candidate tables by induction. [How many operands are enough?](241b-stacks.md) derives two stack grammars.
242. [Twenty-five full questions left at 47 bits](242-frontiers.md) records 21 decisions there and another 33 across larger widths.
243. [Erasure that protects the next call](243-full.md) and [a countdown that builds its own successor](243b-extra.md) settle 177, 322 and 338.
244. [Counters and neutral towers](244-grade.md) finds a normalizer at 254 and excludes three other programs.
245. [A wrapper that forgets its own parameter](245-heads.md) settles 333 and studies a growing stack in 170 and 264.
246. [An argument may arrive with more arguments](246-relays.md) generalizes the probe search to two-argument operators. [A forbidden product](246b-product.md) solves 394.
247. [Fourteen full questions left at 47 bits](247-frontiers.md) records eleven new answers there and 21 more at larger widths.
248. [Removing one level from a word of compositions](248-full.md) settles 306 and 202.
249. [A hidden identity and descending counters](249-grade.md) settles 391 and 258, then a three-generation induction settles 503 and 523.
250. [When the arity grows forever](250-heads.md) proves weak-head divergence for 170 and 264.
251. [Two copiers inside reverse composition](251-reverse.md) gives a common tree theorem and conditional size bounds for 232 and 547.
252. [Six full questions left at 47 bits](252-frontiers.md) records eight new full negatives and their 49-bit copies.
253. [Three countdowns that build a fourth](253-heads.md) settles 527. [Counting a demanded prefix](253b-cost.md) gives a conditional cost bound for 345.
254. [How many constant binders can a copier swallow?](254-full.md) gives an exponential threshold for 296.
255. [The price of a neutral separator](255-copy.md) adds lower bounds across branches of 547.
256. [A fourteen-step induction](256-copier.md) proves full divergence for 232 by computing a repeating language of words.
257. [Three full questions left at 47 bits](257-frontiers.md) records the six decisions across two widths.
258. [BBλ through 50 bits](258-scoreboard.md) tabulates full holdouts and leading witnesses, and scores a third copy of the nested square.
259. [From 67 billion normalizers to 1,483 candidates](259-archive.md) reconstructs the 50-bit positive archive.
260. [Three nested loops, a changed binder and a self-reproducing stack](260-search.md) bounds deeper inductions and detects weak-head divergence.
261. [One winner in the 50-bit positive archive](261-bounds.md) ranks the full shortlist.
262. [When doubling both arguments still terminates](262-words.md) proves a word termination criterion and shows why a third copy of F never returns.
263. [The triple square leads the 50-bit archive](263-ranking.md) incorporates 125 decisions at 48 and 50 bits and updates the scoreboard.
264. [A period-four theorem for a tower of operators](264-binary.md) proves normalization of 48-bit row 404 and its even-seed family. [The growth comparison](264b-melo.md) proves a lower bound of 32,768 hierarchy levels. [Discovering the period](264c-discovery.md) reconstructs the table from the application equation.
265. [Adding indices by discarding arguments](265-constants.md) solves nine cases at 50 bits. [Four recursive classes](265b-classes.md) exclude a normal form for 48-bit row 717.
266. [How many operands does the next block need?](266-blocks.md) distinguishes two forms of divergence by demand.
267. [Three applications turn feedback back into a numeral](267-cycle.md) gives an exact recurrence for another 48-bit challenger.
268. [Three ways to hide a return in a list of operands](268-pushers.md) proves a multiset termination rule and three weak-head negatives.
269. [Row 404 changes the leaders at 48 and 50 bits](269-literals.md) settles the last literal-numeral cases and updates the scoreboard.
270. [Holdouts and champions in binary lambda calculus](../paper/frontier.md) brings together the census, the champion proofs and the links to Lean. [PDF](../output/pdf/lambweh-frontier.pdf) · [Open inputs](../results/paper270/holdouts.csv) · [Counts and leaders](../results/paper270/sizes.csv)
271. [Four copies reverse the order](271-crossing.md) compares X and H and gives a rank test. [Seven copies](271b-loop.md) marks the first full failure for both X spines. [All 64 X shapes](271c-trees.md) covers two through six copies. [The mixed census](271-mixed.md) settles every X/H tree through four leaves.
272. [Row 404 from bits to a normal form in Lean](272-period.md) checks both champion programs, the exact score recurrence and the comparisons. [Two hierarchy levels in four rows](272-growth.md) explains the lower bound and the Lean proof for the previous 50-bit leader.
273. [Almost every large X/H tree lacks a full normal form](273-density.md) counts trees avoiding [three Lean-checked obstructions](../formal/period/Inherit.lean). [All 102 small trees](../results/period/mixed.csv).
274. [The first unbounded sequence of Ackermann calls](274-tiny.md) gives the 32-bit minimum argument. [The path theorem](274-minimal.md) reads a finite level from a single leaf. [Two 43-bit controllers](274-permutations.md) lead to a minimal 12-state normalization test.
275. [When an answer buys the next hierarchy](275-hierarchy.md) compares the 32- and 37-bit thresholds and proves an exact count of diagonal calls. [Automatic comparator](../hierarchy275.py) · [Lean proof](../formal/period/Depth.lean)
276. [Three applications per diagonal](276-reversal.md) proves totality and sharp growth bounds for the 32-bit reversal. [Lean proof of the lower bound](../formal/period/Reversal.lean)
277. [One challenger for the 32-bit crown](277-champion.md) narrows the comparison to a single swap at inputs 8 modulo 12 and fixes the diagonal depth of J's record on every sufficiently large cutoff. [Replay](../champion277.py)
278. [Two calls pay for an arbitrarily tall reversal](278-champion.md) settles the last 32-bit comparison. J wins the running Church-index competition through 32 bits. [Exact domains and the final comparison in Lean](../formal/period/Domains.lean)
279. [Why the answer at six beats Ackermann of Ackermann of six](279-diagonal.md) explains the two diagonals, the change in exact depth and [the new integer recurrence](https://github.com/rain-1/church-growth/blob/4f86a8201b4710332c17104da84924615f348532/reports/478-diagonal.md).
280. [Two exposed copies force an endless return](280-guards.md) proves 103 more full divergences at 48 and 50 bits, including 31 weak-head failures. [Replay](../guard280.py) · [Ledger](../results/guards280.csv)
308. [Extending A361211, the self-delimiting lambda Busy Beaver](308-prefix.md) gives the six entries through 38 and finds a 35-bit winner that needs its data bit and returns 3,638 bits. [Proposed b-file](../results/prefix308/b361211.txt) · [Census](../prefix308.cpp) · [Residual proofs](../check308.py) · [Direct universal-machine replay](../witness308.py)
309. [When the data bit turns a composition into two copies](309-data.md) proves weak-head divergence for two 38-bit strings. [Word checker](../words308.py)
310. [Iterating the Ackermann diagonal in thirty bits](310-thirty.md) proves the even lower bound from six and a running bound at every cutoff from six. [Paper](../output/pdf/thirty.pdf) · [Lean](../formal/thirty/Main.lean) · [Replay](../formal/thirty/replay.sh)
311. [The odd inputs of the thirty-bit program](311-odd.md) gives the exact numeral threshold, an explicit upper bound and a comparison with both neighbours in Lean. [Odd theorem](../formal/thirty/Odd.lean) · [Peaks](../formal/thirty/Parity.lean)
312. [The last diagonal bounds the full answer](312-even.md) proves the even upper bound at every input, extends the lower bound to every positive even input, and identifies the unique running record from cutoff four. [Lean](../formal/thirty/Sandwich.lean) · [Records](../formal/thirty/Records.lean) · [Paper](../output/pdf/thirty.pdf)
