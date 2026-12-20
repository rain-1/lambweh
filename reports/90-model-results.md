# Nine open programs fall to flow with model labels

The [new calculus](89-model-flow.md) proves that nine previously unresolved programs lack full β-normal forms, three at 45 bits and six at 46. One of the nine also diverges at weak head. The other eight reach lambdas. The old 44-bit full-normalization problem remains open.

The [source proofs](../results/model_flow/proofs.json) refer to the unchanged archives. [Exact lookup](../lookup.py) now incorporates them. There are **[47 remaining full questions at 45 bits](../results/model_flow/remaining45.csv)** and **[114 at 46 bits](../results/model_flow/remaining46.csv)** on these frontiers.

## A 46-bit example where two coordinates matter

Take `0100010110101000000111001011010000101100010110`. It returns a lambda after four call-by-name head contractions. We want to exclude a full β-normal form, so we must follow demands under binders. We fix call-history depth zero and variable forwarding. There are seven available model coordinates, numbered 0–5 for the [older tables](../probe_order.py) and 6 for the new four-label successor table.

**The complete criterion for this program at these settings** is to include 6 and at least one of 0, 1, 2, 4 or 5. All 128 subsets were tested. Each of the 62 successes passed replay. The remaining 66 admitted an abstract normal result. No time or work limit is involved in the distinction. The counts also follow from the criterion, since coordinate 3 can be chosen freely and there are 31 nonempty choices of the other five.

Thus no one of the seven by itself can establish this result at the stated settings. Coordinate 6, which contributes no divergence proofs in isolation, is essential in **every** successful combination. This lower bound does not quantify over untested models, alternative allocations or other histories.

## How large is a proof?

We tried every subset at the depth and forwarding setting of each archived proof. Nine distinct pairs of goal and evaluation convention gave 1,152 searches. No subset exhausted its budget. The [complete matrix](../results/model_flow/subsets.csv) records the number of active expression sites. The [minimal proofs](../results/model_flow/minimal.json) list every inclusion-minimal winning set. Juxtaposed digits denote a set of coordinates. The site counts below refer to the original search certificates, before minimization.

| Goal in BLC | Question | Depth | Forward | Sites | Minimal winning sets |
|---|---|---:|:---:|---:|---|
| `010001100110011010000110000001100111100111010` | Full | 1 | yes | 698 | 3 |
| `010001100110100001100000011001100101111010110` | Full | 0 | yes | 1,162 | 3 |
| `010001101000010001101000000101111010011110110` | Full | 1 | yes | 376 | 3 |
| `0100010110011010100000010110110000101100010110` | Head | 0 | no | 100 | 6, 12, 24, 25 |
| Same | Full | 0 | no | 101 | 6, 12, 24, 25 |
| `0100010110101000000110010111000011110011101010` | Full | 1 | yes | 1,139 | 2, 3 |
| `0100010110101000000111001011010000101100010110` | Full | 0 | yes | 343 | 06, 16, 26, 46, 56 |
| `0100010110101000011000000110011110011100111010` | Full | 1 | yes | 3,822 | 3 |
| `0100011010000110000001011110000110110011110110` | Full | 1 | yes | 431 | 3 |

The third full goal serves two different source programs, one of each bit size. The head and full rows for the fourth goal describe a single program. For its head proof, model 6 needed 100 sites and 966 worklist steps. Ordinary flow with forwarding at depth two also succeeded with 976 sites and 21,188 steps. Comparing sites, work and number of model coordinates gives three distinct measures of proof difficulty. Worklist steps exclude the separate model evaluator's cache misses.

## Comparing like with like

The [first pass](../results/model_flow/frontier.jsonl) used the quick policy on archived open questions and a separate specialist control sample. It recovered a weak-head proof and four full source verdicts. For the [controlled rerun](../results/model_flow/extended.jsonl) we included all distinct open goals from the 44-bit holdout and the two post-iteration frontiers, even those just proved. At each depth 0 through 3, try forwarding and ordinary calls. For refined flow try both the seven-coordinate product and successor alone. A first success stops that variant on that goal. The budget is per attempt, giving refined flow more configurations. The table counts cumulative successes by goal and convention.

