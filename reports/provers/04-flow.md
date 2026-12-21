# 4 · Control flow as a divergence proof

[Guide](README.md) · [Head search](../../flow.py) · [Head checker](../../check_flow.py) · [Full search and checker](../../nf_flow.py)

[Demand-driven flow](../138-lazy-flow.md) extends this method with suspended operands, projected environments and a separate certificate checker.

**Question.** What if the machine keeps building new closures and no exact state repeats? Collect every lambda that *could* arrive at each program point in a finite abstraction. If even that enlarged computation cannot return, the concrete program cannot return.

The control-flow family proved 28,640 of the 31,200 distinct known head divergers in the [broad experiment](../87-reach.md). Of these, 8,795 escaped every other tested family. Simplification followed by depth-one forwarding alone proved 27,280.

## Represent the program

Number syntax **occurrences** in preorder. Two equal lambdas at different positions initially have different IDs. Fix a history bound k.

| Object | Representation |
|---|---|
| Expression site | (occurrence, environment, call history) |
| Environment | Tuple of addresses, nearest binder first |
| Closure | (lambda occurrence, captured environment) |
| Ordinary address | (receiving lambda occurrence, most recent k calls) |
| Values at a site or address | A set of possible closures |

Addresses deliberately merge calls. A closure may be returned to a caller that never constructed it concretely. This is safe because the analysis's only positive claim about execution is impossibility of a return.

## Saturate the obligations

Start by activating the root in the empty environment and empty history. Keep a set of active sites, value sets V, directed inclusion edges and callers waiting for operator values.

1. At a variable i, add the inclusion from its environment address to the site.
2. At a lambda, add its closure with the current environment to the site's values.
3. At an application M N, activate M and register this application as a caller. Process every operator closure already known and every later arrival.
4. For an arriving closure (L,e), prepend the application occurrence to the current history and truncate to k, giving h. Choose the address a for L's formal. Activate N in the caller's environment and history. Activate L's body in (a followed by e, h). Include the operand's values in V(a) and the body's values in the call result.

Whenever an edge is added, send all values the source already has. Whenever a value is added, send it over every old outgoing edge. The analogous two directions apply to registering a caller and learning an operator closure. Suppressing duplicate facts bounds the work. A clause with no operator value never requires a speculative return from its body.

Ordinary mode 0 uses the address in the table. Mode 1 forwards a syntactic variable operand to its existing binding. Mode 2 instead derives the nonvariable address history from the call and the first captured address's history. Mode 3 uses the call, leading history entries from captured and caller addresses and then the caller history. An empty address history contributes −1 to that list. These variants retain variable forwarding. The body call history itself still uses h.

## An example with no arriving value

Take I (D D), with I = λx.x and D = λx.x x. I needs the result of its operand. At D D the left D receives the right D. Its body calls the right D with that same closure as operand. The demand repeats at the right D's body. The argument addresses acquire a D, but no body produces a lambda result to start propagation back to I. At depth zero the resulting finite graph has an empty root set.

This is why a cycle of edges is harmless in this proof system. The argument needs a closed graph and absence of an answer. A cycle that also admits a lambda would fail.

## Extend the question under binders

The full engine adds a fresh address containing the neutral marker N, a set of sites required for readback, and a set of sites that may normalize. Start with the root demanded for readback. The survey closes the full goal under an extra lambda.

* If an operator may be neutral, demand a normal form for its operand. Only when that operand may normalize can N reach the application.
* To read back N, mark the site possibly normal.
* To read back a lambda, demand its body with the fresh address prepended to its captured environment and history (−1) truncated to k. Possible normality of that body permits normality at the original site.

Register implications both for already established facts and for future facts. The final test excludes root normality. On λx.Ω the root has a lambda, yet reading back that lambda requires the impossible result of Ω.

## Proof and failure modes

For fixed k, addresses range over finitely many occurrences and histories. Environments have bounded lexical length. All the indicated facts therefore range over finite sets. At saturation the checker revisits each active site, independently requiring its local inclusions, call transfers and applicable readback obligations.

Induct on a hypothetical finite concrete evaluation. Each binder maps its operand to the chosen address. The variable inclusion delivers any actual forced result. The operator's concrete lambda is among the possible closures by induction, so the corresponding body call is present and delivers its result. For full normalization extend the induction over the finite readback tree. Thus a real success must appear at the root.

A possible answer is inconclusive, and so is a work cap. They suggest different next steps. A larger budget can complete a partial saturation. A spurious root result persists under more work and suggests a different partition, such as [learned operand colours](07-colours.md).

```python
import flow, nf_flow

I, D = (0,), ((0, 0),)
t = (I, (D, D))
info = {}
assert flow.analyze(t, diagnostic=info) and info["status"] == "proved"
assert flow.analyze((t,), diagnostic=info) is None and info["status"] == "possible"
assert nf_flow.analyze((t,), 0)
assert flow.analyze(t, budget=1, diagnostic=info) is None and info["status"] == "budget"
```

The serialized survey result stores a recipe including history and mode. Replaying reconstructs the obligations and runs the closure check. [CTL](05-bounded-stack.md) stores a different, explicit invariant.

[Return sets](23-returns.md) use a different key for an application. They retain tuples of captured argument tags and explicitly distinguish an unforced operand from a rigid return.
