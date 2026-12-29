# Let a recursive call lie, then check its story

*Lambweh note 212c · [Checker](../eager_cycles.py) · [17 witnesses](../results/runtime49/eager.csv) · [49-bit starting panel](211-runtime49.md) · [46-bit starting panel](196-frontier46.md)*

**Result.** Sixteen of the 688 outstanding 49-bit programs and one of the nineteen 46-bit programs have no full β-normal form. In particular these two reach weak head and diverge underneath. Use full β-normalization without η. The 49-bit row numbers follow the filtered ledger of note 211. The 46-bit labels here are broad rows.

~~~text
49 / 1021  0100010110101000011000000111100001111001100110110
(λu.u u u) (λa.a (λb c.a (λd.b (d (d c)))))

46 / 78    0100011010000110000001010111100111100011101010
(λu.u u) (λa.a (λb c.a (a (λd.b) c c)))
~~~

Row 1021 produced the powers two through five during the operand probe. Its proof takes a different route. After forgetting what is inside a neutral application, we see a **cycle of 146 calls**. Every binder occurs, so the cycle suffices. Row 78 (specialist 25) has an explicit erasure. A similar cycle could be in an unused argument. We let the cycle return a provisional answer, finish the rest of the computation and require that both the assumption and the final negative judgment check out.

## The machine

Evaluate eagerly to a value. A variable looks up its value. A lambda stores its body and the values for the free slots it actually captures. An application evaluates both sides and calls the operator value on the argument value. A rigid is a free variable, possibly applied to arguments. Forget its name and all its arguments. Values are finite trees, represented by sharing identical tuples. Thus equality of closures compares the **entire** captured structure up to the loss of information at rigid heads.

There are two memoized operations, call on two values and quote on one. Quote asks what happens on reading out the full normal form. Begin by quoting the result of evaluating the source.

### Strict mode

Use this shortcut only when every parameter occurs in its body. A lambda call evaluates the body in its environment extended by the argument. A rigid call quotes the argument and returns a rigid. Quoting a rigid finishes immediately. Quoting a lambda calls it on a fresh rigid and quotes the result. A repeated key **on the active stack** proves full divergence. Reuse completed keys normally. On exhausting a budget give no verdict.

**Proof.** Any strongly normalizing term completes the unshared version of these operations. Concretely, keep actual rigid payloads and closures with their substitutions. Evaluate by reducing both children of an application and, if its head is a lambda, contracting that redex. At a rigid head the additional quotation normalizes the operand. To quote a lambda evaluate and quote its body on a fresh variable. Each recursive descent is into a smaller subterm or beyond an actual β-contraction. Formally order terms by maximum possible β-length and then tree size. Evaluating and then quoting a proper subterm stays below the parent, since any nonempty reduction decreases maximum length. In the lambda quotation case the artificial application to the fresh variable just opens the body, which is already smaller. One can first prove evaluation at each measure and then its subsequent quotation.

Forgetting the rigid payloads preserves these control decisions. No rigid can contract or reveal a lambda. A finite unshared computation cannot contain a key strictly below itself, since the identical deterministic computation would have to be a proper subtree. Memoization of completed entries preserves the result. Thus a repeated active key contradicts strong normalization. The [non-erasing theorem](34-nonerasing.md) gives the claimed full divergence.

### Guarded mode for programs with erasures

Use four abstract values in addition to lambda closures.

| Value | Code | Meaning |
|---|---:|---|
| $N$ | 0 | Any weak head, if reached, is rigid |
| $B$ | 1 | No weak head |
| $D$ | 2 | Any weak head is rigid, and there is no full normal form |
| $T$ | 3 | No information |

Quote returns a bit, one claiming absence of a full normal form and zero giving no information. For call and quote respectively use the following equations.

| Operator or value | Call with argument $x$ | Quote |
|---|---|---|
| $N$ | $D$ if quote of $x$ is one, otherwise $N$ | 0 |
| $B$ | $B$ | 1 |
| $D$ | $D$ | 1 |
| $T$ | $T$ | 0 |
| Closure $f$ | Evaluate the body with $x$ prepended | Quote the result of calling $f$ on $N$ |

