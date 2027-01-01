# Iterating the Ackermann diagonal in thirty bits

Run `bash replay.sh` in this directory with elan and the pinned Lean toolchain. The build uses only Std, a temporary directory, and the included sources. The script verifies the printed axioms and replays all thirteen modules with leanchecker. Compare [the audit](replay.txt).

Start with [Main.lean](Main.lean). The statement `Thirty.general` covers all even inputs from six and all starting arguments up to twice the input. `Thirty.thirty` uses the input itself and `Thirty.record` gives a witness for each cutoff. The order of arguments in `it f x k` is function, starting value, iteration count.

[Core.lean](Core.lean) contains the initial beta calculus and numeral lemmas from [Church Growth](https://github.com/rain-1/church-growth/blob/25068d1c28ccdd3bdc0204c23c9fc8226568e1e5/Church/Beta.lean). Machine defines the source, reductions and state representation. Tags checks the even transition formulas. Growth simultaneously proves termination of state application and the finite hierarchy estimates. Read proves full readout. Return proves the phase formula and the lower bound for two calls.

[Odd.lean](Odd.lean) proves the odd-input theorem. For every odd $n\ge5$, `Thirty.Odd.numerical` constructs an odd $b\ge3$ such that the answer is $C_{n^b}$ of bit length below $A(n+5)$. The theorems `Thirty.Odd.one` and `Thirty.Odd.three` cover the exceptions. [Parity.lean](Parity.lean) proves `Thirty.peaks`, comparing every even input from six with both odd neighbours and the wider interval of odd inputs from 5 through $2n-5$.

[Rates](Rates.lean) bounds products and powers and compresses a quadratic number of row calls. [OddTags](OddTags.lean) checks the transition table. [OddMachine](OddMachine.lean) proves bounded evaluation for arbitrary positive operator counts acting on odd-count states. [OddTrace](OddTrace.lean) tracks the operands during each call and at readout.

[Paper](../../output/pdf/thirty.pdf) · [Odd proof outline](../../reports/311-odd.md) · [Even proof outline](../../reports/310-thirty.md)

The paper's even upper estimate is handwritten. The formal development constructs reductions to full normal forms. The general theorems about normal order and confluence are external.
