# 1 · Exact execution, stack returns and compressed costs

[Guide](README.md) · [Evaluator](../../blc.py) · [Derivation graph](../../dag.py) · [Closure costs](../../closures.py)

**Question.** Does a closed program expose a lambda, and exactly how many weak-head β-contractions does it take? Three implementations answer different parts of this question. The basic machine also recognizes two kinds of infinite run.

## Follow the argument stack

Write a state as an expression and a list of unevaluated operands, next operand first. It denotes the expression applied to that list from left to right. The actual Python stack stores the reverse order.

1. For an application M N, put N on the stack and continue with M. Repeat for the entire left spine. These moves cost zero.
2. The operator is a lambda because the starting term is closed. With no operands, report a halt at the current cost. Do this before looking through its body.
3. At this lambda look up earlier states indexed by the **exact lambda syntax**. Compare their operand lists in next-first order. An earlier list equal to a prefix of the current list proves a loop or pump.
4. Save the observation. Pop one operand and substitute it in the body. Under d intervening binders, index d becomes the operand, smaller indices stay fixed, larger indices decrease by one. The operand here is closed. Increment the cost and repeat.

For D = λx.x x, D D returns to (D,[D]) after one step. For P = λx.x x x, P P returns to (P,[P,P]). The stack has grown. In contrast, (λx.λy.y) (D D) discards the entire nonterminating computation and stops after one step.

## Why appending a suffix works

Suppose a positive segment takes (L,S) to (L,S ++ R). Replaying the segment with an extra list T at the far end of the stack never consults T. If the original run had needed an argument beyond its own stack, it would already have stopped at a lambda. The lifted run ends at (L,S ++ R ++ T). Iterate with successively longer tails. R empty gives an exact loop. A repeated operator without the prefix test supplies no such induction.

`blc.run` defaults to 128 steps and a 20,000-node traversal guard checked from step four. Disabling growth still allows exact loops. A size, recursion or step limit leaves the question open.

## Prove a huge finite time

Write E(M) = (L,n) for exposure of lambda L at cost n. The complete recurrence is

    E(λx.B) = (λx.B, 0)
    E(M N)  = (V, a + 1 + b)
        where E(M) = (λx.B,a) and E(B[x := N]) = (V,b).

The first premise runs with N waiting untouched. The extra one is the contraction consuming N. It is essential that the second premise starts with the unevaluated operand substituted. If both premises use a shared subproof, pay its full cost at each use.

`dag.certificate` interns structurally equal syntax trees. Store the number of enclosing binders needed to close each subtree, computed by maximum at an application and truncated decrement at a lambda. During substitution skip a subtree whose requirement is at most the local depth. Memoize completed evaluations. Emit a row only after both child rows exist. A lambda row is empty, an application row contains the two earlier row numbers in premise order.

`dag.validate` starts at the last row with the original input. It reconstructs the operator, then the substituted body, and derives every cost. At a reused row it checks that the reconstructed term matches the first use. Strictly backward references make this an induction. The default tree pool holds at most 100,000 distinct nodes.

`closures.count_steps` implements the same recurrence without substitution. Intern (syntax, environment) pairs, forwarding variables to existing closure IDs. To evaluate an application, suspend a frame containing the parent and argument ID. Receiving the operator lambda replaces that frame by a cost frame carrying a+1 and enters its body with the argument prepended to the captured environment. Receiving the body result adds the saved cost and memoizes the parent. The limit counts machine iterations. Its return is (β-cost, completed judgments).

## Why keep all three?

Execution recovered 8,815 distinct divergers in the [broad experiment](../87-reach.md), including 12 found by no other tested family. The graph routine compresses repeated **finite** work. The closure routine gives a second calculation with different sharing. A cycle that continually creates fresh closures can exhaust either cost routine without a conclusion.

### Try it

Run from the repository root. The [39-bit example](../03-long-halts.md) checks an exact time with 379 proof rows. The number of interned closures need not equal the row count.

```python
import blc, closures, dag

D, P = ((0, 0),), (((0, 0), 0),)
assert blc.run((D, D)).status == "loop"
assert blc.run((P, P)).status == "pump"
bits = "010001101000011000011001011001100010110"
p = dag.certificate(bits)
assert dag.validate(bits, p) and len(p["rows"]) == 379
assert p["steps"] == closures.count_steps(blc.parse(bits))[0] == 125557300843682497
```

## Extending the count through a full normal form

The [normal-order counter](../../normal_size.py) has two tasks. Compute the operator's weak head at cost $j$. For a rigid head keep the operand suspended and charge just $j$. For a lambda, close the body with the **unevaluated** operand, obtain the next weak head at cost $k$ and charge $j+1+k$. Looking up a substitution costs zero.

For readback, open a lambda on a fresh variable at zero cost and add the full cost of its body. At a rigid head add the full costs of every operand. Count two bits for each binder and application. At binder depth $d$ a variable introduced at zero-based level $\ell$ takes $d-\ell+1$ bits. Memoize completed requests only. A cache hit contributes the **entire** stored cost each time. This counts unshared normal-order contractions by induction on completed requests, since a permanent variable head forces normalization of each child and a lambda application performs one contraction before entering the body.

The [47-bit example](../102-deep47.md) returns a lambda in nine steps. The [existence proof](16-calls.md) uses 139 application pairs, while the full counter uses 3,377 completed requests to establish a 149-digit number of contractions for an output of just 151 bits. Run `python3 -m unittest test_branches.Branches.test_costs` for a second calculation using explicit substitution. This is a strategy-specific count. [Note 106](../106-runtime.md) gives a larger witness on both runtime and size.
