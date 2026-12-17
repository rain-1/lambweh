# Nineteen questions become three

*Lambweh note 63 · Comparing full-normalization problems by composition*

Consider the last full beta-normalization question at 44 bits.

    01000110100001100110000111000000111100111010

Weak head stops in 16 beta contractions. **The full verdict remains open.**
This note proves a reduction of the nineteen questions in
[note 59](59-rigid-split.md) to three. Write N for existence of a full
beta-normal form and use the numbering of that note.

    N(program)  ⇔  N(P₁₄)  and  N(L₄)  and  N(R).

P₁₄ is the penultimate argument of the original head. L₄ is the fourth
term obtained by cutting rigid prefixes at the later eight-argument
head. R is node 40 of the [saved fifth graph](../results/split44.json).
The first 37 definitions suffice. **N(R) is equivalent to N(L₅)**,
including the difficult implication from the smaller term to the larger.

| | Shared constructors | Occurrences of F without sharing |
|---|---:|---:|
| L₅ | 124 | 34,358 |
| R | 37 | 41 |

[Here is R as a closed 492-bit program](../results/core44.blc).
Normalization of this program would settle the fifth question. Its
divergence would settle the entire case. There is no claim that the
three remaining questions are logically independent.

## How two questions can be compared without deciding either

In ordinary application notation the first contraction gives F F, where

    F x = x (x (H x))        H x = λy.x (B y)        B y = λz w.y (z w).

All binders are used. We work in λI throughout, so a normalizable term
is strongly normalizing by [note 34](34-nonerasing.md). Thus a subterm
of a normalizable term also normalizes. Rigid variables are free in the
current question and will never be substituted. We may call all of them
X, since renaming or identifying them does not affect any beta step.

The trick is to work with **sets of necessary and jointly sufficient
conditions**. If a calculation gives sets S and T for two terms and
S contains T, proving all of S is enough for both. More subtly, it
suffices if every missing element of T occurs in the expansion of some
member of S. We never have to normalize that member. The proofs below
use just one such expansion to supply each set of exceptions.

## A word calculus that keeps the arguments

In word equations juxtaposition denotes composition, U V = λt.U⟨V⟨t⟩⟩.
Angle brackets denote application. A singleton is the letter itself.
Use F, B, X and boxes [U] = B⟨U⟩ as letters. Association of compositions
is immaterial by beta conversion. Act on a nonempty word Y from right
to left with the following rules.

| Letter | New word | Additional requirement |
|---|---|---|
| F | Y⟨Y⟨Y B⟩⟩ | All requirements of both recursive actions |
| B | [Y] | |
| [U] | U Y | |
| X | X | N(Y) |

The first three equations follow by substitution. The fourth works
even inside a larger expression by the rigid-prefix lemma of note 59.
Every operand dropped on hitting X has to normalize. This is the
difference that lets us use the word calculation for full normalization.

Two other identities reduce the memory needed.

    [U] [V] = [U V]             B [U] = [[U]] B

The respective common reducts are λa b.U(V(a b)) and
λa b c.U(a(b c)), written with ordinary application inside the lambdas.
Thus a whole run of boxes and B's can be stored as C(U,k) = [U] B^k.
Its action prefixes U to the result of boxing the operand k times.
Multiplication is

    C(U,k) C(V,l) = C(U box^k(V), k+l).

Here box^k means k nested boxes. An absent prefix denotes a bare
power of B. An absent V contributes no letters on the right. This
convention never requires acting on an empty operand.

## A cut inside a box

Even in a composition buried many layers down, we can replace

    X U X    by    X    and require N(U).

This is stronger than splitting an already exposed head. To see why
it is sound, use fresh names. The factor denotes D = λt.x (U (y t)),
where U is independent of t and of the binders surrounding the factor.
Replacing it by a fresh variable K leaves some open term M.

