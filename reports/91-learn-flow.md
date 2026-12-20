# Learning a table from a failed proof

Consider the closed 46-bit term

```
0100011001100110100001100000011110011100111010
(λx. x (x (x x))) (λx. x (λy. λz. x (y (y z))))
```

It has no weak-head normal form. The most useful search trace is very short. At history depth one with variable forwarding, a one-colour flow analysis admits a possible lambda. It records 38 collisions. Two splits later the next flow run proves divergence.

This note explains how to turn such failures into constraints on *every* finite table, and how to construct new tables from the constraints. [The census](92-learn-results.md) measures the search. [The family theorem](93-power-flow.md) lets both exponents vary.

## What the colours mean

For weak head use deterministic call by name, stopping at the first exposed lambda. For full normalization ask for existence of a finite β-normal form, including under lambdas and in neutral arguments. Open full goals have at most one free variable, closed by a wrapper lambda during checking.

Choose a finite set with a marked element 0, any unary table L and any binary table A. Give each argument closure a colour by evaluating its **syntax** in the colours of its environment.

* A variable reads its entry.
* A lambda extends the environment with 0, colours the body and applies L.
* An application applies A to the two child colours.

Fresh rigid variables also have colour 0. No monotonicity or β-equation is required. Allocate an argument at the triple of the receiving lambda occurrence, the last k call sites and the colour. With forwarding, a variable argument simply keeps its old address. The syntax tables classify closures before evaluation. Any colour can contain a returning closure.

**Soundness.** Keep the may-flow rules of [note 89](89-model-flow.md). Every call must include all possible operand results at its chosen address and include the body results back at the caller. Variables read all values at their address. Every demanded lambda includes the closure at its site. Induction on a finite concrete evaluation maps each thunk to the address chosen at the matching abstract call. The same induction works for forwarding because the inclusion is still checked. For full normalization, the additional obligations follow the bodies of returned lambdas on fresh variables and the arguments of neutral heads, as in [note 11](11-census.md). Thus any finite successful derivation would force a root return or root normality fact. The final closure checks exclude that fact. This argument places no interpretive requirements on L or A.

In particular, assigning 0 to an operand proves nothing about termination. The **abstract interpretation is the combined flow analysis**. Only its allocation policy is learned.

## A failed proof rules out a class of tables

Fix the term, question, history length and forwarding convention. Replace colours by ground trees over the symbols Z, L and A. Use Z for the marker. At the first allocation of an address, give it the ground representative obtained by reading the argument syntax with the representatives of the current environment. All those addresses have already been created. Forwarding inherits a representative. A later allocation of the same address records the equation between the new tree and its first representative. Share identical subtrees. Ignore tautologies.

**Collision lemma.** Suppose a run derives a possible root result. Every table satisfying all its recorded equations also admits a possible root result at saturation.

**Proof.** Map each allocated address to the same receiver and history with the new colour of its representative. Map the fresh address to itself, environments componentwise and lambda closures by mapping their environments. On every recorded call the new operand colour agrees with the image address by its equation. This includes first allocations by definition. Forwarded variables commute with the map. All syntax occurrences and call histories are unchanged.

Now map the finite derivation of the root fact in order. A demand, closure, transfer, inclusion, quote or neutral implication has exactly the required mapped premises. Merging addresses can add facts. It cannot invalidate any of these positive inferences. Thus the image of the last inference gives the same kind of root result. The failed run can stop immediately when that result appears. ∎

Consequently a winning table must break **at least one** equation in each failed diagram. It need not break every equation. An empty diagram with a possible result rules out this entire allocation scheme at those fixed settings. A work limit gives no such conclusion. Neither kind of search failure proves concrete halting.

## Refinement without losing a distinction

Start with one colour. For a pair of different trees with the same colour, compare the input signatures of their root transitions, including arity. If equal, descend to two different corresponding children. Those children also have equal colours. The descent ends because the trees are finite. Eventually two different signatures have the same output. At least one signature is a genuine L or A cell.

Clone that cell's output c into a fresh colour d. Let π fix the old colours and send d to c. In the new table evaluate each transition on **projected inputs**. Return d for the chosen signature and the old output elsewhere. Keep Z fixed.

**Refinement lemma.** Projecting the new value of any ground tree gives its old value. This follows by induction from the definition of the transitions. The two conflicting nodes now have different colours, since their projected signatures differ. Every old distinction survives.

Thus each split increases the number of colours actually used on this finite diagram. Even if the difference is initially buried deep in an operand, after at most the number of nodes minus the initial image size, at least one equation must break. This bound concerns one nonempty diagram of nontrivial equations. A new run can generate new obligations. There is no global termination claim.

[The learner](../learn_flow.py) counts how often a conflicting cell occurs, splits a frequent cell and repeats until the diagram breaks. It also tests enumerated and seeded proposals against previously collected equations.

## Reading the learned rule

For the term above, the first split singles out lambdas. The second singles out applications whose two immediate children both lack the lambda colour. The final table is

```
L = [1,1,1]           A     0  1  2
                      0     2  0  2
                      1     0  0  0
                      2     2  0  2
```

Variables inherit their colours from the environment. The two input colours 0 and 2 have identical rows and columns. **The allocator can still distinguish them.** Merging them just because every enclosing constructor treats them alike would lose information precisely at the point where an operand becomes an address.

The checked run has 1,543 active evaluation sites, no possible root lambda and 7,241 worklist iterations. All 64 two-colour tables give possible returns for each of the four choices of history depth 0 or 1 and forwarding off or on. A single colour fails too. Three is the exact minimum for this syntax, table language and set of policies. A change to the syntax graph can change that minimum.

## Reproduction

```sh
python3 learn_flow.py 0100011001100110100001100000011110011100111010
python3 -m unittest test_learn_flow.Learned.test_synthesis test_learn_flow.Learned.test_projection
```

The test reconstructs the table and independently runs every smaller table. [Weak-head checker](../check_flow.py) · [Full checker](../nf_flow.py) · [Certificates](../results/learn_flow/proofs.json)
