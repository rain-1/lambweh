# 3 · Cycles of demanded computations

[Guide](README.md) · [Shared machine](../../shared.py) · [The 54-request cycle](../22-shared.md)

**Question.** Can the same evaluator establish either a finite answer or a proof of divergence? The critical choice is what qualifies as a repeated state. This machine detects a return to a request whose answer the current computation still needs.

Let Ω = (λx.x x) (λx.x x). Three examples explain the distinction.

| Term | Weak head | Full normal form |
|---|---|---|
| Ω | no | no |
| λz.Ω | yes | no |
| (λx.λz.z) Ω | yes | yes |

A search for repeated syntax anywhere inside the term would be unsafe on the last row.

## Represent expressions exactly

Intern every variable, lambda and application in a directed acyclic graph. Each node ID represents one exact syntax tree. Keep its lexical scope requirement and a capped estimate of its unshared size. Map free variables in a full goal to a distinguished rigid atom. Bound de Bruijn indices remain separate. Rigid names will never be replaced by lambdas, so identifying them preserves redex positions.

For substitution at depth d, skip nodes whose scope requirement is at most d. Replace index d by the operand shifted past d binders, decrement greater indices and retain smaller indices. Memoize shifts and substitutions. Syntax sharing alone has no logical consequence.

## Two forms of demand

H requests a head value. Q asks for full normalization. A successful H returns a lambda node or a marker for a neutral whose arguments have all been normalized. The latter is relevant inside full queries. The outer weak-head test requires a closed term.

    request(node, kind)
        if completed, return its stored answer
        if already active, report a demanded cycle
        mark active at the current call depth

        Q(t)       obtain H(t)
                   if lambda, request Q(body opened with rigid)
                   return the marker
        H(lambda)  return the lambda
        H(rigid)   return the marker
        H(M N)     obtain H(M)
                   if marker, require Q(N) and return the marker
                   otherwise substitute N into the returned body
                   request H on the result

        remove this key from active and save its answer

The key includes the kind. The ordinary transition Q(t) to H(t) cannot by itself trigger a cycle. The machine records the distance to the earlier active occurrence. A completed answer encountered twice saves computation.

## Why simplified requests still count

Before entering the substituted body, the search may do a limited number of additional internal β-contractions. Policy 0 leaves the operand alone. The 100 series simplifies the contractum recursively to depth policy modulo 100, including beneath lambdas. The 200 series additionally rejects a contraction that increases the size estimate. The scheduled policies are 0, 208, 105, 108, 220 and 125. These simplifications never issue a demanded-cycle verdict.

For a finite head return to a lambda, its operator evaluation and the post-substitution request each need fewer remaining head steps. Internal β-reductions cannot increase the finite remaining head cost by the [head-cost lemma](../04-replacing-a-stack.md). Completed results are reducts, so this argument still applies after a cache hit.

For requests requiring a normal form, use the lexicographic measure

    (normal-form tree size, remaining head cost, Q above H, current tree size).

Opening a returned lambda removes one constructor. A rigid application's operator and operand have smaller normal forms. A genuine contraction spends head cost at fixed final form. Changing Q to H on the same subject decreases the request kind. A lambda-valued operator needs the separate head argument above, since it may lack a full normal form. Together these descents exclude re-entry to an active key in a successful derivation. A completed root proves success by reading the same rules upwards.

## What to inspect

`search` tries each policy with 24,000 interned nodes. The substitution work guard is eight times the node limit, and at most 5,000 active requests are allowed. A resource failure gives no answer. The saved policy is replayed with the goal and mode. A zero cycle length records completion. Height, distinct nodes and completed keys describe the proof computation. None measures β-time.

```python
import shared

D = ((0, 0),)
omega = (D, D)
assert shared.search((omega,), False)["cycle"] == 0
assert shared.search((omega,), True)["cycle"] > 0
assert shared.search((((0,),), omega), True)["cycle"] == 0
```

On the deliberately difficult [specialist head panel](../87-reach.md) this method led with 15 recovered verdicts. Its key advantage over a whole-state loop test is that an enclosing expression may keep growing while a necessary subrequest repeats.

What if we evaluate both sides eagerly? [Application tables](16-calls.md) explain when an active call still proves divergence and how to check the effect of erasure.
