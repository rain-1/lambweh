# What can we reuse when a term appears twice?

*Lambweh note 99 · Shared evaluation and a persistent proof bank*

Use leftmost outermost β reduction, continuing under lambdas for full normalization. Count one constructor per variable, application and lambda. Depth counts the vertices on a longest path. A weak query stops at an unapplied lambda or a variable with arguments. No η steps.

## What the graph remembers

[The evaluator](../growth_graph.py) uses one immutable node per distinct key.

* A rigid variable has ID zero.
* An application has two child IDs.
* A lambda has de Bruijn code and the IDs of exactly the external variables used by that code, in increasing index order.

An argument supplied to seven occurrences is represented by seven references to one node. Unused environment entries do not distinguish closures. A hash finds candidates and structural equality checks the key. IDs are local to a graph. Two different closures denoting the same term can still have different IDs.

When descending under an unapplied lambda, we may give its variable the same rigid ID as every previous one. To see why, track all opened variables as free constants in the current subproblem. Identifying those constants preserves the constructor tree and every redex position. It commutes with capture-avoiding substitution for a still-bound variable. Induction on the length of any reduction preserves positions in both directions. Thus the quotient preserves normalization, normal-order cost and the shape of the result. It loses binder identity. It cannot give exact BLC bit length or reconstruct a normal form for later substitution. Entering a lambda with an actual operand uses the original code and that operand, never the summary obtained under a rigid variable.

## Evaluation as a proof table

Let W(t) give a weak result and cost. For f a first compute W(f). If neutral, rebuild with a suspended. If a lambda, enter on a, charge one contraction and continue. Let F(t) give the full size, depth and cost. Start with W(t), then handle a variable as a leaf, descend into a lambda with a rigid variable, or visit both children of a neutral application. The operator is already head-stable. Sum sizes plus the root vertex, take maximum depth plus one, and add all costs. Charge a cached result in full **on every occurrence**. This follows the tree's normal order even when the evaluator executes a judgment just once.

Only finished judgments enter the table. Encountering a pending identical judgment on its own dependency path precludes a finite derivation. Indeed, if the input normalized, standardization gives a finite normal-order evaluation. The deterministic subderivation would have to contain itself strictly. Sharing rigid names preserves this argument. Exhausting a resource limit gives no verdict.

[The proof bank](../graph_library.py) saves the ordered graph, inferences and [negative certificates](100-graph-induction.md). On load it checks links and closures, reconstructs each inference using earlier rows, and replays the negative certificates from the original bits. It distinguishes failure of full normalization from failure to reach weak head. Only a proof valid with an arbitrary argument suffix is installed as a weak refutation at the relevant head prefix. Negative evidence is consulted only on demanded calls. A divergent operand of a constant function need never be visited.

This is a local, single-writer prototype. Startup rechecks the table. The bank retains successful subproofs, including those from an unfinished query, and certified families. It does not persist bare cycle exceptions. The node and judgment caps are global to a bank, and large counters have a bit limit. There is no eviction policy.

## A paired experiment

[Measurements](../results/graph-bench.json) on the 113 goals of [the 42-bit pilot](../results/bb42_complete.csv) and 291 resolved full goals from [the historical 44-bit snapshot](../results/late44.csv). These are selected difficult cases. The latter are reduced goals of varying lengths. Ten open goals were closed with one outer lambda, preserving full normalization. Unknown historical labels were excluded. The algorithms receive only the input. Labels and available costs are checked afterward.

| Corpus | Tree | Explicit stack | Union of both | New graph | New induction |
|---|---:|---:|---:|---:|---:|
| 42 pilot | 18 | 18 | 19 | 33 | 2 |
| 44 reduced goals | 0 | 0 | 0 | 1 | 0 |

All 19 successes of either [older evaluator](../normal_size.py) were included in the 34 graph successes. All overlapping costs agreed. Another 368 goals eluded this small combination. There are **no new census verdicts** here. Each evaluator had a nominal cap of 15,000 nodes, with a separate cap of 15,000 pending plus completed judgments for the new graph. The older calculations additionally recover exact BLC sizes, with different node representations and recursion limits. This experiment measures coverage at those settings. It supplies neither an equal-memory comparison nor a speed ranking. The induction search used 512 path transitions and up to 400 candidate settings per side.

| Goal | Unshared normal-order β steps | Graph contractions | Allocated records | Normal syntax vertices |
|---|---:|---:|---:|---:|
| #123 | 23,002,960 | 80 | 214 | 50,620,581 |
| #131 | 24,888,722,867 | 399 | 650 | 158 |
| #239 | 25,706,927 | 37 | 213 | 123,407,994 |

As a sensitivity check, rerunning just the 15 extra normalizations with `normal_size.stack` at 65,000 nodes recovers #235, #238, #353 and #433 with matching costs. The other eleven still exhaust that budget.

The lone success from the 44-bit file is `010001101000011001100000000111110011110110`. Its 2,747 graph contractions account for **22,108,127,752,420,433,275,567,166,731,956,715,503,799,299** ordinary contractions. This goal was already classified by sharing.

## Reproduction

From the repository root, using a fresh path for the bank,

    python3 -m unittest test_growth_graph
    python3 graph_bench.py > /tmp/graph-bench.json
    cmp /tmp/graph-bench.json results/graph-bench.json
    t=010001011010100000010110010110001110110110
    python3 graph_library.py /tmp/local-bank.json "$t"
    python3 graph_library.py /tmp/local-bank.json "$t" "010010$t"

The second invocation performs zero new contractions for #131 and one for the identity applied to it. These counts exclude loading and proof replay. The test suite also changes a stored cost and requires rejection, checks a seven-use substitution and compares small inputs through 20 bits wherever the bounded tree reference completes.