On encountering an active key, tentatively return B for a call or one for a quotation. **Every** such key must eventually finish with exactly that answer. Require the root quotation to give one as well. A search cutoff returns T for a call or zero for a quote. Notice how $(\lambda z.I)\,\Omega$ evades a false positive. Even if the machine proves that $\Omega$ has no weak head, the result I makes no use of that fact.

## Why a self-confirming promise is enough

Define two observation costs on open terms. Seek weak head by the usual call-by-name strategy at cost one per β-step. A weak head costs zero more. For full readout, make the same weak-head steps, then charge one for a rigid head and add the readout costs of all its arguments. Charge **two** for a lambda and add the cost of reading its body with a fresh variable. By normal-order standardization, full readout has finite cost precisely for terms with a β-normal form. The extra charge for a binder makes applying a term to a fresh variable strictly cheaper than quoting the abstraction.

Write $t\models_k v$ if the claims for v hold for observations costing **strictly less** than k. For a closure with body b and environment e the claim is this. If t reaches weak head in $h<k$ steps it is a lambda with body b instantiated by some terms realizing the corresponding slots of e at index $k-h$. Use capture-free substitutions and fresh binders. Dead slots are immaterial. This definition recurses over the finite structure of v and is downward closed in k. At zero all claims are vacuous.

We prove simultaneously at every index k that the recorded call conclusions hold on all inputs realizing their labels at k, and each quote bit of one precludes full readout below k on every such realizer. The induction is on k. At an index at which the call facts are known, evaluation witnesses follow by structural induction on syntax. Variables and closures use their defining clauses and applications use the call facts. Cutoffs are vacuous. All provisional references can point to the respective completed entries by the equality checks.

For the induction step the rules use only facts at **smaller** indices.

* For a closure call with concrete operator t, an observed result must first expose the lambda in h steps and contract it. The body is therefore tested with budget $k-h-1$. The captured entries and argument qualify at this smaller index, so the recorded body evaluation applies. Its conclusion gives the desired value at index k on the original application, since all the same leading steps are compulsory for either observation.
* A call to an operator labeled B cannot reach weak head below k. An operator labeled D stays rigid if reached, and a full observation of the application would include a full observation of the operator costing no more. For an N operator a full observation must pay at least one for the rigid head, leaving the argument strictly less than $k-1$ whenever the whole costs less than k. Thus a quote proof for the argument at $k-1$ suffices for D. With T there is no obligation.
* Quoting B or D follows immediately. For a closure f suppose a concrete realizer t could be fully read below k. It must expose a lambda. With fresh z the full readout of $t\,z$ costs exactly one less than that of t. The closure call and subsequent quote at $k-1$ exclude this, since z realizes N. The zero cases make no claim.

This proves the induction. In particular the guarded rules require no assumption that the dependency graph is acyclic. A checked root bit of one excludes every finite readout.

## Evidence and limits

In the 46-bit example the repeated application first appears at a live depth of 733 (zero based), and reappears after 4,069 distinct key entries at depth 936. The machine continues to 4,801 entries. Its single promise is discharged and the root claim holds. For 49-bit row 1021 the strict rule stops at 3,436 entries with live depths 109 and 255.

The four strict wins at 49 bits are 1021, 1063, 1210 and 1287. Twelve further sources at that width use the guarded rule. At this budget the method gives no verdict on power hits 1235 and 1871. [A larger search](212-power.md) settles 1235. The latter is also [Church Growth wrapper 14](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/434-shifts.md). No weak-head conclusions are transferred from the negative root judgments.

From the repository root run

~~~sh
python3 -BO eager_cycles.py > /tmp/eager.csv
cmp /tmp/eager.csv results/runtime49/eager.csv
~~~

This runs small regression cases including erasure, then scans the 19 and 688 sources with budgets of 20,000 distinct entries and a depth cutoff after 2,000. The CSV gives the depth at repetition and cycle length in strict mode, and the peak active depth and number of distinct promises in guarded mode. Reproduction checks the search. Soundness of the rules is a handwritten argument.
