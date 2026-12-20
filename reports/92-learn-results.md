# Fourteen more programs and fifteen exact colour minima

[Learning tables](91-learn-flow.md) resolved five of the 47 open full-normalization questions at 45 bits and nine of the 114 at 46 bits. Thirteen of these programs return a lambda but have no full β-normal form. The other one diverges at weak head. Its two proofs lead to [an exact two-parameter classification](93-power-flow.md).

The new frontiers have **[42 full questions at 45 bits](../results/learn_flow/remaining45.csv)** and **[105 at 46 bits](../results/learn_flow/remaining46.csv)**. Among these rows 16 and 34 respectively have an open head question. The 44-bit holdout remains open. These are extensions of [the previous frontiers](90-model-results.md), without any claim about separately archived head-only residuals.

## How small could the table have been?

Fix the reduced goal, its evaluation convention, the syntax colouring of note 91, histories of length zero or one and forwarding either off or on. The question is whether *any* table of a given cardinality can exclude a root return. The answer has an exact minimum for every new certificate.

Six full proofs need two colours. Eight full proofs and one head proof need three. Every smaller table at every allowed setting gave a possible result. The audit ran all those smaller tables individually, without collision pruning. **No work exhaustion enters these lower bounds.** A constant renaming can always make the distinguished marker 0, so there are exactly 64 binary tables, four application cells and two lambda cells. There is one singleton table.

[The proof ledger](../results/learn_flow/proofs.json) lists the original inputs, reduced goals, tables and replay data. The table below uses source bits. A full query closes the reduced goal under one lambda, including when the goal was already closed. Sites count active evaluation sites. They are not minimized. Forwarding 1 means a variable operand reuses its address.

| Source | Question | Minimum colours | History | Forwarding | Sites |
|---|---|---:|---:|---:|---:|
| `000100011010000110000111000010110111100111010` | full | 3 | 0 | 0 | 102 |
| `000100011010000110000111001011000111100111010` | full | 2 | 0 | 0 | 44 |
| `010001011010100000011001011011000011100111010` | full | 3 | 0 | 0 | 62 |
| `010001011010100000011001011101000011100111010` | full | 3 | 0 | 1 | 272 |
| `010001101000010110000000010111110110111000110` | full | 2 | 1 | 1 | 148 |
| `0001000110100001100001011100011110011100111010` | full | 2 | 0 | 0 | 45 |
| `0001000110100001100001110010111000111100111010` | full | 2 | 0 | 0 | 45 |
| `0100010110101000000110010110110000111001100010` | full | 3 | 1 | 0 | 178 |
| `0100011001100110100001100000011110011100111010` | head | 3 | 1 | 1 | 1,543 |
| `0100011001100110100001100000011110011100111010` | full | 3 | 1 | 1 | 1,544 |
| `0100011010000001011100000011001111101100111010` | full | 3 | 1 | 0 | 545 |
| `0100011010000001110000101111011001111001111010` | full | 3 | 1 | 1 | 760 |
| `0100011010000001110000111100001011011100111010` | full | 2 | 1 | 1 | 349 |
| `0100011010000110000001010111100011001111011010` | full | 3 | 0 | 0 | 53 |
| `0100011010000110000001100101111000110011110110` | full | 2 | 0 | 0 | 57 |

The last row shows how misleading a first certificate can be. Greedy splitting grew to 16 colours and 1,015 sites. A two-colour policy with forwarding off needed 57 sites. And the row just above it needs *more* colours even though it uses fewer sites. Colour count, site count and discovery effort measure different things.

## The experiments

The input panel has 212 distinct question and goal pairs, comprising 161 full and 51 head questions. It includes the 44-bit case, whose full goal also occurs under an extra binder at 46 bits. We count each goal once per question, then replay each win against every corresponding source.

| Pass | Goals | Flow runs in search | Wins | Additional goals in this order |
|---|---:|---:|---:|---:|
| [Binary enumeration and seeded proposals](../results/learn_flow/first.jsonl) | 212 | 21,459 | 10 | 10 |
| [Split from one colour](../results/learn_flow/refine.jsonl) | 212 | 14,519 | 4 | 2 |
| [Second proposal schedule](../results/learn_flow/deep.jsonl) | 200 | 29,828 | 3 | 3 |
| [Three-colour bit sets](../results/learn_flow/sweep.jsonl) | 212 | 18,936 | 10 | 0 |

Counts exclude replay. The first schedule uses depth zero, both forwarding choices, then 90 pseudorandom tables with 3 through 8 colours, seed 874. Each flow call gets 7,000 work units. The [unpruned control](../results/learn_flow/control.jsonl) took 45,295 calls to recover the same first winning certificates and misses. Collision blocking avoided **23,836 calls, 52.6%**. The control had 6,046 work exhaustions and the learned run had 5,559. Skipped calls can include expensive cases whose eventual possible result is already implied. These are run counts. They do not measure wall-clock acceleration.

Splitting tries both depths, two rankings of conflicting cells and both forwarding choices with at most 20 colours and 16,000 units. The second schedule uses depth one for binary enumeration, then 144 seeded proposals across both depths and both forwarding choices, seed 101 and 16,000 units. It tried the residual after the first two passes.

### Searching half a million tables at once

There are 3^12 = 531,441 three-colour tables. Number the cells in row-major application order followed by the unary transitions. Read each table number as base-three digits, least significant first. For each ground node u and each colour c, store a bit set of the tables assigning u that colour. For an application, intersect the left and right colour sets with the tables sending that pair to c, then take the union over input pairs. Use the unary analogue at a lambda.

This is exact by structural induction. Intersecting the sets of tables satisfying each recorded equation gives all tables covered by a failed diagram. [The implementation](../learn_exact.py) chooses the first surviving table, tests flow, and repeats. For diagrams above 450 nodes it removes only the tested table. On exhaustion it can group tables assigning identical colours at every recorded node, since these give the same concrete worklist trace. Those tables are counted separately as capped and support no lower bound.

The sweep tried up to 36 representatives per forwarding choice at depth zero and 12 at depth one, with 60,000 work units each. It added no new verdicts but found smaller tables. For the first row, 28 flow calls found three colours where the initial pass used six. The [minimization pass](../results/learn_flow/exact.jsonl) reuses the known upper bounds and tries smaller candidates through three colours with up to 120 representatives per ternary policy. The separate exhaustive audit checks every strict lower bound directly.

## Reproduction

```sh
# Replay the published successes, reconstruct the frontiers and audit minima
python3 learn_publish.py
python3 -m unittest test_learn_flow

# Regenerate all raw panels, then refresh the proof ledger and frontier CSVs
python3 learn_bench.py all -j 3
python3 learn_publish.py --write
```

These runs used CPython 3.15.3. Worklist ordering can affect capped results and search traces. The search reads the preceding frontiers. Neither the per-term tactics nor certificate replay uses stored verdicts to decide a goal. [Lookup](../lookup.py) does use the published verdicts for fast queries.
