# 6 · Finite application models and the probe hierarchy

[Guide](README.md) · [One-probe search](../../single_probe.py) · [Order solver and interpreter](../../probe_order.py) · [Paper](../../paper/finite-chains.md)

**Question.** Can we assign a closed term a value that excludes any weak-head return? More unusually, can we decide whether *any* model in an infinite family would succeed? For a fixed number of binder probes, we can.

## The finite interpreter

Choose a chain 0 through T, where T is the greatest element. An application table A must be monotone in both arguments, with A(0,x)=0 and A(T,x)=T. Store the operator on the row axis. Interpret an expression in an environment of labels.

* A variable reads its label.
* An application evaluates its operator f. For f equal to 0 or T, return f immediately. Otherwise return A(f, argument label).
* A lambda denotes the least positive f with B(x) ≤ A(f,x) for every argument x, where B evaluates the body after extending the environment with x.

Such an f exists because T works. In a finite concrete evaluation, assign a suspended operand the label of its expression in its captured environment. Induct on the return derivation. For application the returned operator closure has label at most the initial operator label. The lambda inequality bounds the instantiated body. Monotonicity carries that bound through the application. Every returned lambda is positive. **A zero root proves divergence.** A positive root gives no verdict.

Body interpretation is monotone in the free labels by structural induction, including the least-row rule. For each positive row record the last column of each constant run below T. The union gives the probes. Testing the body at each such endpoint suffices for its whole run. The positive rows beyond the last probe are all T. During interpretation start f at 1 and raise it until each successive probed inequality holds. Increasing f preserves earlier checks.

## One probe becomes a counter

When there is only one probe c, each positive row is r(f) through c and T above it. Define the rank of a label as the number of iterations of r to reach 0, or infinity if none. The useful case has d = rank(c) finite and positive. Monotonicity makes ranks monotone. Finite ranks cannot revisit a positive label before reaching zero.

    C(variable) = d
    C(λx.B)     = C(B)+1
    C(M N)      = 0           if C(M)=0
                = C(M)−1      if C(M) is positive finite and C(N)≤d
                = infinity    otherwise

Inductively a finite table rank bounds the counter above. In particular a finite nonzero operator can yield a finite output only with an operand through c, unless the operator has already given zero. For a lambda, the bounding row takes one rank step toward a bound on the body. Conversely, for a successful counter with peak P, take labels 0 through P plus top. Use c=d and r(f)=f−1 on intermediate rows, fixing 0 and top. This realizes every demanded counter value. [The rank proof](../78-single-probe.md) includes the degenerate cases and the minimum-label argument.

### Compute every d together

Follow operators and lambda bodies to the leftmost variable. With a applications and l lambdas along the path, the root costs at least d+l−a. Only 1 through a−l can work.

Store a bit mask of finite d and the common expression max(d+s,m) on those bits. Variables start with (s,m)=(0,0). A lambda increments both. At an application identify the operator's zero bits by m=0 and d≤−s. Keep these regardless of the operand. On the remaining finite bits, the operand with parameters (u,v) must be finite, u≤0 and d≥v. Intersect accordingly. The output pair is (s−1,max(0,m−1)). The zero mask at the root is the complete spectrum.

The solver returns the least set bit's d, with bit zero representing d=1. Replay uses a scalar counter and records its peak. A success with peak P needs P+2 labels for that d. Compare two successful runs with d smaller than e. At every node both reach, max(d+s,m) ≤ max(e+s,m). Every positive operator requiring a right child at d therefore requires it at e too. By descent from the root, all visits at d occur at e, so the least successful d minimizes the peak. A rejected d does not eliminate larger d.

## Several probes become an order problem

Fix k positive. Reserve k strictly increasing names for the probes, then unroll the interpreter symbolically. A variable refers to its probe name. An application creates a node with two children. A lambda creates a node with k children, one body interpretation per probe. Intern identical nodes and trim unused environment tails. Write N for the number of distinct non-variable nodes.

Assign integer ranks to the names, allowing ties except between probes. Include distinct endpoints 0 and T. Require zero at the root and positivity at each lambda. For an application with operator f, operand x and result y, require

    f = T                     implies y = T
    f > 0 and x > p[k]        implies y = T
    g ≤ f and x > p[j−1]      implies b[j] ≤ y

The last constraint ranges over **every** lambda node g with body results b and all j from 1 through k. Drop the x test for j=1. A later column must cover all earlier intervals. These conditions follow from any witness. Compressing the occupied ranks preserves all comparisons. Consequently **N+k+2 labels suffice**, even when the question allows arbitrarily many.

Why can we ask for exactly k names when a table uses fewer probes? Add redundant endpoints inside runs or above the last run. If the chain itself has too few labels, embed it into a larger chain preserving both endpoints. Round each input up to an embedded label, perform the old operation and embed the result. For old environments, evaluation can only decrease. At a lambda each new argument is bounded by the next embedded argument where the old row already suffices. This also justifies binary search on label count.

For the converse, put the maximum of zero and all b[j] with g≤f and j≤i in row f of interval i. Restore the two constant rows and fill the unused upper columns with T for positive rows. This monotone table bounds the actual least interpretation by the annotations. A structural induction uses the application constraints and the fact that each annotated lambda row is admissible. The root is therefore zero.

The solver uses Z3 integer difference logic, then compresses ranks and reconstructs columns. Binary search can minimize labels. A requested size below k uses only as many distinct probe names as fit. The verifier expands the submitted columns, checks both axes and endpoints, recomputes the canonical run ends and interprets the original term. It needs no SMT solver. A timeout is inconclusive. An unsatisfiable order instance at the full bound excludes only this probe budget.

## Why these distinctions matter

On the [68-term panel](../80-probes.md), 67 required exactly two probes and one required three. A fast path compiles six selected two-probe tables. A separate exhaustive small-table routine represents all tables of one size by bits and intersects operation masks with child-result masks. Neither shortcut by itself gives the unbounded-label theorem.

```python
import blc, single_probe as one, probe_order as many

t = blc.parse("010001010110101010000000010101101011010")
assert one.spectrum(t) == 0b100 and one.minimum_labels(t) == 5
D = ((0, 0),)
p = many.quick((D, D))
assert many.validate((D, D), p)
```

For the optional synthesis path install `z3-solver` and run `python3 probe_order.py 010001101000011010 --probes 2`. Every one-probe success transfers to unbounded-work [flow](04-flow.md), yet a single two-probe table escapes every fixed history depth on a suitable family. [The separation proof](../88-flow-separation.md) explains why.

To drop the probe budget on two syntactic fragments, continue to [finite-chain cutoffs](15-cutoffs.md).
