# 5 · CTL and the missing stack frames

[Guide](README.md) · [Search](../../ctl.py) · [Independent validator](../../check_ctl.py) · [Comparison with mxdys](../35-ctl.md)

**Question.** How can one keep only the top frame of a potentially unbounded argument stack and still prove divergence? Keep a relation recording every possible predecessor of that visible stack. When returning, follow them all.

The implementation is inspired by mxdys' bounded-stack analysis. In an experiment on 24 residual 43-bit programs that all reach lambdas, Lambweh's version proved absence of full normal forms for 18. It also led the [full specialist panel](../87-reach.md) with 22 wins.

## The machine to approximate

A state is (occurrence, environment, mode, stack). A frame stores the unevaluated operand occurrence, its environment and the mode to resume. Stack top is first. A weak request wants a head value. A full request follows every required part of the output. Close a full goal with a free variable under a wrapper binder.

* **Application.** Push its operand frame. Enter the operator weakly.
* **Weak lambda.** Return the body and captured environment. With a waiting frame, bind its operand as the new nearest argument and run the body in the frame's mode.
* **Full lambda.** Enter the body in full mode, prepending a fresh rigid binding. This lambda is already part of the output.
* **Variable.** Follow its suspended operand in the operand's own environment with current mode and stack. A rigid binding returns a neutral signal instead.
* **Neutral return.** The next operand belongs to a rigid spine. Check that operand in full mode and continue with the rest of the stack.

A weak lambda or neutral return with no waiting frame is a possible final result. Encountering one defeats the attempted negative proof.

The mode matters even when the visible stack is identical. In the full computation of z (λx.x) Ω, z is rigid and Ω waits while the first operand is inspected. The full lambda opens its body with x rigid. It cannot consume Ω, which is a sibling. After finishing x the machine must inspect Ω. With a weak lambda in operator position the top frame would instead be its own argument.

## Two finite projections

Choose positive bounds k for stack length and d for environment depth. Intern the empty environment first. A binding records the operand occurrence and the projection of its actual environment to depth d−1. Projection keeps empty environments, cuts a nonempty one at depth zero to marker −1 and recursively projects children otherwise. A rigid binding has its own marker. Optional variable forwarding copies a variable's old binding verbatim.

Keep a queue of reachable states, with a set to suppress duplicates. Two pairs of indexed relations restore the alternatives lost by truncation.

| Key | Store on one side | Store on the other | Pairwise obligation |
|---|---|---|---|
| Visible pushed stack s | Every prior stack before a push producing s | Every value returned at s | Resume each value on each prior stack |
| Projected binding b | Every actual environment used to install b | Every read's mode and stack | Enter b's operand under every such environment |

At a push record the **whole prior abstract stack** before discarding frames. At an ordinary binding record the actual abstract environment before projecting. For a forwarded variable the original installation already supplied its link. Each time either side grows, join the new entry with all old entries on the other side. A single forward pass would lose a return discovered before a later predecessor.

For k = 1 suppose pushes from two different tails both produce [a]. A later lambda at [a] must be resumed twice. Forgetting either obligation can hide a terminating path.

## What the proof actually contains

The certificate carries the input encoding, mode, bounds, forwarding bit, topologically ordered environment rows and reachable states. It does not have to supply predecessor relations. The validator rebuilds them.

1. Reject invalid IDs, inconsistent projections, duplicate rows or states, and a missing initial state. A cut marker cannot stand for an actual frame environment.
2. Scan all states for compulsory push, lambda and variable consequences. Collect predecessor links, returns and reads. Reject an empty-stack return.
3. Reconstruct every return/predecessor combination. Require its successor in the supplied set. Reconstruct the binding installations they imply.
4. Join reads to every recovered installation. Require nonempty support and every corresponding successor.

Induct along a hypothetical finite success. A concrete push leaves the link needed to represent its eventual pop. Every concrete binding read has its installation link. All direct successors and every required joined successor remain represented. A positive stack bound distinguishes empty from nonempty, so the final return would violate step 2.

## The cost of precision

`discover` uses one frame. It first tries forwarding at depth four with 6,000 facts. It then tries depth three with and without forwarding, followed by depths four and six with forwarding, each with 100,000 facts. The engine allows bounds one through eight and caps state and environment sets separately. It allows up to 40 times the fact limit in reach attempts, counting duplicates. Any limit is inconclusive.

For the following term a deeper environment reduced the observed state count from 11,998 to 4,156. Extra precision can make the proof **smaller** by avoiding spurious joins.

```python
import blc, ctl, check_ctl

t = blc.parse("0100011010000101100000000111100110011101010")
assert blc.run(t).steps == 7
p = ctl.search(t, True, stack=1, depth=4, limit=100000, forward=True)
assert check_ctl.validate(t, True, p)
assert not check_ctl.validate(t, False, p)
print(len(p["states"]), len(p["envs"]))
```
