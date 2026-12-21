# Does the loop start before the first lambda?

*Lambweh note 133 · Applying the [closure-family prover](100-graph-induction.md) to the [bounded sweep](130-sweep.md)*

A proof that a program keeps reducing under a binder can establish full divergence while leaving the timing of the first lambda completely open. We want to take an existing proof of full divergence and tell when the same proof settles weak-head divergence.

[Search and replay](../sweep_graph.py) · [Regression tests](../test_sweep_graph.py) · [Proof files](../results/sweep/)

## A test on the derivation

Use leftmost outermost β-reduction without η. A head state consists of an operator and a stack of pending arguments. A weak-head step consumes an argument at a lambda and exposes the new application spine. The full proof search may also open a lambda on an empty stack or descend into a demanded child of a rigid head. Either extra transition disqualifies that part of the proof as a weak-head path.

**Claim.** Take a checked [family certificate](../graph_families.py) for a closed source. If the path to its starting state uses only head steps, and the certified recurrence can be performed entirely by head steps on every instance, the original program diverges at weak head.

The second condition is essential. Checking the first two concrete visits is insufficient because a later instance might need to inspect a value that the first two had in common.

The checker first replays the original full proof, then replays its stem with both extra transitions forbidden. There are two cases.

1. For a positive prefix width, the original proof already works above an arbitrary untouched stack suffix. Its symbolic loop or its induction uses only head steps. In the induction case the base reduces a prefix to a fixed word, and the inductive step strips one wrapper without looking below the prefix. This supplies a finite head derivation for each successive round even when the lengths grow.
2. With width zero the entire stack participates. Reconstruct the common pattern of the two states, retaining shared holes. Replay one period symbolically, forbidding both extra transitions and any inspection of a hole. Require positive cost and a match of the entire result against the starting pattern, respecting repeated holes.

In case 2, any substitution for the holes commutes with the symbolic steps because each step inspects only a known lambda with an available operand. Matching supplies a substitution for the next round. In both cases each completed round therefore supplies another finite, nonempty block of head steps. Concatenation gives the required infinite reduction. A failed weak check leaves a valid full proof intact.

## A one-binder control

```text
0100010101101010001100000011100111001011011010
```

The checked certificate `[1,6,-1,0,3,0]` describes one stem step, period six, last-child policy, entire stack, comparison depth three and no auxiliary induction. The weak check succeeds. Prefixing `00` to this program changes the stem length to two in the full proof. The first transition now opens the new binder. The new term reaches weak head in zero steps and still has no full normal form. The tests repeat the experiment on a growing induction with a two-argument prefix.

## Incremental coverage

We searched every original input in the union of each size's open lists, with a path budget of 128 and 48 comparison attempts per direction. Each proof is rechecked from its input. The counts measure additional decisions relative to the fixed-budget portfolio, including some inputs that more intensive searches had already settled. The original CSVs remain unchanged. The two mode columns can overlap.

| Bits | Baseline open | Added head proofs | Added full proofs | Still missing a verdict |
|---|---:|---:|---:|---:|
| [45](../results/sweep/graph45.json) | 890 | 1 | 4 | 886 |
| [46](../results/sweep/graph46.json) | 2,176 | 5 | 18 | 2,158 |
| [47](../results/sweep/graph47.json) | 6,318 | 13 | 46 | 6,269 |
| [48](../results/sweep/graph48.json) | 12,694 | 31 | 88 | 12,596 |
| [49](../results/sweep/graph49.json) | 27,335 | 59 | 242 | 27,085 |
| [50](../results/sweep/graph50.json) | 58,610 | 124 | 504 | 58,086 |

Neither the six specialist 45-bit full cases nor the 38 specialist 46-bit full cases were settled by this experiment. A miss does not exclude a longer or differently shaped proof.

```sh
python3 -m unittest test_sweep_graph
python3 sweep_graph.py 45 46 47 48 49 50 --export build/after-graph
```

Add `--write` to rerun discovery and replace the certificate files. Default replay checks every saved proof and exports the updated lists when requested. These checks are executable research code, with no formalization in a proof assistant.
