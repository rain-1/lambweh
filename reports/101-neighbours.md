# Two heads with fifteen arguments

*Lambweh note 101 · Comparing the last 44-bit holdout with the next two sizes*

Follow-up on row 22 · [All 261 children ask the same question](104-all-children.md) · [A binomial tree inside 45 bits](105-return-fan.md)

The [44-bit mystery](inside-44.md) has a near neighbour that takes even longer to expose its head. **The 45-bit neighbour has no full β-normal form.** The 44-bit original remains open. This comparison separates two kinds of difficulty that a head trace alone cannot distinguish.

Use $D=\lambda x.xx$. Write $H$ with an extra parameter $x$ for the variable captured inside $F$. Numbers in parentheses refer to one-based data rows of the earlier [45-bit](../results/grammars/remaining45.csv) and [46-bit](../results/grammars/remaining46.csv) frontiers.

| Source | After first step | $F x$ | Inner rule |
|---|---|---|---|
| 44 | $F F$ | $x(x(H x))$ | $H x y=x(\lambda z a.y(z a))$ |
| 45 (39) | $F F$ | $x(x(H x))$ | $H x y z=x(\lambda a.y(a z))$ |
| 45 (17) | $F(F F)$ | $x(H x)$ | $H x y z=x(\lambda a.y(a z))$ |
| 45 (22) | $F F$ | $x(H x)x$ | $H x y z=x(\lambda a.y(z a))$ |

Moving the binder for $z$ outside the call to $x$ changes what the closure captures. In row 39 the argument order inside $y$ is also reversed. The two programs with that same inner rule share a striking numerical feature.

| Source | To first λ | Through λs to variable | Leading λs | Variable from outside | Arguments | Pending cycle length |
|---|---:|---:|---:|---:|---:|---:|
| 44 | 16 | 1,002,616 | 129,098 | 1 | 15 | unknown |
| 45 (39) | 13 | 1,376,482 | 79,268 | 6 | 15 | 21 |
| 45 (17) | 9 | 132 | 18 | 2 | 4 | 21 |
| 45 (22) | 24 | 2,564 | 1 | 1 | 261 | unknown |

The second step count includes the first. Both are ordinary head β-contractions. A variable head guarantees that every argument is required for full normalization. It gives no guarantee that any of them will finish.

## What decides the comparison?

Rows 39 and 17 use every binder. By [note 100](100-call-table.md), a normal form would imply a finite eager application and quotation derivation. For row 39 the deterministic replay uses 914 closures and 2,242 distinct pairs. At work unit 14,143 it requests a still pending pair 21 calls back. The peak pending depth was 214. For row 17 the corresponding counts are 349 closures, 722 pairs and 3,786 work units. Again the repeat distance is 21. Either re-entry contradicts finiteness. Equality of the distances is an observation. It establishes neither identity of the two cycles nor a period in ordinary head reduction.

For row 22 all 261 immediate arguments expose heads within 100,000 contractions **per child**. There are 257 distinct triples of leading lambda count, variable number and arity. This is a promising place to test a proof that compares children up to a change in their surrounding binders. Agreement of triples alone would be insufficient since they omit all suspended arguments. The numerical variety also makes this case a useful contrast with [the many repeated siblings at 44 bits](55-sibling-obligations.md).

## Updated census of open full questions

| Bits | Previously open | New full halts | New full divergences | Still open | Of these, weak head open |
|---|---:|---:|---:|---:|---:|
| 45 | 39 | 0 | 6 | [33](../results/branches/remaining45.csv) | 14 |
| 46 | 96 | 1 | 2 | [93](../results/branches/remaining46.csv) | 29 |

Row 1 at 45 uses [skipped arguments](98-skips.md). Rows 17, 21, 30 and 39 use pending calls. Row 31 diverges already at weak head. At 46, row 3 normalizes by finite quotation, row 36 diverges at weak head and row 47 has [the Padovan branch](99-padovan.md). These are nine source verdicts and eleven checked mode-specific proofs. The weak-head column refers only to the remaining full questions. The 46-bit list includes a copy of the unresolved 44-bit goal under an unused binder.

## Reproduction

[Proofs](../results/branches/proofs.json) · [Search and replay](../branch_frontier.py) · [Direct head machine](../head_normal.py)

```sh
python3 branch_frontier.py --cross-check
python3 - <<'PY'
from blc import parse
from head_normal import signature, profile
for b in (
    '01000110100001100110000111000000111100111010',
    '010001101000011001100000011110000111100110110',
    '010001100110100001100000011110000111100110110',
    '010001101000010110000001111000011110011101010',
):
    print(b, signature(parse(b)))
children = list(profile(parse(b), 100000))[1:]
assert all(children)
print(len(children), len({r[2:] for r in children}))
PY
```

The small-input comparison through 27 bits visited 107,993 closed terms. At 500 work units the table proved 107,818 full halts, 52 full divergences and 71 weak-head divergences, all consistent with the older lookup. This is a regression test. The soundness arguments are in the individual notes.
