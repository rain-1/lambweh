# 16 · One application table, two meanings of a cycle

[Guide](README.md) · [Evaluator](../../call_table.py) · [Proof](../100-call-table.md) · [Tests](../../test_branches.py)

**Result.** A completed quotation proves full normalization. A cycle of pending calls can prove full divergence on a nonerasing term. A different check on the same keys proves weak-head divergence even in the presence of erasure.

Let $D=\lambda x.xx$, $\Omega=D D$ and $I=\lambda z.z$. Imagine eagerly evaluating both children of every application. What would seeing the call $(D,D)$ twice tell us?

| Input | Call-by-name weak head | Full β-normalization |
|---|---|---|
| $\Omega$ | Never returns | Impossible |
| $\lambda r.r\,\Omega$ | Already a lambda | Impossible |
| $(\lambda r.I)\,\Omega$ | Returns $I$ | Returns $I$ |

In the last row the eager evaluator can discover a real loop in work the original program never demands. Each proof below addresses that problem differently.

## Make the keys small

Number each distinct closure by its lambda body and captured vector of value numbers. Number zero is reserved. Compute the required environment length bottom up. A variable $i$ needs $i+1$ entries, an application needs the larger of the two lengths, and a lambda subtracts one down to a minimum of zero. Trim each captured vector to that prefix. Positive numbers refer only to previously constructed values.

Use an explicit work stack. Look up variables, intern lambdas and evaluate both children of applications. Request the pair $(f,x)$ of resulting numbers. Reuse a completed answer. For a new positive operator, mark the key active, evaluate its body with $x$ prepended to its environment, then retire the key and cache the result. A second request while active is a back edge. Its depth difference counts dependencies between calls. It gives no β-step count.

## Full mode · Read the answer back

Zero represents **any rigid variable spine whose arguments normalize**. Quote zero immediately. To apply zero to $x$, quote $x$ and return zero. To quote a positive value, apply it to zero representing a fresh variable and quote the result. Quote the root too.

Induct on completed calls, universally over representatives of the numbers. Evaluation reduces to a representative of its result. Quotation proves every representative of its input normalizes. A lambda application performs a β-step on representatives. A rigid application acquires an argument whose normalizability the quotation just supplied. Opening a lambda checks exactly the body required under that binder. This simultaneous induction permits different occurrences of zero to represent different variables. A finite table unfolds in completion order.

For a **pending** repeat, first require every binder in the input to be used. The [λI theorem](../34-nonerasing.md) then makes any normalizable input strongly normalizing. On such an input uncached evaluation followed by optional quotation is finite. Induct on maximum remaining reduction length, then syntax size. Children are smaller, actual contractions decrease the first coordinate, and opening a lambda to quote it merely renames its binder in a smaller body. Keep concrete neutral arguments in this argument, then project to numbers. A repeated active key would force its deterministic finite derivation to contain a proper subderivation of itself. With erasure this reasoning fails and the cycle gives no verdict.

## Head mode · Check a guess

Here inputs are closed and zero means **no weak-head return**. Never quote. Zero absorbs as operator. A positive operator may ignore an argument of zero. At an active repeat, supply zero provisionally. Require every such original call to finish with zero and require zero at the root.

Why can these cyclic equations exclude a finite lazy return? Say a suspension agrees with a number through budget $k$ if a return in $j\le k$ head β-steps implies a positive number with matching body and captures agreeing through $k-j$. This recurses down the captured numbers and is downward closed.

Prove agreement for every visited evaluation in agreeing environments by induction on $(k,\text{syntax size})$. The only hard case is an application returning within budget. The smaller operator must return in $j<k$ steps. Its captures agree through $k-j$. The smaller operand agrees through $k$ even if never demanded. Entering the body costs one step, so the body judgment follows at $k-j-1$, even across a back edge. Agreement with zero at every budget precludes a finite return. A positive answer alone proves no halt in this mode.

## Changing what a closure remembers

[Hoisting](../../return_bounds.py) captures maximal subexpressions independent of the current binder. In $G\,x\,y\,z=z(x(xy))$, store the single result of $x(xy)$ while waiting for $z$. For [45-bit row 8](../122-swap.md) the resulting exact evaluation takes 286 entries including zero and 4,481 distinct pairs. The output's bit length has 53 decimal digits. [Chapter 17](17-closure.md) explains the independent count. Compare the [near neighbours](../101-neighbours.md) and [47-bit search](../102-deep47.md) for why a long trace alone predicts little.

## Replay

```python
import call_table as ct

D = ((0, 0),)
omega = (D, D)
for head, rule in [(True, "bottom_calls"), (False, "cyclic_calls")]:
    p = ct.search(omega, head)
    assert p["rule"] == rule and ct.validate(omega, p)
    assert ct.search((((0,),), omega), head) is None  # erased loop
assert ct.search(((0, omega),))["rule"] == "cyclic_calls"
assert ct.search(((0, omega),), True) is None
```

`validate` repeats the search with the recorded work budget. A cutoff, failed guess or rejected cycle means unknown. Compare [shared demand](03-shared.md), which can avoid visiting erased work altogether.
