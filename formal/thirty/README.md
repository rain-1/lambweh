# The thirty-bit Ackermann iterator

[Paper](../../output/pdf/thirty.pdf) · [Even bounds](Sandwich.lean) · [Running records](Records.lean) · [Replay transcript](replay.txt)

Run `bash replay.sh` here with elan and the pinned Lean toolchain. The script builds all 21 modules in a fresh directory, treats warnings as errors, checks the axiom lists of 15 declarations, and runs `leanchecker` on every module. It needs only the supplied files and Lean's standard library.

## Main statements

Use full normal-order β reduction under binders without η. Write $s(n)$ for the unshared BLC bit length of the result of the 30-bit program $P$ on a separately supplied Church numeral $C_n$. In Lean, `it f x k` is $f^{[k]}(x)$. Put $F_0(x)=x+1$, $F_{r+1}(x)=F_r^{[x]}(x)$ and $A(x)=F_x(x)$.

* [Sandwich.lean](Sandwich.lean) proves `Thirty.evenBounds` for every even $n=2h\ge2$. The answer has one leading binder. For any $0\le v\le4n$ the same unique normal form satisfies

  $$6 A^{[h-1]}(v)+6\le s(n)<A^{[h]}(n+5)<A^{[h+1]}(n)<A^{[h+2]}(n).$$

  `Thirty.paperUpper` gives the former paper bound for any reachable full normal form at a positive even input. `Thirty.evenUpper` includes zero in the shifted upper bound. At zero the result is the identity with $4<5$ bits. `Thirty.total` constructs a normal-order derivation and a closed full normal form at every input.

* [Odd.lean](Odd.lean) proves `Thirty.Odd.numerical` for every odd $n\ge5$. The answer is $C_{n^b}$ for some odd $b\ge3$, with $s(n)<A(n+5)$. `Thirty.Odd.one` and `Thirty.Odd.three` give the two exceptions.
* [Records.lean](Records.lean) proves `Thirty.running`. For every $N\ge4$, the unique winner among $0,\ldots,N$ is $n=2\lfloor N/2\rfloor$. For each other input $j$ in that range, $6s(j)<s(n)$. See also `Thirty.consecutive` in [Sandwich.lean](Sandwich.lean) and `Thirty.peaks` in [Parity.lean](Parity.lean).

## Proof structure

[Machine](Machine.lean) checks the source, reductions and iterator states. [Tags](Tags.lean) proves the even table. [Growth](Growth.lean), [Read](Read.lean), [Return](Return.lean) and [Main](Main.lean) give the row estimates, full readout, two-call return and lower bounds.

[Rates](Rates.lean) bounds products and powers and compresses a quadratic number of row calls. [Bounded](Bounded.lean) bounds application of whole powers at either parity. [ReadBound](ReadBound.lean) counts every copy in a positive-tag answer. [EvenCost](EvenCost.lean) bounds a pair of calls and the final argument list at a common tag depth. [EvenUpper](EvenUpper.lean) fits both into the last diagonal. [OddTags](OddTags.lean), [OddMachine](OddMachine.lean) and [OddTrace](OddTrace.lean) supply the odd table, its cost bound and operand traces.

[Core](Core.lean) uses the initial β calculus and numeral facts from [Church Growth](https://github.com/rain-1/church-growth/blob/25068d1c28ccdd3bdc0204c23c9fc8226568e1e5/Church/Beta.lean). [Standard](Standard.lean) adapts parallel reduction and head-first normalization from [Lambweh](https://github.com/rain-1/lambweh/blob/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC/Core.lean). [Unique](Unique.lean) proves agreement of substitutions, uniqueness of the normal form and the connection to full normal-order evaluation.

[Notebook on the even upper bound](../../reports/312-even.md) · [Original lower bound](../../reports/310-thirty.md) · [Odd inputs](../../reports/311-odd.md)

All sizes are for this one program. The development makes no optimality claim over the census.
