# Two arguments suffice, and one does not

*Lambweh note 91 · A sharp domain theorem for the smallest fixed test*

Use ordinary application and a rigid X. In λI let N mean existence
of a full β-normal form, without η. All inputs may be open.

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X.

[Note 90](90-tromp-common.md) asks for N(F X β) at one particular
argument β. Leave that argument unknown and call it Q.

**If Q a b normalizes for every pair of normalizing a,b, then
F X Q normalizes.** Requiring only that Q a normalize for each
normalizing a does not suffice.

This is a computer-assisted theorem about full reduction. Neither
call-by-name termination nor a bound on reduction length is asserted.

## What to do with the result of an unknown function

The [replay](../tromp_binary.py) uses the composition words of
[note 79](79-tromp-r.md). Start with the literal F X Q. Store Q and
Q a as letters. At the second application record the judgment
N(Q a b) by saving a and b. Replace the result by a placeholder.

A placeholder may stand for any normalizing λI term. Every occurrence
can have a different value. It may never be applied, even to a
variable. It may never enter the saved arguments of another test,
including under boxes or inside a saved first operand. A bare
placeholder is allowed. A violation stops the proof.

Here is why this gives an **equivalent conjunction** on every
successful word expansion.

* For necessity each recorded call is a subterm before replacement.
  Nonerasure requires it to normalize. Cutting it to a new free
  variable also preserves N since an infinite reduction after the cut
  would lift through substitution. No recorded condition still
  contains one of these variables.
* For sufficiency restore the results of the calls. By hypothesis each
  is normalizing. All remaining word operations are valid uniformly
  for arbitrary normalizing values of the placeholders. In particular
  no reduction rule inspects their heads. The check retains every
  side condition and fails on a cycle of word expansions.

This is the argument of [note 71](71-tests.md) extended to two
arguments. Opening the initial word gives **693 distinct calls**.
Q may occur inside their two operands. It would be circular to
assume those operands normalize.

## The positive proof

Given the pair hypothesis on Q, it suffices to prove N(a) and N(b)
for each recorded pair. Expand these as new word goals with the same
two-argument rule. The checker uses a stack with separate active and
completed sets. A pair is admitted only after the two operand
expansions and every resulting pair have finished.

The finite derivation uses **21,432 distinct pairs** and **94,215
word states**. Thus induction in completion order proves the theorem.
The counts include the work of establishing the arguments themselves.
They describe this proof, with sharing.

## A 38-bit separating function

Define

    δ = λx.x x             M = λs v.v v s
    Q₀ = λt u.u δ M t

    00000101011000011010000001011010110110

Q₀ is closed and in β-normal form. Q₀ t reduces to λu.u δ M t
and therefore normalizes for every normalizing t.

Among the 693 necessary pairs there is a second operand W independent
of Q, of the form S r. In fact the same W occurs six times among
the twelve sufficient pairs of [note 92](92-tromp-twelve.md).
The checker reconstructs W, rejects any occurrence of Q inside it,
proves it normalizes and checks the S r identity.

Consequently F X Q₀ requires a call

    Q₀ t W →* W δ M t.

For every r, S r δ M has a β-convertible spelling containing
λs.δ (M s). Indeed [note 81](81-tromp-transfer.md) expands S r a b
to K_r(J(r) ∘ a ∘ b), with ∘ denoting composition. Associate a ∘ b
before any box fusion. At a = δ and b = M this forces a divergent
subterm. With L = λv.v v s we get

    δ (M s) →* L L → (L L) s → ((L L) s) s → …

The infinite sequence and nonerasure exclude a normal form by
[note 34](34-nonerasing.md). This proves the sharpness claim.

The same calculation shows why the positive theorem alone cannot
settle the desired case. The particular β from note 90 is itself
of the form S r, so β δ M diverges. Nothing here says the actual
evaluation of F X β supplies it with δ and M.

    python3 tromp_binary.py
    python3 -m unittest test_tromp_binary
