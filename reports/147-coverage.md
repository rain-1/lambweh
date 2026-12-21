# Which provers would we lose by pruning the portfolio?

*Lambweh note 147 · An exact subset search on the [discovery matrix](../results/discovery/matrix.csv), then a test outside the panel*

Suppose we can afford just two methods. On these inputs, **shared reduction and lazy flow together recover 1,171 of the 1,314 known answers found by any of the nine methods**. Keeping the last 143 takes five more methods. Even a method with no unique wins here can still earn its place on another collection of programs.

## What counts as a win?

The frozen reference has 2,094 questions, 1,808 with known answers. We count a program's weak-head and full-normalization questions separately. [The analysis](../discovery_cover.py) reconstructs the matrix from the individual attempts, checks it against the published matrix, and excludes every originally unknown reference. New proposals do not count as wins here. A skip counts as no coverage. Lazy flow skipped 35 questions in the application panel because of the size limit in the executable.

For each method form a bit vector with ones at exactly the recovered reference answers. A portfolio covers the bitwise union. Enumerate subsets by increasing cardinality through the first size attaining the complete union. This finds every optimum at those sizes. A method has an exclusive win if one of its rows is absent from every other column.

| Number of methods | Add to the previous row | Covered | Exclusive wins of added method |
|---:|---|---:|---:|
| 1 | shared | 789 | 27 |
| 2 | lazy | 1,171 | 267 |
| 3 | iter | 1,237 | 66 |
| 4 | probe | 1,273 | 36 |
| 5 | pairs | 1,298 | 25 |
| 6 | index | 1,307 | 9 |
| 7 | direct | 1,314 | 7 |

Each optimum is unique here. Their nesting emerged from enumeration. Nothing in the algorithm assumes that the best pair includes the best single method. The seven exclusive-win counts sum to 437. In particular every one of the 25 successes of [doubling pairs](140-doubling-pairs.md) is exclusive among these nine columns. The benchmark deliberately includes programs discovered with that very rule. This measures complementarity on a curated panel, with no estimate of frequency in the whole census.

## Where the answer changes

| Panel | Reference answers | Covered | Smallest complete portfolio for these wins |
|---|---:|---:|---|
| Earlier proof ledger | 1,111 | 647 | All seven above |
| Neighbourhoods | 637 | 632 | shared, iter, lazy |
| Applications to Church numerals | 60 | 35 | shared, iter |
| Weak head, all panels | 873 | 614 | All seven except direct |
| Full normalization, all panels | 935 | 700 | All seven |

The best single choice switches from lazy on the ledger to shared on the neighbourhoods. Of 494 missed known answers, 464 come from the ledger. Its groups labelled `deep`, `calls` and `gain` contribute 64, 50 and 45 misses. These labels give concrete starting points for additional test columns. They identify earlier proofs, not a diagnosis of why these nine attempts missed.

## An apparent subsumption breaks

The only nonempty individual coverages contained in another column on the pooled reference are flow (146 wins) and ctl (241), both contained in lazy (602). To test whether that observation travels, take the distinct known divergers of the [older weak-head panel](87-reach.md), removing every source in the new benchmark regardless of mode. Among the remaining 31,196 programs, the frozen lazy configuration missed 782. On just those misses, ctl recovered zero and **flow recovered 201**. One shortest counterexample to the empirical inclusion is

    01000101101010000001011010000110110

Ordinary flow at history two and budget 2,000 finds a proof with 125 states. The seven standard lazy policies miss at 13,000 events each. Lazy policy 2 alone succeeds at that same limit with 134 active cells. Neither count measures elapsed time. The stress panel was also used for prior development. Its virtue here is supplying concrete counterexamples to a generalization.

## Try remembering less

[Lazy flow](138-lazy-flow.md) can retain fewer levels of a suspended argument's environment. A coarser abstraction can merge states that would otherwise consume the search budget. It can also introduce spurious returns. The test is to try additional policies on the misses, leaving successful proofs untouched.

Policy 2 alone recovered 248 of the 782 stress misses, including 199 of the 201 flow successes. Trying all eight policies at depths one and two recovered 300 of the 782, including all 201 flow successes. This extends the search budget by adding attempts. It does not show that a coarse policy always beats a fine one.

Back on the frozen benchmark, we tested the extra policies in order `1 2 11 12 21 22 31 32` on every unskipped lazy miss. They recovered **71 previously uncovered known answers**, 29 head and 42 full. One further success duplicated another method. Eight answers to originally open questions, five head and three full, are printed separately with their policies and active-cell counts. One source appears in both modes. Keep these out of the frozen score even after follow-up work. Each successful flow certificate passes the Python constraint checker.

Portfolio size measures the number of methods. The number of winning columns measures dependence on those methods and budgets. Neither is an intrinsic minimum proof length. Reordering the provers for speed requires cost measurements on the intended workload.

    python3 discovery_cover.py
    python3 discovery_cover.py --stress --shallow
    python3 -m unittest test_discovery_cover

The first command needs only the saved reference, attempts and matrix plus repository code. The optional experiments compile the C++17 search. Measurements ran on tiamat.
