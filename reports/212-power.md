# Seven of the last eight runtime powers

*Lambweh note 212 · [All eight BLC inputs](../results/round214/powers.csv) · [Earlier panel](211-runtime49.md) · [Round results](214-frontiers.md)*

**Seven have no full β-normal form. One remains open.** Each of the eight 49-bit programs reaches an outer lambda. Use call by name for that observation and full β-reduction without η for the size question. A power can occur in an argument the program subsequently discards. Its detection tells us where to look, and demands an independent proof about the source.

Of the 53 hits of the broader power probe in [note 211](211-runtime49.md), this leaves **five normalizers, 47 full divergences and one unknown**. The first column below is the one-based row after filtering as in note 211. The second refers to the original rankings file. In particular **filtered 1401 and original 1401 are different programs**.

| Filtered | Original | Full result | Reason |
|---:|---:|---|---|
| 251 | 269 | Diverges | [An internal counter goes from $(2,k)$ to $(k+2,0)$ and back to $(2,2k)$](212b-external.md) |
| 347 | 374 | Diverges | [One countdown sends a second iterate to a constant](212b-external.md) |
| 387 | 416 | Diverges | [A second countdown after erasure of the first component](212b-external.md) |
| 1021 | 1114 | Diverges | [A cycle of 146 calls](212c-operands.md) |
| 1235 | 1401 | Diverges | A cycle of 48 calls after 283,332 entries |
| 1401 | 1612 | Diverges | [A reversed two creates two adjacent members of a recursive grammar](212a-reverse.md) |
| 1833 | 2195 | Diverges | [Three residues regenerate the next suspended call](212d-residues.md) |
| 1871 | 2238 | Open | The power is three, inside the argument of a self-application |

## A short cycle after a long search

~~~text
0100011001101000011000000111100001100111100110110
(λu.u (u u)) (λa.a (λb c.a (λd.d (b (d c)))))
~~~

Every binder is used. Thus if the source had a full β-normal form it would be strongly normalizing by the [non-erasing theorem](34-nonerasing.md). This gives us the freedom to examine both sides of each application eagerly.

Use the [strict machine](212c-operands.md#strict-mode). A closure retains precisely its captured values. Once a variable heads an application we can forget the argument after checking its full readout. A variable with any number of arguments behaves identically on every subsequent application, regardless of its name. Record keys for calls on pairs of values and for reading out individual values. A strongly normalizing source gives a finite tree of such operations by induction on maximum remaining β-length and then syntax size. The forgotten information never determines which operation to do next. Therefore a repeated key inside its own unfinished computation would make a finite tree contain itself as a proper subtree.

The first run allowed 20,000 distinct entries. Increasing that budget reveals a repeated key at live depth 334 with its ancestor just 48 frames away. The large number here measures search work in the abstract evaluator. It is neither the period of the source under normal order nor a count of β-steps.

~~~python
from blc import parse
from eager_cycles import decide
t = parse("0100011001101000011000000111100001100111100110110")
print(decide(t, budget=500000, depth=80000))
# ('strict', 283332, 334, 48)
~~~

## The last triple

~~~text
0100011010000110011000000001111001110011100111010
(λu.u u) (λx.x (x B))
B = λa b c.a (b (b (b c)))
~~~

This is also [Church Growth wrapper 14](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/434-shifts.md). All its binders are used, so an infinite β-reduction by any strategy would settle it. Mere growth in successive approximations does not establish such a reduction. Even a trial allowing 3,500,000 entries and depth 150,000 yielded no cycle proof. The routine [replay](../replay214.sh) uses the smaller 500,000-entry second pass.
