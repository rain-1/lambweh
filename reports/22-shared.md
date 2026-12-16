# A demand cycle inside a growing term

*Lambweh note 22 · Weak head and full beta normalization*

One of the 43-bit goals reduces to F F with

    F x = x (λy.y (λz w.y (w z))) x.

The evaluator in [shared.py](../shared.py) encounters a repeated pending request at distance 54 with 5,713 distinct syntax nodes. The relevant object is a **request for a result**. An unevaluated copy of that expression in an argument would prove nothing.

## The two requests

Intern finite syntax trees with exact structural equality. Open binders for full normalization by substituting a fixed rigid variable. Identifying free variables preserves beta redex positions at every step. Never identify bound variables with that symbol.

* A head request returns a lambda reduct, or reports a rigid spine after establishing full normalization of its operands. On an application evaluate the operator. If it returns a lambda, substitute the operand in its body and request the result. If rigid, require full normalization of the operand.
* A full request makes a head request. A lambda result additionally requires a full request for the body with the binder opened. A rigid result already has the required proofs.

A head request as the top-level weak-head test is limited to closed inputs. It cannot encounter a rigid head. The additional work at a rigid head is appropriate only because inside the full test that head cannot subsequently receive a substitution.

At selected points we may simplify subtrees by bounded beta contractions. These simplifications may enter unused arguments. They cannot themselves report a cycle. Only re-entry into an active request of the same kind on the same interned term is accepted. Completed answers may be shared. Resource exhaustion leaves the goal open.

## Why a pending cycle rules out success

First consider a head request that should reach a lambda. Induct on the finite remaining number H of head contractions, breaking ties by syntax size. Its operator must reach a lambda, with strictly fewer head contractions because the application still has to contract. The returned lambda can include internal beta reductions. More precisely it is a reduct of the ordinary head lambda, by induction on this evaluation and postponement of internal contractions past head steps. One can also track the application with its suffix attached throughout the operator evaluation. Each actual head contraction spends one unit of H, internal contractions never increase finite H by [note 4](04-replacing-a-stack.md), and the application spends at least one. Hence the recursive request for the substituted body has smaller H. The returned lambda is a beta reduct of the input.

For a rigid result with a full normal form, or for a full request, use the lexicographic measure

    (unshared normal-form size, H, request kind, syntax size)

with a full request above a head request. A rigid operator and its operand have smaller normal forms than their application. A lambda operator is covered separately by the preceding argument, even if its body has no full normal form. The substitution branch keeps the same normal form by confluence and spends head cost. Opening a returned lambda decreases normal-form size. Passing from full to head on the same term decreases request kind. This proves successful requests admit no pending cycle. Conversely a completed positive derivation supplies either a lambda reduct or full normalization by these same rules, read from the leaves up.

The distance 54 counts intervening calls, not beta steps. The second weak-head cycle has distance 50 after internal simplification. The [progress ledger](../results/head43-progress.csv) gives the inputs and the [proof map](../results/head43.json.gz) records policy, distance and graph statistics. The six policies are bounded heuristics. Replay reconstructs the graph using the recorded policy.

    python3 -m unittest test_43.Frontier.test_demand_only
