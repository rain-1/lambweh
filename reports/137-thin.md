# Reducing the 45–50 bit holdouts

*Lambweh note 137 · Follow-up to the [first four sizes](130-sweep.md), [graph proofs](133-graph-sweep.md) and [49–50 bit sweep](135-through50.md)*

**92,774 of 107,080 open programs now have both answers** in this experiment. That is an 86.6% reduction. The search starts from the saved inputs after the closure-family pass. An input leaves the list only when we know both whether call-by-name evaluation ever returns a lambda and whether a full β-normal form exists. A timeout gives neither verdict. No score calculation is required.

## The small lists to study by hand

The older intensive studies used a different selection of provers. The six [45-bit full questions](../results/composition/remaining45.csv) survive. Of the [38 full questions at 46 bits](../results/optional/remaining46.csv), **row 14** is now proved divergent under full normalization by [removing a wrapper](139-eta.md). That leaves **[37 full questions](../results/thin/specialist46.csv)**. All [13 archived weak-head questions](../results/optional/head46.csv) survive. Twelve of those overlap the 37. The two counts should not be added.

These lists and the bounded comparison below have different histories. We take no verdict from a program's absence from an earlier file. Some additional misses of this experiment may already be decidable by more expensive searches.

## The systematic comparison

| Bits and updated inputs | Before | Head open | Full open | Both open | Either open |
|---|---:|---:|---:|---:|---:|
| [45](../results/thin/remaining45.csv) | 886 | 21 | 28 | 8 | 41 |
| [46](../results/thin/remaining46.csv) | 2,158 | 98 | 115 | 72 | 141 |
| [47](../results/thin/remaining47.csv) | 6,269 | 500 | 818 | 397 | 921 |
| [48](../results/thin/remaining48.csv) | 12,596 | 809 | 1,575 | 650 | 1,734 |
| [49](../results/thin/remaining49.csv) | 27,085 | 1,533 | 3,335 | 1,073 | 3,795 |
| [50](../results/thin/remaining50.csv) | 58,086 | 3,275 | 6,905 | 2,506 | 7,674 |
| Total | 107,080 | 6,236 | 12,776 | 4,706 | 14,306 |

The 111,694 added answers break down into 1,330 weak-head successes, 20,531 weak-head divergences, 29,505 full successes and 60,328 full divergences. A full success implies weak-head success. Weak-head divergence implies full divergence. The opposite implications would both be unsafe.

**How many different problems are left?** Across sizes, exact equality of the reduced goal leaves 6,116 head goals and 9,875 full goals. Different strings can still express the same mathematical problem. The [44-bit term](inside-44.md) alone accounts for [30 unresolved full questions](../results/thin/tied44.txt). The next two most repeated full goals, nine sources each before the last pass, turned out to be the two orders of the same pair. [Their indices add, then double](140-doubling-pairs.md).

## Which algorithms helped?

| Last pass included | Programs still missing a verdict | Newly settled programs |
|---|---:|---:|
| Previous graph results | 107,080 | — |
| Short proof searches | 54,803 | 52,277 |
| Shared β reduction and deeper return analysis | 26,367 | 28,436 |
| [Lazy flow](138-lazy-flow.md) | 18,280 | 8,087 |
| Heavier portfolio on 45 and 46 only | 18,044 | 236 |
| More lazy flow policies | 16,610 | 1,434 |
| Reuse all successful goals across sizes | 16,070 | 540 |
| [η transfer and shorter β reducts](139-eta.md) | 14,360 | 1,710 |
| [Doubling pairs](140-doubling-pairs.md) | 14,306 | 54 |

[The short portfolio](../thin.py) checks that each missing question has one demanded reduced goal using [the original reduction](../nf_reduce.py). It shares work by mode and exact goal, preserving leading zeros. Of 44,175 successful recipes, depth-four [bounded environment analysis](../ctl.py) supplied 26,697, optional returns with two compilers supplied 7,560, and [positive iteration](iterate-classes.md) supplied 5,872. This last group includes the [five-copy example](136-five-copies.md).

The second pass tries [shared evaluation](provers/03-shared.md) with policies 208 and 105 at 1,100 and 850 interned nodes, then optional returns at depth three. Policy 208 alone supplied 19,903 of 22,457 successful recipes. It contracts internal redexes after substitution when the size estimate does not grow. This pass was particularly useful for proving normalization.

[Lazy flow](138-lazy-flow.md) supplied 8,055 successful recipes over two passes. Between them [the heavier search](../intensive.py) tried 45 and 46 bits with a wider range of provers including finite models, induction, powers and return bounds. The counts measure first successes in this order. A proof may settle several sources or only one side of a source. Independent coverage and subsumption cannot be read from this table.

## Reproduction

The runs used tiamat via `riverdragon@kbld.uk` when goblin was unreachable. The [saved evidence](../results/thin/) includes recipe files and the remaining inputs. One command rechecks the graph and subsequent successful searches, rebuilds the lists in a temporary directory, and compares all outputs. It requires Python and a C++17 compiler.

    JOBS=6 ./replay_thin.sh
    python3 -m unittest test_thin test_sweep test_sweep_graph

The replay takes the archived `openNN.csv` files as its starting evidence. It does not enumerate the original 142 billion inputs again. The earlier notes document that enumeration. Most proofs replay by rerunning the successful algorithm and checking the verdict. The flow checker separately verifies finite obligations. The inductions are mathematical proofs with executable hypotheses, without a Lean formalization.

To repeat discovery use the stages in [the replay script](../replay_thin.sh) with a fresh recipe directory and add `--search` to both `thin.py` stages, both `lazy_flow.py` runs and `intensive.py`. The shorter and heavier Python attempts have 0.12 and 0.16 second limits per tactic. Discovery counts can vary with machine load. Replay omits those timers.
