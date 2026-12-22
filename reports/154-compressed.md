# Compressing rank inference without sharing the wrong type

*Lambweh note 154 · [Solver](../compressed_rank.py) · [Certificate checker](../compressed_check.py) · [Sweep](../compressed_bench.py) · [Results](../results/compressed/)*

The previous [rank search](151-ranks.md) stopped for resources on 8,447 open programs. One of them now takes 276 distinct calls. We can check the answer without constructing either its normal form or a tree of 1,430,238 inference calls. Another takes 8,058 calls and would have a **119-digit** tree. These are counts of inference work, distinct from β steps or output sizes.

We study closed BLC terms with unrestricted pure β reduction. This note gives a compressed proof of **strong normalization**, using the same top-free strict intersection rules and rank convention as note 151. [Note 155](155-compression.md) gives two mathematical families. [Note 156](156-erasing.md) studies a relaxation that proves existence of a normal form, including programs with infinite reduction paths.

## The essential obstacle

The two occurrences of the operand of $(\lambda x.xx)I$ need different types. Caching one monotype for $I$ turns a success into an occurs-check failure. But permitting two independent types for the same *outer monomorphic variable* can make the opposite mistake, accepting $\lambda x.xx$ at rank zero.

The cache therefore stores a **relation**. For example, an identity under a simple ceiling exports $\alpha\to\alpha$. Each use may replace $\alpha$ independently. A fragment $\lambda x.y$ with an outer simple $y$ exports both its result $\alpha\to\beta$ and the constraint $y:\beta$. Its next use gets fresh $\alpha',\beta'$ and the shared name $y$ forces $\beta'=\beta$. If we share the whole solution we lose polymorphism. If we forget the name we lose the equation.

## The compression theorem

Fix a global rank $k$ and use the suspended-operand traversal of note 151. A state consists of source syntax, its lexical environment restricted to free indices, a result ceiling and a stack of pending closures with their post-application ceilings. Environments distinguish three cases.

* A simple binder has a unique name. Every reference to that name uses one common monotype.
* An independent variable records the maximum rank of a component it can use.
* A suspended binding records the same limit and the closure whose proof must be supplied at each demanded type.

Only the first case creates an equality. Two independent variables with the same ceiling behave identically as far as simple constraints are concerned. We still reconstruct their sets of demands separately in the mathematical argument. No proof object is allowed to equate two monomorphic names just because their syntax agrees.

**Claim.** For a fixed finite rank, in the absence of resource limits, a state can be decided by its principal system of simple equations projected onto the simple names it uses and one output when its completed result must be simple. An acyclic table of such states suffices for a positive certificate. It need not store any of the internal intersections.

**What crosses a boundary.** Positive-rank binders accept the union of the finitely many demands at their occurrences. Each occurrence of a suspended binding obtains a proof of the actual operand at exactly the selected type by following its closure. If the binding is unused we require one independent proof. A neutral head with independent occurrences can choose a singleton domain for each argument and a fresh simple result at the end of its spine. No other occurrence dictates that chain. At a simple binder or a simple intermediate result, all remaining domains are singletons and first-order arrow equations suffice. In particular a positive-rank operator can have a simple suffix. The ceiling recorded on the corresponding stack slot makes that suffix visible. The solver always carries a result field, which may be ignored at a boundary without a simple constraint.

**Projecting one state.** Combine children by taking disjoint copies of their exported simple graphs. Equate their uses of a common outer simple name. Impose the local equations for simple abstraction or application. Solve by merging equal classes, identifying corresponding children of equated arrows. Reject a directed cycle through an arrow, even in a part of the graph that is about to be hidden. For example, the impossible argument of an erasing redex must still disqualify a strong proof.

If the graph is acyclic, give each unforced class a separate type parameter and each arrow class the arrow between its children. The equations now hold identically. Every finite solution factors through this graph by assigning the free parameters their values in that solution. Keep just the portion reachable from the exported types. Every instantiation of that portion extends to the rest by choosing arbitrary finite simple types for private parameters. Conversely every solution of the full system restricts to one of the exported instances. This proves the projection step in both directions. The implementation also interns identical arrows.

**Reusing a state.** The state key contains no accumulated equation solution. A hit imports a fresh instance, then reconnects the named simple variables. By the projection lemma, the possible simultaneous solutions are exactly those obtained by expanding the subproblem again. Fresh names introduced by a cached call are hidden when that call returns. Reuse cannot capture a caller's name. Equivalently, expand the finite graph into a tree, rename all private parameters apart, and identify only the original shared simple names. Induction over the calls then gives the obligations of note 151. One can recover an ordinary intersection proof by gathering demands at each binder, selecting one premise per equal type and using weakening. That tree can be much larger than the certificate.

