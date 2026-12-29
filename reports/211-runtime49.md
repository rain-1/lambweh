# Can a 49-bit program manufacture its missing numeral?

*Lambweh note 211 · [All 2,011 verdicts](../results/runtime49/ledger.csv) · [688 open sources](../results/runtime49/remaining.csv) · [Replay](#replay) · [Size bound](211b-budget.md)*

**Yes.** Seven of these programs build a Church numeral of index at least two during the bounded probe. Two normalize and five diverge. One builds both two and four, then generates a tree whose base-two logarithm has a **155-digit integer part**. The biggest surprise came from a different source. It builds a hierarchy of iterators that bypasses the need to exhibit a Church numeral at all.

**We found no improvement on Gustavo Melo's program.** Of the 2,011 full holdouts in [note 207](207-archive.md), this pass settles **1,323**. All **76** additional normalizers fall below Melo. **1,247** have no full normal form. **688** remain open. On the same archive assumptions as note 207 this raises the classified 49-bit positive count to **35,980,634,765**. Melo remains the unique largest in that set. An open source could still beat it.

Use full β-normalization without η and count bits of the unshared BLC encoding. The benchmark from [note 206](206-benchmark49.md) is

~~~text
0100011010000110011000000101101100000011100111010
~~~

Take the full-unknown [49-bit rankings rows](../results/rankings/remaining49.csv) and remove the [67 literal cases](../results/archive47/literal49.csv) of note 207. That gives the 2,011 inputs. Index **row** from one after filtering, **original_row** from one before filtering. The exact BLC is the join key throughout.

### What the probe found

[Note 208](208-runtime49.md) inspects active closures and suspended operands, including ones an erasing function could throw away. Neither a hit nor a miss settles the source. Here are all seven ordinary numeral hits with their independent full outcomes.

| Row | Full outcome | Evidence |
|---:|---|---|
| 179 | Normal | [Exact arithmetic circuit](210b-readback.md), [closed formula](208-runtime49.md), demand proof |
| 366 | Diverges | Limb BW and a strict model |
| 956 | Diverges | Church Growth relay proof |
| 1306 | Diverges | Limb B and a prior runtime proof |
| 1402 | Diverges | Limb BIx and a prior runtime proof |
| 1726 | Diverges | Limb BPT and a strict model |
| 1965 | Normal | [150,994,954 bits](209-transfer49.md) |

A broader probe allowing powers of variables in scope and different binder positions finds 53 sources, including these seven. Five normalize, 40 diverge and **eight** remain open. They are rows **251, 347, 387, 1021, 1235, 1401, 1833, 1871**. Of these, 1401 exposes a reversed two at the active lambda. The other seven were flagged in operands. A deep search of the ten open power hits before the final passes confirmed row 1326 independently of the search schedule. [The proof for row 1297](208b-doubling.md) tracks the position of one surviving operand while an unbounded composition doubles.

### The six-bit jump

Row **749** is the most striking exact answer from the new iteration theorem.

~~~text
0100010101101010100001100001100000011001100111010
(λu.u u u u) (λx.x (λy.y (λa b.b (b (a b)))))
~~~

Let $D=\lambda a b.b(b(a b))$, $A_0=D$, $A_{i+1}=\lambda x.x A_i$ and $T_j=D^{[j]}D$. The superscript counts iterations. By [note 210](210-iterate49.md),

$$
 T_j A_i =_\beta T_{g_i(j)},\qquad
 g_0(j)=2j+1,\qquad
 g_{i+1}(j)=g_i^{[2j]}(1).
$$

Each six-bit wrapper turns the whole previous function into the step of a new iterator. Row 749 takes $A_2$ four times in a left-associated spine. Write $q(x)=2^{2x+1}-1$. The first two copies give $T_1$, the third gives $T_{32767}$ and the last gives an output of exactly

$$
 \boxed{19+8q^{[65534]}(1)\text{ bits}.}
$$

This exceeds a tower of 65,534 twos. It still falls below the 46-bit nested square. By contrast rows 681 and 1975 consume the same intermediate index 32,767 and return only twelve bits. Spotting a very large intermediate integer is an unreliable way of predicting the score.

### Which methods actually helped?

| Method | Normal | Full divergence | Unique to this method |
|---|---:|---:|---:|
| [Limb on original BLC](#search-schedule) | 48 | 987 | 709 |
| [Church Growth transfer, new searches and common reducts](209-transfer49.md) | 20 | 491 | 225 |
| [Necessary subgoals](#necessary-subgoals) | 0 | 45 | 25 |
| [Index theorem](210-iterate49.md) | 20 | 0 | 14 |
| [Recursive stacks, words and runtime hits](208-runtime49.md) | 4 | 144 | 0 |
| [Surviving powers](208b-doubling.md) | 0 | 1 | 1 |

The columns overlap except for the last. Unique means that exactly one of these six passes supplied a full verdict on the source. This depends on the schedule. For instance the last two large direct searches were restricted to outstanding cases. Zero unique verdicts for the probe pass still leaves it valuable. It led to the formulas for row 179 and the family theorem for 1297.

**Weak head.** Initially 1,287 had already exposed a lambda. Eight more now do and 65 have weak-head divergence proofs. This leaves 651 unknown at weak head, including some with proven full divergence. Among the 688 full holdouts, 427 have reached weak head and 261 have yet to be settled either way. No full negative was promoted automatically to a weak-head negative.

**Scope of the comparison.** Every positive is covered by the [48 direct bounds](211b-budget.md), [20 transfer bounds](209-transfer49.md), or [20 iteration scores](210-iterate49.md). The four positives of note 208 are also in the transfer set. Counting a source once gives 76. The [weighted readback](210b-readback.md) additionally gives exact results for 21 of the 39 distinct demand normalizers. Native Lean verification applies to the direct certificates and to the negative subgoals below. The reductions from sources to subgoals, the mathematical rules, the size bounds and the census join are separate computer-assisted arguments.

## Necessary subgoals

Consider row 72 and the longer term on the second line.

~~~text
0001000001110110000110000101011100011001110101110
0001000110000101011100011001110101110000110000101011100011001110101110
~~~

After two compulsory moves and simplification the second program becomes a necessary normalization goal. The sixth line of [the core batch](../results/runtime49/core.certs.gz) proves its divergence. Expanding the program made the looping pattern explicit. The original source already had a weak-head answer.

**Rule.** If the source has a full normal form, then every goal emitted by [this procedure](../shadow49.py) has a full normal form.

Start with a closed source. Take a head β-step when possible. Otherwise open an exposed lambda on a rigid variable, or at a rigid application head choose a longest operand by encoded size. The latter is necessary because all operands must normalize. Head steps preserve the full question by confluence. Opening a lambda reduces the question to its body. Merging external variable names preserves every redex position in both directions, using fresh local binders throughout. So it suffices to keep one external name.

At selected stopping points apply only non-growing β contractions, [finite η contraction](139-eta.md), and opening of leading binders, then reclose any external name with one lambda. There is also an experimental variant which first deletes arguments on spines headed by an external rigid variable. To see the one-way guarantee for this variant, mark the deleted applications in the initial open term. Carry the marks along copies during β-substitution. A marked spine remains headed by its free variable. Steps in discarded arguments disappear under projection, and other contractions commute with projection because marked heads never bind and cannot become lambdas. The projection of a β-normal endpoint is β-normal. This proves the rule. In the converse direction $\lambda x.x\,\Omega$ with $\Omega=(\lambda z.zz)(\lambda z.zz)$ already gives a counterexample after opening the binder and pruning. Never lift a positive result from this procedure.

The stops are 0, 1, 2, 3, 5, 8, 12, 16 and 23 moves. Keep at most two distinct goals of 25–135 bits per source, preferring short codes and then discounting two bits per move up to ten moves for the second choice. We generated 1,618 distinct goals from 1,062 sources. The verifier accepted 59 full negatives. They give [61 source-to-goal links](../results/runtime49/cores.csv) for 45 sources. All successful links used the plain variant. Deleting rigid arguments added **no wins** here. Twenty-five sources depend exclusively on the necessary-goal search in this run.

## Replay

Use Python 3.11 or later and a C++17 compiler. Place [Church Growth at 71aad07](https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1) beside Lambweh. Use [David Beteta's Limb at 153361e](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd) with its unmodified Lean 4.37.0 verifier as in [note 196](196-frontier46.md). The verifier used here has SHA-256 digest `644bc378e96f406c54bea2bf5b2930089ac5086e8aa6567176c8bd34b0937d7e`.

~~~sh
set -e
python3 -BO -m unittest test_runtime49
python3 -BO runtime_iter49.py --check
python3 -BO runtime_readback49.py --check
work=$(mktemp -d)
python3 -BO runtime_probe49.py > "$work/probe.csv"
cmp "$work/probe.csv" results/runtime49/probe.csv
python3 -BO runtime_transfer49.py ../church-growth --compare > "$work/transfer.csv"
cmp "$work/transfer.csv" results/runtime49/transfer.csv
python3 -BO runtime49.py /path/to/limb_verify
~~~

The last command checks the nine stored batches with native Lean, regenerates the source-to-goal links and the survival proof, and checks the ledger and holdouts byte for byte. It imports the other three verdict tables. Run the preceding commands too to recompute them. The joins reject foreign sources, within-pass duplicates and contradictions. Direct references in the ledger give batch, one-based physical line (including table definitions) and tag. The `shadow` column gives core batch line, tag, step count and policy. See [note 209](209-transfer49.md) for rediscovery without the transfer hints.

## Search schedule

Proof discovery is optional for replay. To repeat the staged searches, apply [the scheduling patch](../results/runtime49/tiers.patch) to a fresh copy of the pinned Limb search sources with `git apply --unidiff-zero /path/to/tiers.patch`, then `cargo build --profile fast-test -p limb-cli`. The patch also treats a missing PDS state as a failed search instead of panicking. It changes no verification code. The pilots used the earlier search executable of note 196 with its local CTL extension. The searches may differ in other builds.

Use `limb prove --blc-file INPUT --certs NAME.certs --open-out NAME.open --normal-out NAME.normal --json` with the environment variable `TIERS` set as below. Start with `tail -n +2 results/runtime49/ledger.csv | cut -d, -f1`. Search only the indicated subset. The order of tier numbers determines priority.

| Batch | Input | TIERS | Normal | Divergent |
|---|---|---|---:|---:|
| fast | All 2,011 | unset on patched build | 0 | 708 |
| readback | fast.open | 8,15,14,12 | 33 | 7 |
| mix | readback.open | 17,4,20,2,0,6,16,19,1 | 7 | 194 |
| patterns | mix.open | 13,21 | 0 | 26 |
| part00 | First 50 sources | earlier build, `--deep` | 1 | 39 |
| trial | Rows 100, 200, …, 2000 | earlier build, `--work 0 --steps 256 --nodes 2048` | 1 | 8 |
| pds | 762 open after the six batches, transfer, iteration and probe | 3,26,25 | 8 | 0 |
| marks | pds.open | 5 | 0 | 40 |
| core | `python3 -BO shadow49.py < mix.open` | 4,20,2,0,6,24,1 | 0 | 59 |

The two pilots overlap the main search. The core row counts subgoals only. To reconstruct the 762-source input directly from the ledger, exclude any source with a transfer, iteration or probe verdict, or with a direct proof outside pds and marks. Before verification, two nested BRy paths in the fast batch needed the serializer correction `sed -E '/BRy /s/ r,0 / r,r0 /g'`. Both repaired certificates passed the unmodified verifier. We retained only completed batches and counted each exact source once. The additional deep run on ten power hits found the same source as marks, so the ledger uses the marks certificate alone.
