# Two probes beat any fixed call history

The [independent matrix](87-reach.md) suggested two different relationships. Every success of the single-probe interpreter was also a success of context-insensitive flow. Yet one fixed **two-probe** table kept succeeding where flow failed. Both effects have structural explanations.

Use closed untyped lambda terms and weak head, call by name. One step contracts the leftmost head redex. An unapplied lambda halts. We compare proofs on the original syntax, without preprocessing. A positive abstract result permits a return and gives no verdict on actual halting.

## Every one-probe proof transfers to flow

Use [the counter characterization](78-single-probe.md). Fix a successful integer d ≥ 1. Give each syntax occurrence its counter C. Variables cost d. A lambda costs one plus its body's cost. An application with operator cost zero costs zero. Otherwise the operand must cost at most d and the operator must be finite, in which case subtract one from its cost. Everything else costs infinity.

Consider [flow](../flow.py) at any finite history depth, with ordinary addresses or variable forwarding. Analysis propagates possible lambda closures between expression sites and argument addresses. A call activates the actual argument and the lambda body. Argument values flow into the parameter address, and body values into the result site. The operator is activated even when it has no possible value.

**Claim.** If the root costs zero, saturation proves divergence. In particular depth zero suffices.

Maintain these invariants during propagation.

* Every activated expression site has finite cost, calculated on its syntax alone.
* Every closure reaching an expression site has lambda cost at most the site's cost.
* Every closure reaching an argument address has lambda cost at most d.

The root is finite. A lambda supplies itself. Reading an address respects the bound for a variable. Activating an operator preserves finiteness. Now suppose a lambda actually reaches an operator site of cost c. Lambda costs are positive, so c ≥ 1. The application is finite, hence its operand costs at most d. The arriving lambda's body costs at most c−1, exactly the bound at the result site. These are precisely the two inclusions introduced by a call. Even if several calls share an address, every value sent there respects the **same** bound d. Forwarding a variable preserves it too. This proves the invariants by induction over generated facts, including propagation on old edges.

No lambda can reach the zero-cost root. For a finite term and fixed depth the address, environment and site sets are finite. The worklist therefore saturates and [the closure checker](../check_flow.py) accepts. This implication concerns unbounded work. In the matrix twelve one-probe wins beat depth one at 2,000 work units. All twelve transferred at 60,000.

The converse already fails for I (D D), where I = λx.x and D = λx.x x. The identity costs d+1, so the root cannot cost zero. At depth zero the identity gets its argument from D D. Only the right D can reach the duplicators' parameters, producing further demands for the same application and no value for D D. Thus the root has no return.

## A counterexample at every depth

Let composition of syntax below use a fresh z at each level. Each displayed closed subterm is ordinary syntax, with distinct occurrences. Application associates to the left.

    I = λx.x                  D = λx.x x
    H₀ = D                    Hₙ₊₁ = λz.Hₙ (I z)
    Tₙ = (λh.h I (h D) (h D)) Hₙ

The BLC size is 48 + 12n. Operationally Hₙ X is β-convertible to X X. Hence Hₙ I acts as the identity while Hₙ D exposes the divergent self-application. Here is a single proof of divergence for every n, with the exact same table from the matrix.

| operator / argument | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 2 | 4 | 4 |
| 2 | 1 | 1 | 2 | 4 | 4 |
| 3 | 2 | 2 | 2 | 4 | 4 |
| 4 | 4 | 4 | 4 | 4 | 4 |

For clarity, variables use their assigned label. Application uses the table. A lambda takes the least positive row bounding all body results pointwise. Both axes are monotone, so body labels are monotone in each free variable by structural induction. The rows are constant on columns 0–1, and every positive row gives top on 3–4. Only columns **1 and 2** need testing. Substitution agrees with environment extension by induction. Thus head contraction cannot increase a closed term's label, including under further applications. A root label of zero excludes an eventual lambda.

I has label 2, D has label 1. At probes 1 and 2, I z has values 1 and 2. Thus if Hₙ has label 1 the next body gives 0 and 2, so Hₙ₊₁ again has label 1. For the outer binder we get

| h | h I | h D | h I (h D) | h I (h D) (h D) |
|---|---:|---:|---:|---:|
| 1 | 2 | 0 | 1 | 0 |
| 2 | 2 | 1 | 1 | 0 |

Its label is 1, giving root label 1 applied to 1, hence zero.

## Where the return comes from

**Claim.** For every n ≥ k ≥ 0, depth-k flow in modes 0 and 1 admits a spurious lambda at the root of Tₙ. Raising the work budget cannot fix this.

In these modes a formal parameter is addressed by the callee lambda occurrence and the most recent k application sites, including the current call. Mode 1 forwards a syntactic variable operand to its existing address. The operands I, D and I z on the path into H₀ are applications or lambdas, so that exception does not change the final parameter address.

Call the I in h I the distinguished identity. That first call reaches the unique H₀ inside Hₙ. Each wrapper forwards the distinguished identity through I z, so it reaches the parameter of H₀. The body x x can therefore call the distinguished identity on itself and return it. In particular h I can return that identity. This activates the first h D as its operand.

Inside this second invocation the path into H₀ traverses the same n internal application sites. The branch distinguishing h I from h D has fallen outside the last k sites. Even for n = k = 0 the parameter address is shared. The enclosing captured environments may differ, but the parameter address of H₀ is identical. Both x occurrences can therefore receive the distinguished identity again. The first h D can return it abstractly. The first outer application can now return the identity, activating the second h D. The identical argument gives a possible identity all the way to the root. This is a finite derivation using only required flow inclusions.

Consequently **one two-probe table escapes every fixed depth**, with a different witness allowed at each depth. Conversely [note 81](81-five-at-25.md) excludes every finite monotone chain on the 25-bit term A E with A = λx.x (λz.x), E = λx.x x x. Ordinary depth-zero flow accepts that term in 25 work units. The two methods are incomparable. In particular the jump from one probe to two changes what can be simulated by this family of flow analyses.

## Checks and boundaries

Run `python3 -m unittest test_reach`. The [test](../test_reach.py) checks n from 0 to 6, all k ≤ n and both modes, using all five columns for the table. In these examples k = n+1 also recovers the flow proof. The latter is a finite observation. We have not proved that a single term escapes every depth. A simplifier can remove the identity wrappers, and other allocation policies may keep different information. The separation applies to the two stated algorithms at the root.