## Two reductions in the number of states

**Split the stack at a simple type.** As soon as a partial application must have a simple type, separate the rest of the spine. For $P Q_1\ldots Q_j$ with $P$ constrained to be simple, the necessary and sufficient equations have the form

$$
P:A_1\to\cdots\to A_j\to B,\qquad Q_i:A_i .
$$

Type $P$ and each $Q_i$ with an empty remaining stack at ceiling zero, retaining the global budget for internal subterms. Unify the answers. In one direction this is inversion of application at a simple arrow. In the other direction the equations reassemble the applications. The suffix no longer pollutes the key for $P$. The prefix is retained up to and including the first slot that imposes zero. When $P$ itself is at zero, even that prefix is unnecessary.

**Forward an alias.** If the operand saved by a positive-rank binding is a variable, follow its binding directly and take the smaller of the two ceilings. Retain the identity of a shared simple name. This just composes the two constraints that the variable rule would have imposed. Any unused operand is still checked in strong mode.

The cut shortens a nonempty stack or separates proper operand subproblems and alias forwarding removes an indirection. For termination one can use the goodness argument of note 151 with an inner induction on stack length for the cut. In particular at zero visit the operator with the empty stack first. At positive ceiling a prefix ending with a zero slot is strictly shorter when the rule fires. Each remaining operand is admissible at zero. There is no coinductive acceptance of an unfinished call. Only completed states enter the memo table.

## What the checker reads

A proof is a sequence of local simple type graphs in postorder. The [checker](../compressed_check.py) independently walks the syntax, re-creates the closure keys, allocates its own simple binder names and determines when to consume a record. Forwarding steps and memo hits consume no record. Each record contains the following data.

1. A graph of parameters and arrows whose edges go strictly backwards.
2. The length of its exported prefix.
3. The mapping of live simple names to types in that prefix and the result index.
4. For each child occurrence, a map from the child's exported vertices into this local graph.

A child parameter may land anywhere. A child arrow must land on the arrow between the images of its two children. Every shared name has to agree, the local typing rule must hold and the root must have no outstanding names. Thus the maps give actual witnesses to the projection argument. Replay does no unification, no guessing of types and no reduction of the input. The implementation and the mathematical argument remain part of the trust boundary. This is not a formal verification.

A state's unfolded weight is one plus the weights of its children **with multiplicity**. A hit adds the entire saved weight. The checker recomputes both this integer and the count of distinct states. A change of traversal can change the weight. A cache hit count alone says little when a single hit can represent a very large tree.

## Results

The compressed searches settled **167 of the 8,447** interrupted programs from [note 151](151-ranks.md). All 167 now have a proof of full normalization. Of these, 75 have a strong proof and 49 have a separate infinite path. For 43, strong normalization remains open. Seven of the 167 also had an open weak-head question. There are 8,280 unresolved in this cohort.

| Bits | Interrupted | New strong | Additional full | Also settle head | Remaining open in either mode, all cohorts |
|---:|---:|---:|---:|---:|---:|
| 45 | 23 | 0 | 0 | 0 | [36](../results/compressed/remaining45.csv) |
| 46 | 90 | 0 | 0 | 0 | [122](../results/compressed/remaining46.csv) |
| 47 | 495 | 5 | 5 | 2 | [655](../results/compressed/remaining47.csv) |
| 48 | 1,070 | 8 | 13 | 0 | [1,307](../results/compressed/remaining48.csv) |
| 49 | 2,156 | 23 | 23 | 3 | [2,764](../results/compressed/remaining49.csv) |
| 50 | 4,613 | 39 | 51 | 2 | [5,760](../results/compressed/remaining50.csv) |
| Total | **8,447** | **75** | **92** | **7** | **10,644** |

These are the comparable lists, with 9,421 full questions and another 1,223 programs whose full divergence is known but whose weak-head behavior is open. The separate intensive investigations at 45 and 46 bits are unchanged. We also tried the [44-bit mystery](inside-44.md) separately. It fails the top-free rank-six test in 1,003 states. Rank seven hits the state cap with no reuse. Its normalization question remains open.

**How far does compression reach?** Resume at the interrupted rank of each source, stop at success, resource exhaustion or the end of rank 18. We completed the formerly interrupted test on 8,343 sources, obtaining 59,243 new negative rank tests across the ladder. There were 74 strong proofs, 3,522 completed negatives through 18 and 4,851 resource stops. At the successful rank the old 60,000-visit machine still stopped on all 74, even with its recursion limit raised. For 72 the compressed traversal also has unfolded weight above 60,000.

