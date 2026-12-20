# 11 · Finding a loop that survives a growing stack

[Guide](README.md) · [Family recognition](../../turn_trees.py) · [Driver](../../turn_period.py) · [C++ checker](../../turn_period.cc) · [Proof packet](../../results/advance44.json)

**Result.** Two 44-bit programs reach weak head. Neither has a full normal form. For one of them the recurring part takes 32,297,348 transitions and adds 4,850,840 frames **each time**. The prover recognizes the entrance to this enormous loop with a pattern of 240 stored nodes.

## Why we may choose a reduction path

First test every lambda in the input for a use of its parameter. This λI property survives substitution. In this fragment, existence of a normal form implies all reductions terminate.

Here is the key expansion argument. Suppose the contractum M[x := N] followed by operands is strongly normalizing. Induct on its maximum reduction length, finite by finite branching. Any step inside M or a trailing operand induces at least one step in the contractum. A step inside N can be made in **every** substituted copy, and there is at least one. Each such choice therefore leaves a shorter contractum for induction. Contracting the head redex directly is already safe. This proves strong normalization before the contraction. Now induct on normal-order length, breaking ties by size, using this expansion at head redexes and descending into bodies or rigid arguments otherwise. See [note 34](../34-nonerasing.md).

Consequently any infinite sequence of actual contractions suffices here. Dropping this initial check would allow the false proof obtained by reducing Ω forever inside (λu.I) Ω.

## Compile the program to trees

Within eight head steps look for exactly F F. With fresh variables test the following laws by bounded reduction. H x denotes the delayed expression extracted from the first law.

    Left      F x →* x (H x) x
    Right     F x →* x (x (H x))
              H x y →* x (D y)             D u = λa b.u (b a)

Introduce A = H (H F), E u = H (D u), S(u,v) = λb.u (b v) and J(y) = S(D y,E(D y)). Store trees by constructor and child IDs. Maintain the active application (x,y) and a stack of enclosing contexts. Start at (F,F).

* For F acting on y, save the context □ y on Left or y □ on Right. Continue at (y,H y).
* For H u acting on y, continue at (u,D y). Abbreviate H (H F) and H (D u) as above.
* For S(u,v) acting on y, save u □ and continue at (y,v).
* For D u return S(u,y). For E u return S(u,D y).
* For A return S(y,J(y)) on Left or S(D y,J(y)) on Right.

A return plugs its result into the top context. With no context the computation stops. Each transition realizes positive β progress. For the interesting A case, A y reduces to F w with w = D (D y). Then w (H w) reduces to J(y), leaving J(y) w or w J(y), respectively. Contracting gives the stated S trees.

Within 100 actions require all F and H nodes and all □ y contexts to disappear. The two seeds reach this point in 40 and 13 actions. From here on all frames have form u □.

## Guess a period, then try to break it

1. Record just the constructor acting at each step. Try 5 million and then 180 million steps. Find an earlier occurrence of the last 1,024 tags. Its distance p proposes a period. Check that the last two p-blocks agree and extend agreement backward.
2. Count S as +1 and each return as −1. Rotate the block to a minimum of the running sum. For nonnegative total change, every rotated prefix now has nonnegative height. Left needs a rotation of one step.
3. Rebuild the concrete pair C at this cut. Clear the stack and run p steps to a pair R. Failure to find a frame when returning rejects the proposal.
4. Generalize C and R componentwise. Keep identical trees. Recurse on matching constructors. Replace each mismatch by a hole. Call the resulting pair P. Even holes sharing a storage address may be filled independently.
5. Execute **P itself** for p positive steps starting with an empty stack. Reject an attempt to inspect a hole as an operator or to pop below the starting height. Generalize P with the returned pair. Require the answer to equal P.

For example, generalizing S(A,D A) with S(E A,D A) gives S(□,D A). Any concrete filling follows the symbolic transitions as long as no rule inspects a hole. Copies in the actual run might be equal where the pattern permits arbitrary choices. This only enlarges the set covered. Every return uses a local frame, so the argument holds over an arbitrary old stack. The last inclusion puts the result back in P. Inductively we get infinitely many positive segments.

## A quick check and a costly one

```python
import blc, turn_trees

for bits, kind, steps, leaves in [
    ("01000110100001011000011100000011110011011010", "left", 40, 693),
    ("01000110100001100110000111000000111100110110", "right", 13, 27),
]:
    k, laws = turn_trees.family(blc.parse(bits))
    m = turn_trees.Machine(k)
    assert k == kind and m.enter() == steps and m.mass() == leaves
```

This tests the translation and seeds only. Full replay needs C++17 and the large runs described in [note 56](../56-turn-period.md). It rebuilds the pattern from the saved cut and period, bypassing trace discovery. Cut and period are bounded by 200 million and 50 million transitions respectively. These transitions count tree actions, each possibly representing several contractions. Failure to find a suitable period leaves the goal open. The reusable part is the test for an invariant pair over an arbitrary untouched stack.

When a period fails because each visit builds a new argument, try proving what that argument does. [Stack summaries](18-fan.md), [tower cancellation](19-towers.md) and [forwarding](20-forwarding.md) give three ways to do this.