| Work units | Plain head | Refined head | Plain full | Refined full |
|---:|---:|---:|---:|---:|
| 16,000 | 0 | 1 | 0 | 7 |
| 60,000 | 1 | 1 | 3 | 8 |

The five full goals won only by refined flow account for six source programs. The other three sources also fall to a more expensive plain run. The two full frontiers contain 170 source rows, including 52 marked unknown at weak head. This experiment does not cover every head-only residual from earlier censuses. All new full proofs are negative. Head failure implies full failure by standardization. The converse fails for eight new sources.

## Retesting the independent matrix

The [original experiment](87-reach.md) had 31,200 distinct known divergers and 2,215 halting controls. We kept each first occurrence and ran the new methods independently at 2,000 flow work units and up to 2,000 uncached evaluations per model. The six old tables were also rerun separately and checked against the archive. No new method fired on a halting control.

| Address refinement | Wins | Beyond matching flow and tables | Parent wins lost at cap | Beyond all 25 old columns |
|---|---:|---:|---:|---:|
| Depth zero, plain | 16,054 | 0 | 0 | 0 |
| Successor alone at depth zero | 18,700 | 2,646 | 0 | 63 |
| Old table 2 at depth zero | 18,762 | 1,333 | 3 | 40 |
| Six old tables at depth zero | 20,905 | 3,227 | 250 | 79 |
| All seven at depth zero | 21,331 | 3,678 | 275 | 106 |
| Successor with forwarding at depth one | 27,424 | 566 | 48 | 78 |
| All seven with forwarding at depth one | 27,541 | 402 | 319 | 97 |

The last column overlaps. The union adds **179 distinct terms** to 29,536 old wins, reaching 29,715 of 31,200 known divergers. These are new routes to known verdicts. On the ledger, 1,472 terms were previously excluded from every finite monotone chain and admitted a spurious return at depth zero. Of those, successor at depth zero catches 441 and all seven catch 965.

The distinction between extra precision and extra work is visible even between the last two depth-zero products. Adding successor to six tables gained 509 wins and lost 83 under the cap. A lookup or a cheap preliminary test is still useful. [Raw matrix](../results/model_flow/matrix.csv) · [CPU nanoseconds](../results/model_flow/cpu.csv). A 1 is a proof, 0 an unsuccessful standalone model, R an abstract possible result, ? a flow limit and ! a model limit.

### Could more work have done the same?

For the [179 extra wins](../results/model_flow/audit.csv), we replayed a winning combined policy and reran ordinary flow at depths 0, 1, 2 and depth 1 with forwarding at 60,000 work units. Of these, 65 now fell to an old flow method, 23 had no proof and at least one exhausted search, and **91 had an abstract return in every one of the four runs**. The unrestricted [chain exclusion tests](82-chain-barrier.md) refuted a root zero on 18 of the 179. Seven of the 18 also had four abstract returns. The shortest such witness is `0100011000000111100111010000101100010011010` at 43 bits.

An open chain test supplies no conclusion. The seven computational separations use the earlier Z3-backed necessary conditions and the stated flow configurations. For a proof independent of the solver and valid at arbitrary fixed call depth, see [note 89](89-model-flow.md).

## Reproduce

Search an individual term, validate the published records, or repeat the experiments. Use Python with z3-solver for the chain exclusion audit. The prover and certificate replay use only the standard library.

```sh
python3 model_flow.py 0100010110011010100000010110110000101100010110
python3 model_flow.py --full --deep 0100010110101000000111001011010000101100010110
python3 model_frontier.py
python3 model_minimize.py --check
python3 -m unittest test_model_flow
```

To regenerate the research ledgers in order, use

```sh
python3 model_bench.py -j 3
python3 model_audit.py -j 3
python3 model_frontier.py --run --write -j 3
python3 model_minimize.py -j 3
```

The benchmark uses the historical [head matrix](../results/reach/head.csv). The [frontier replay](../model_frontier.py) checks that the original input reduces to precisely the stated goal and validates the proof with [the survey checker](../survey.py). Certificates describe deterministic reconstruction of the flow sets. Closure obligations are checked on those sets. This is executable mathematical evidence in Python, without machine formalization. Search failure remains inconclusive.
