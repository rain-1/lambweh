# Which suspended arguments can a proof ignore?

*Lambweh note 138 · A demand-driven version of [control flow](provers/04-flow.md)*

    010001010101101010101000011000000111100111010

This 45-bit term is $(\lambda x.x\,x\,x\,x\,x)\,F$ where $F=\lambda x.x\,(\lambda y z.x\,(y\,z))$. It diverges before returning a lambda. A proof with 2,054 active cells uses policy 24. The [first line of the ledger](../results/thin/lazy45.txt) and the regression below reproduce the claim. The proof does not depend on observing any repeated concrete term.

## An abstract address can stay asleep

In ordinary call-by-name evaluation an application suspends its operand with its environment. A variable read forces that suspension. We can make the same distinction in a **proof** of divergence. A slot with no demands needs no possible values computed. Once any variable reads the slot, every operand that could have supplied it must be covered, including earlier ones.

For example, $(\lambda x.\lambda y.y)\,\Omega$ ignores the operand completely. We cannot use the empty result set of $\Omega$ to disprove success of this application. In $(\lambda x.x)\,\Omega$ the variable requires the slot. There an empty set for the demanded slot can propagate all the way to the root.

The closed weak-head question asks for the first lambda. The full question asks for a β-normal form, including beneath lambdas. Inside the full evaluator, a rigid variable never becomes a lambda. An application with rigid head can succeed only when its operands normalize. Accordingly a head result in this auxiliary evaluator is a lambda closure or a rigid spine **with normal arguments**. This eager check of rigid operands is safe because once that spine is required as operator, no enclosing application can erase those operands. At a closed weak-head root there are no rigid variables.

## The finite obligations

Number syntax nodes in postorder. A site is a node and a nearest-binder-first vector of addresses. Each active site or active address has a set $S$ of possible finite head results. A positive result is a lambda site, capturing its environment. Zero represents a completed rigid spine. Address zero is reserved for a fresh rigid variable and has set $\{0\}$. Distinct rigid names may share this marker. Each site also has two flags, *needed* for a full question and *normal* for a possible finite success of that question.

The [Python checker](../lazy_flow.py) reconstructs the syntax. For each of the following references to a site it requires that site to exist. An address not in the store is inactive.

1. For a variable, the selected address must be active with its set included in the variable's set. A lambda site must contain itself.
2. For an application $P\,Q$ require the operator site in the current environment. For every lambda in the operator's set, choose an address $a$ according to the proof. If $Q$ is a variable we may alias its existing address. Otherwise, or if we choose a new binding, require $a\ne0$. When that address is active require the operand site and $S(Q)\subseteq S(a)$. When inactive there is **no** operand obligation. Require the lambda body in the captured environment extended with $a$ and include its set in the application's set.
3. For a zero result of the operator, require full mode, mark the operand needed, and include zero in the application if the operand is normal.
4. At any needed site, zero implies normal. For each possible lambda require its body with address zero prepended to the captured environment to be needed. Normality of that body implies normality of the site.

For head divergence require an empty set at the closed root. For full divergence wrap the reduced goal in one lambda to bind any rigid variable, then require a needed root without the normal flag. Missing obligations reject the proof.

## Why this excludes finite success

Relate a concrete environment to an abstract one pointwise. A rigid parameter is represented by zero. A suspended operand may be represented by an inactive address without further conditions. For an active address require a site for its code in a related environment with values included in that address. Variable suspensions can instead follow their existing binding directly. This description is well founded on finite captured environments. Aliasing a variable is just removal of a lookup step.

Induct simultaneously on finite head and full-success derivations starting at represented sites. A successful head result is represented in the site's set, with related captured environments for lambdas. A successful full request at a needed site implies its normal flag.

* Reading a variable invokes the hypothesis for its suspension, or returns the rigid marker. The read obligation rules out an inactive address.
* Returning a lambda uses the self-membership check. On application the operator hypothesis supplies a particular lambda site or zero. In the lambda case the binding obligation establishes a related extended environment, even if the argument will never be forced. Apply induction to the body and use the checked inclusion. In the rigid case successful readback of the operand supplies its normal flag.
* Full success first gives a represented head value. For a lambda, induction on readback of the opened body supplies the required normal flag. The rigid case is direct.

A hypothetical finite success thus contradicts the root test. The argument needs neither least sets nor exact abstract addresses. In particular the checker need not trust the address heuristic or the order in which the search discovered dependencies.

## Finding a certificate

[The C++ search](../sweep_flow.cc) adds pending inclusions at each suspended address. Its first read activates all old inclusions, and later suppliers to an active address connect immediately. An event queue propagates site openings, values, needs and normal flags. Calls connect the body result to the corresponding application. No fixed prefix of the pending argument stack is required.

For policy $10p+d$, record the suspended operand site and its environment projected to $d-1$ levels. Depth zero forgets the environment. A positive projection retains the vector, replacing each nonrigid address by its label and its own captured environment projected one level less. Odd $p$ includes the receiving lambda's site in the label. For $p<2$ forward variables to their existing addresses. Thus policy 24 keeps four levels including the operand and allocates even for variables.

We first try `4 6 3 8 15 24 13` with 13,000 queued events per attempt. A later pass tries `5 7 9 25 26 34 2 12 4 6 8` with 45,000 events. The cell and environment caps are 16,384 and 65,536 including the reserved entries. All cutoffs are inconclusive. The C++ implementation checks the final sets again, then [emits](../lazy_flow.cc) active cells and binding choices. Python checks the resulting constraints independently. We store a recipe for regeneration, including the number of active cells.

The two passes produced 6,790 and 1,265 distinct successful goal recipes respectively in the [ordered experiment](137-thin.md). This comparison changes both the selected problems and the policies. It does not isolate a speedup due to suspension alone.

    python3 -m unittest test_thin.Lazy
    ./replay_thin.sh