If M[D/K] normalizes, U normalizes by λI. Every reduction of M lifts
under the substitution, so M normalizes too. Conversely suppose M and
U normalize. Normalize M first, carrying along the substitution.
In the resulting finite normal form, process the occurrences of K
from the inside out. With no operand D normalizes. With an operand A
already normalized, D A gives x (U (y A)). Normalize U before applying
it to y A. A variable-headed normal argument cannot create a beta redex
when substituted into a normal body. The outer x simply retains any
further arguments. This proves sufficiency. Two adjacent rigid letters
collapse in the same way using λt.x (y t).

For an entire goal U X V, splitting leaves N(U) and N(V), ignoring
empty sides. Necessity follows by selecting the factors. Sufficiency
uses the same argument for U applied to a neutral term. To expand
any other goal W act on a fresh X and split the result. N(W) is
equivalent to N(W⟨X⟩) by λI in one direction and substitution of a
fresh variable in a normal form in the other. Words with no F are
linear and normalize by decreasing syntax size.

These arguments justify a finite proof tree. A cycle in this search
is left unanswered. In particular it is unnecessary to assume that
conversions or cuts decrease a particular numerical cost.

## The calculations on goblin

[The checker](../word_cover.cc) interns words by exact pair equality
with a tag distinguishing lists and contexts. Its compiler records the
requirements emitted by each definition of a shared graph. Only reachable
definitions contribute. Every such requirement is necessary, since
contractions, reassociation and the two rigid cuts above preserve the
conjunction. Memoizing an already compiled definition within a union of
requirements emits its conditions just once.

* Compile P₁₄ first. It gives 107,564 distinct requirements containing F.
  When adding P₁₃ down to P₁, only P₈ adds anything still missing. Its
  two new words occur together in one expansion of a P₁₄ requirement.
* L₁ through L₄ give 153, 290, 337 and 380 distinct words, respectively,
  counting each final result. Discard the trivial F-free result of L₁.
  The union of the first three has just one word missing from L₄, the
  result of L₃. One expansion of a word from L₄ supplies it.
* L₅ gives 21 words. The discovery search attempts finite proofs with
  120,000 expansions per word, sharing completed proofs. Four words
  are left. The search tries proper subterms in graph order, comparing
  their requirements with the residual words and allowing one expansion
  on either side. It proposes node 40. This search is heuristic.
* A fresh check assumes only the three requirements of node 40 and
  their immediate consequences. It closes all 21 words in a finite
  derivation with 102,369 additional completed states. There are no
  cyclic proof references. Necessity holds because node 40 is an actual
  subterm. As controls, L₆ and L₇ close unconditionally in 59 and 5 states.

Combining the implications with note 59 gives the claimed equivalence.
The state counts depend on proof order. They do not count ordinary beta
steps or measure minimal proof length.

## A small way to write the remaining interaction

Here is a recipe for R using the same composition convention. X, K and Y
are the three rigid names in the saved graph. Distinguishing them makes
it possible to check the recipe directly.

    A = F B B                  P = F⟨[A]⟩
    V(t) = A⟨A [t]⟩            u = P [[K]]
    e = A⟨u (V(u)⟨Y⟩)⟩        j = [K] e
    w = V(j)                   r = w⟨w X X⟩
    R = j (A⟨j A [j] r X⟩)

For example, e, j, w and r are nodes 21, 22, 27 and 32. In w X X the
two X letters are composed. The outer angle brackets in the definition
of r are essential. The first use of V feeds a rigid variable to its
output. The second use feeds it a composition containing its own output.

As a further positive check, the prefix ending at node 22 normalizes in
102,377 completed word states in a fresh arena. Node 27 is already a
useful smaller target for a divergence search. A larger experimental run
on it stopped after over 4.7 million states with no verdict. Success
there in the positive direction would leave its later uses to check.

## Reproduction

    python3 word_cover.py 01000110100001100110000111000000111100111010 --discover
    python3 word_cover.py 01000110100001100110000111000000111100111010 --blc
    python3 -m unittest test_word_cover

The [driver](../word_cover.py) reconstructs the split from the bits,
compiles the C++17 checker and runs each implication in a separate
process. Allow about 1 GiB for the largest calculation. The export
closes the three free variables, uses nonerasing lets for sharing and
contracts beta redexes that shorten the encoding. Its head after nine
contractions has five binders and one argument to the second variable.
The census is unchanged.
