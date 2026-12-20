# 14 · Generalizing a flow proof to infinitely many trees

[Guide](README.md) · [Powers](../../pump_flow.py) · [Residual grammars](../../trace_grammar.py) · [Head checker](../../check_flow.py) · [Full checker](../../nf_flow.py)

**Result.** Add a recursive production to the syntax of a program while retaining a checked negative [flow proof](04-flow.md). Every finite expansion then diverges at weak head or lacks a full normal form, according to the chosen mode. The same soundness argument serves two discovery strategies.

## What is allowed to recur?

Number occurrences in preorder from zero. Give occurrence i a nonterminal Qᵢ whose ordinary production reproduces its variable, lambda or application with nonterminals for its children. Optionally add Qᵢ → Qⱼ where j is a strict ancestor and every node from j down to **but excluding** i is an application. The two expressions therefore have exactly the same surrounding binders. Jumping out across a binder would change the meanings of indices.

Keep the ordinary production. Each occurrence may choose independently. For example, inside a binder, replacing the right operand of x u by a choice of u or the original x u generates x u, x (x u), x (x (x u)), … . Every expansion we quantify over has a finite derivation.

## One extra flow obligation

When (i,e,c) is active with environment e and history c, activate (j,e,c) as well and impose

    V(j,e,c) ⊆ V(i,e,c).

Retain all ordinary transfers at i. Allocate addresses using the finite grammar's occurrences and environments, including any [learned colours](07-colours.md). The same expanded term could receive different addresses if analyzed separately. Only consistent transfers inside this particular proof matter.

Suppose some expansion returned. Annotate its closures by the nonterminals that generated them. Induct on the successful evaluation derivation, breaking ties by the number of initial jumps in its generating derivation. At an ordinary node, the variable, closure or application rules of flow put the concrete result among the abstract values. At a jump the same execution starts from j with one fewer initial jump. The inclusion transfers its result back to i. This covers jumps in suspended operands as well as operators.

For full normalization apply the same reasoning to readback. A possible neutral application requires normalizable arguments. A possible lambda reaching i via j is read back with **its own** body and captures, on a fresh rigid parameter. Demand covers all arrivals. A successful finite normal form would therefore leave a root normality fact. The final check excludes the appropriate success fact.

## Strategy A · infer lower bounds on powers

Locate maximal chains xʰ u with variable x and h ≥ 2. Try a shorter positive length r from 1 through min(4,h) for each. In the compressed tree the first application is i, its variable i+1, and its right operand i+2. Add the jump i+2 → i. Taking it h−r times recovers the original. Consider the first 32 length vectors in product order and ordinary flow at histories 0 through 3 with 60,000 work units. Another entry point reuses a validated learned policy at the original lengths. Replay rebuilds the compressed tree and all jumps.

For the following family x⁰ u = u and xⁱ⁺¹ u = x (xⁱ u).

    Gₙ(a) = λy z.a (yⁿ z)
    Fₙ    = λx.x Gₙ(x)
    Tₕ,ₙ  = (λx.xʰ x) Fₙ

From T₃,₂ the search obtains [3,1]. It compresses the 46-bit source to 41 bits and proves divergence throughout h ≥ 3, n ≥ 1 with 1,065 active sites. The boundary matters. At n = 0 and h ≥ 3 the same family halts in exactly 2^(h+1) head steps. That formula and the other halting cases require the [separate boundary argument](../93-power-flow.md).

```python
import blc, pump_flow

t = blc.parse("0100011001100110100001100000011110011100111010")
p = pump_flow.search(t)
assert p and p["lengths"] == [3, 1] and pump_flow.validate(t, p)
```

## Strategy B · learn the recursive contexts after reduction

Try up to twelve prefix moves under each of three policies. After each move apply a whole-tree bottom-up reduction pass, do nothing, or simplify only when size does not increase. Use the [size guard](../../refine.py) before and after each pass and skip duplicate residuals. Full mode also permits entering a returned lambda or a required argument of a rigid head.

1. Test plain flow on a residual with 20,000 work units. Try ordinary histories 0 to 3, then capture-based allocation at histories 1 and 2.
2. Enumerate the first 96 scope-safe ancestor pairs in preorder, accounting for the full checker's extra wrapper binder. Tentatively add each to the set already accepted, allowing one jump per source.
3. Keep the candidate only if the **joint** check succeeds with 60,000 units. Replay reconstructs the prefix, verifies every path and runs the final joint check.

Taking no jumps gives the residual itself. Confluence ensures every reduct of a normalizing source still normalizes. For a weak-head lambda, a common reduct still has that outer lambda and standardization supplies a head computation. A demanded full subgoal must normalize whenever its parent does. These implications transport the negative proof back to the original input.

## What did the grammar buy?

[Seven sources](../96-grammar-frontier.md) yielded full negative certificates, five also at weak head. **All seven already passed ordinary flow at the chosen prefix.** Prefix search supplied the individual wins. Recursive productions gave an infinite language for each residual. One example admitted 46 jumps while keeping exactly 131 full evaluation sites. This search gives no maximality guarantee and no general map back to equally small source programs. The [word](12-words.md) and [application](13-application.md) grammars are the stronger examples of several original holdouts sharing one proof.

[Chapter 21](21-lemmas.md) takes a different route to a recursive grammar. A failed proof obligation suggests a production, which generates its own new obligation.
