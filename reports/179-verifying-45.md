# Verifying one more bit

**Follow-up.** [The final eight proofs](180-eight.md) reduced this intermediate list to [three 45-bit exceptions](../VERIFICATION.md#45-bits).

*Lambweh note 179 · [Classifier](../formal/census/All45.lean) · [Replay](../formal/census/README.md#extending-the-replay-to-45-bits) · [Exact exceptions and research status](../results/formal/45/frontier.csv)*

**Lean checks a full normalization classifier for exactly 45 bits with 11 explicit exceptions.** The independent arithmetic count is 2,933,097,201 closed inputs, hence 2,933,097,190 answers. Through 45 bits the classifier has 12 exceptions, including [the old 44-bit problem](73-holdout44.md). Of the 11 at 45, eight have exploratory answers and three remain open in both arms.

This is a statement about existence of a finite β-reduction to a term with no redex anywhere, including under lambdas. We use de Bruijn BLC, with two bits for application or lambda and $i+2$ bits for variable $i$. There is no η rule. A negative answer rules out **every** β-normal form. A positive answer need not imply strong normalization. We did not compute the largest normal-form size or a census of weak-head behavior.

## The exact claim

For a string `s`, `Scan.Next.classify45 s` returns an optional Boolean. The following theorems have different jobs.

* `sound45` says every answer is for a closed term of at most 45 bits whose encoding is exactly `s`. The answer is true if and only if that term has a full normal form. It uses only ordinary Lean axioms.
* `exceptions` identifies exactly where the classifier returns `none` on closed terms through 45. `exact45` restricts to length 45. Here the [finite checks](../results/formal/45/axioms.txt) use compiled evaluation via `native_decide`. These theorems trust the compiler, linked code and runtime for 45 inherited decisions, 23 new length checks and one small final check.
* `panel_included` checks that the [three old holdouts](../results/reconcile45/full45.csv) occur in this list. [Frontier.lean](../formal/census/Frontier.lean) independently checks their exact weak-head times by kernel reduction.

The exception list describes this classifier. It is neither an impossibility theorem about the programs nor the result of treating a timeout as divergence. A malformed, open or oversized input can also receive `none`.

## Why old evidence still works

The key quantity is $c(t)=|t|+2d(t)$ where $d(t)$ is the least number of outer lambdas needed to close $t$. Write $k(t)$ for the bits of that minimum closure. Then $|k(t)|=c(t)$. A lambda has a normal form precisely when its body does. Thus one proof at the minimum closure answers a question about the open body.

Recall [the 44-bit induction](175-verifying-44.md). Take any strictly size-decreasing β-contraction found by the simplifier. Confluence makes this safe in both directions. Open an abstraction. Return true for a variable. Split a rigid application, which has a variable head, into two necessary subquestions. The irreducible search obligations left by those rules are applications with a head redex and no strictly shrinking redex anywhere. We call them cores. Only cores use the external proof database.

[Delta.lean](../formal/census/Delta.lean) reuses the old coverage proof whenever $c(t)<45$. Otherwise the budget forces $c(t)=45$, so the raw size $n=|t|$ must be odd. For each odd length the old generator visits the terms affordable at the new depth. The callback skips those already covered at 44. A successful Boolean fold implies pointwise coverage by the generator completeness theorem. This checks the extension without assuming a saved search list was exhaustive.

A second issue is propagation of exceptions. The induction hypothesis at each recursive call needs both $t\ne M$ for the 44-bit mystery and $k(t)$ outside the new deferred set. Three cases suffice.

1. Shrinking strictly decreases $c$ since it reduces raw size and never increases the free-index bound. The result cannot be $M$ by [the exact 50-bit predecessor bound](177-inverse.md).
2. In a rigid application each child costs at least four bits less than the parent, including the lost application node. Neither frontier can be reached.
3. Opening a lambda reduces raw size by two. This already rules out a 44-bit body. If the body is closed the closure budget drops too. Otherwise the least closing depth increases by exactly one, so the minimum closed **bitstring stays identical**. Even many successive openings cannot smuggle an unlisted source into the deferred set.

The induction decreases raw size even in that last equality case. At a closed input the minimum closure is the input itself. This is what lets us state the final result directly about programs.

## Measurement on kbld.uk

| New core obligations | Count |
|---|---:|
| Short checked normalization | 23,115,311 |
| Longer checked normalization | 110,173 |
| Positive proof packets | 7,038 |
| Negative proof packets | 1,217,467 |
| Individual kernel divergence proofs | 5 |
| Explicit exceptions | 11 |
| **Total** | **24,450,005** |

These are [core counts](../results/formal/45/inventory.csv). A core can occur in many closed programs. The table cannot be used as a distribution of verdicts across 2.93 billion sources. The numbers are computed independently of the theorem by [inventory45.py](../formal/census/inventory45.py), using the disjoint-constructor recurrence in [note 175](175-verifying-44.md). The new counts subtract old visits at each odd size, then split the 1,334,694 short-check failures by evidence. The 45-bit archive adds about 9.5 MiB compressed.

The main pass [deferred 21 strings](../results/formal/45/deferred.bits). All have raw core length 45. The [small second layer](../formal/census/Supplement.lean) is useful for proof development. It checks every deferred source, checks that the declared remainder is exactly the set without answers there, and rejects extraneous or invalid entries. A new individual proof can change this small check without rerunning the large folds.

Three of the 21 had a normalization verdict from the search and no corresponding certificate line, even in a deeper search. [Direct normal-order paths](../formal/census/trace45.py) supplied proofs of 441, 42 and 923 steps, in their order among the three. Counting certificate **keys** caught the omissions. The [final batch](../results/formal/45/final.certs) also includes a marking-table divergence after three operator contractions and a control-flow divergence with forwarding disabled. These five packets and the five individual theorems below account for ten of the 21.

## Five kernel arguments

Each proof exhibits a contradiction to finite head evaluation. The common facts from Limb's `Height` are that a full normal form implies finite head cost, a genuine head contraction lowers that cost, arbitrary compatible contractions cannot increase it, and projecting to the operator cannot increase it. Each proof includes the program syntax. `Scan.Next.special` checks equality with the tree decoded from the listed bits. The mathematical families in the earlier notes can be larger than these particular Lean instantiations.

| Deferred row | Old idea | What Lean checks here |
|---|---|---|
| 1 | [Two counters](178-two-counters.md) | [Swap](../formal/census/Swap.lean) reaches two stacks of swaps and preserves $0<a<b$ under $(a,b)\mapsto(b-a,b+1)$. |
| 6 | [Path prices](119-delays.md) | [Delays](../formal/census/Delays.lean) proves any finite return yields a value of no greater grade. Every value has positive grade while the initial self-application has grade zero. |
| 7 | [Translated stack](24-forwarding.md) | [Forward](../formal/census/Forward.lean) removes two layers from a recurring prefix before advancing one layer at the outer call. |
| 8 | [Two kinds of argument](120-bridge.md) | [Kinds](../formal/census/Kinds.lean) charges for an extra wrapper and handles its diagonal by a separate closure. |
| 11 | [Parity](115-forwarding.md) | [Parity](../formal/census/Parity.lean) shows the action of a short projection test toggles, and the derived call stabilizes after two iterations. |

One instructive mistake occurred in row 7. The actual term passes the second projection $Q=\lambda x\,y.y$. My first translation passed $I=\lambda x.x$. The abstract calculation only needed $Q\,Q\,u\to^*u$, which also works with $I$. That proof checked but the binary-source equality failed. The saved version proves the claim with $Q$ and passes the equality check.

For row 11 let $F\,x=x(Hx)$, $H\,x\,y=y(Kx)(x\,y\,Q)$, $Kx=\lambda z.x$ with fresh $z$, and $U_n=H^nF$. The expression $U_n Q$ alternates between $I$ and $Q$, beginning with $I$. For $P(j,k)=U_j(KU_k)$ the base reduces to $U_k$ and the next value reduces to $U_k(P(j,k)Q)$. At $j=2$ this reaches a fixed answer under that update, namely $H I$ at $k=0$, $U_{k-1}$ for odd $k$, and $I$ for positive even $k$. Each answer forwards its input with some suffix. Consequently $U_{k+1}U_j$ forces $U_k U_j$ for $j\ge2$. The head step $F U_i\to U_i U_{i+1}$ now forces $F U_{i+1}$ at strictly lower cost for every positive $i$, an impossibility. This proof includes erasure.

## The exact remaining work

Rows here refer to [the final 11](../results/formal/45/frontier.bits), **not** to the earlier 21. The [CSV](../results/formal/45/frontier.csv) records both research arms for each bitstring.

| Final rows | Exploratory result | Proof to transfer |
|---|---|---|
| 1, 3, 9 | Open | They reach weak head in 26, 217 and 16 steps respectively. [No full verdict](../results/reconcile45/full45.csv) in note 172. |
| 2 | No normal form | [The binomial fan](107-infinite-fan.md) |
| 4 | No normal form | [Bottom calls](100-call-table.md) with one provisional nonreturn |
| 5, 6 | Normalize | [Rigid cuts in composition words](125-rigid-cuts.md) |
| 7 | No normal form | [Doubly indexed forwarding interval](115-forwarding.md) |
| 8 | No normal form | [Last-letter recurrence](126-last-letter.md) |
| 10 | No normal form | [Nonerasing call cycle](101-neighbours.md) |
| 11 | No normal form | [Return bounds](121-returns.md) at depth three |

There is a useful comparison with the [14 unresolved sources in the pinned Limb snapshot](https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/data/frontiers/blc45_open.txt). The intersection with this formal frontier has ten entries. Four of those 14 now have proofs here, from [the depth-five control-flow check](../extended_ctl/limb.patch) of note 169, path prices, argument kinds and parity. Conversely, final row 11 is absent from that snapshot. The earlier [Limb experiment](https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/docs/FRONTIER_44_46.md) started from 61 selected problems. Absence from that list supplies no Lean proof for row 11.

I would target the finite call proofs next. Row 11 has 222 abstract calls, of which 146 have empty result sets. Row 10 has a cycle among concrete calls. In both, a reusable theorem can use the nonerasing property to justify inspecting operands. Row 4 needs a separate weak-head argument because an unused operand may diverge. [Note 100](100-call-table.md) gives the counterexample to treating every call cycle as fatal.

For reproduction, use the [archived inputs](../results/formal/45/packets.tar.gz), [pinned source instructions and negative controls](../formal/census/README.md#extending-the-replay-to-45-bits). No earlier open list or external interpretation of a timeout enters the coverage proof.