Continue the 3,522 negatives from 19 to 24. This gives one further strong proof, 2,669 completed negatives and 852 resource stops. As a control, the same extension on the 1,141 other programs that had already failed through 18 in note 151 gives 1,114 completed negatives and 27 resource stops. This second cohort contributes no wins. A failed top-free test rules out only a typing at the tested rank or lower. It gives **no divergence verdict**.

The [erasing search](156-erasing.md) went back to rank two for the 6,303 remaining candidates with erasing syntax after the first strong pass. It gave 90 additional full proofs through 18 and two more through 24. The passes are disjoint in their wins. We did not search the separate 1,141 with this relaxation.

**Resources per rank.** The strong search allowed 18,000 distinct calls and 600,000 units of local type graph work, counting each imported vertex and each solved vertex before projection. The erasing search allowed 10,000 calls and 300,000 units. The sum of pending stack lengths at cache misses was bounded by 150 times the call allowance. Python recursion limit 50,000. A limit gives `unknown`. Distinct states alone can understate cost when a single exported type graph is large.

## What does rank measure?

| Minimum rank | 4 | 5 | 6 | 7 | 8 | 9 | 16 | 18 | 23 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| New strong proofs | 23 | 22 | 10 | 7 | 8 | 1 | 1 | 2 | 1 |

The largest minimum rank among the new proofs belongs to this 49-bit term.

    0100010110011010000101101101100000011001100111010
    W = λx y.y (y (x y))
    P = (λx.x (x x) (λy.y x x)) W

It takes 12,244 states with zero hits at rank 23. Rank 22 fails after 12,500 states. In fact two of the highest-rank discoveries are close relatives. Write $W_a=\lambda x y.y^a(x y)$ and vary the number $j$ of copies of $x$ supplied to $y$ in the final argument. For $(a,j)=(1,1),(2,1),(3,1)$ the minimum ranks are 10, 14 and 18. Keeping $a=2$ and increasing $j$ from one to two raises the minimum from 14 to 23. These four comparisons are reproducible in `test_high_rank`. We have no general rank formula for the family.

At the other extreme the following 47-bit source first succeeds at five.

    01000101101001101000000111001110000111100111010
    (λx.(x x)(x x)) (λx y.x (x (λz.x (y z))))

It has 8,058 distinct calls and 1,206 hits. Expanding those hits recursively gives approximately $8.216\times 10^{118}$ visits. This is a practical reason to record minimum rank, distinct calls, graph volume and unfolded weight separately. The [full matrix](../results/compressed/matrix.csv) also contains a 49-bit example with slightly larger unfolded weight.

## Controls and reproduction

On the [464 earlier minimum ranks](../results/ranks/types.csv) the compressed solver accepted all 464 at the recorded rank and rejected the preceding bound in all 463 nonzero cases. On all 1,972 closed sources through 20 bits we compared the original solver, memoization alone and the optimized version at ranks 0, 2, 3 and 4. All answers agreed. Without the stack and alias optimizations the unfolded visit counts also matched on successes.

For the first 47-bit example in note 155, memoization alone gives 2,662 states for 1,972,769 visits. The two additional reductions bring this to 276 states for 1,430,238 visits. On the other hand both new rank-18 examples had **zero** cache hits. Their smaller traversal and the stack limit matter. Attribution to memoization alone would be misleading.

    python3 compressed_rank.py 01000101101000000011000010110000001110011101010 8
    python3 -m unittest test_compressed_rank
    python3 compressed_replay.py --controls
    python3 compressed_bench.py -j 5 --out /tmp/compact
    python3 compressed_bench.py -j 5 --out /tmp/compact --weak
    python3 compressed_bench.py -j 5 --out /tmp/compact --extend
    python3 compressed_bench.py -j 4 --out /tmp/compact --weak --extend
    python3 compressed_replay.py --out /tmp/compact --write
    python3 audit_lookup50.py --compressed

The first command starts at the given rank. Replay checks every positive certificate and reruns the smaller rank tests for strong winners. To reproduce all negative and incomplete attempts use the four benchmark runs. The [matrix](../results/compressed/matrix.csv) lists the first and last rank tried, final attempt statistics and the state counts of successive attempts. The [extension](../results/compressed/extra-matrix.csv) uses the same columns. The [compressed proof file](../results/compressed/proofs.json.gz) is indexed by the original BLC strings. The [lookup](142-lookup50.md) now reports minimum intersection ranks for the new strong winners.
