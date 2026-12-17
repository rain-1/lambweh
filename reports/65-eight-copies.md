# Remove any one of eight copies and it normalizes

*Lambweh note 65 · A small test for the last 44-bit case*

Here is a [187-bit program](../results/fragile44.blc) extracted by
weakening a subproblem of the last open 44-bit term. Its weak head is
immediate. After 15 beta contractions its head normal form has six
leading lambdas and one argument to the first variable.

**The operator normalizes. The operand normalizes. Every single
nontrivial cut below the root normalizes.** The uncut application is
open. Showing that it has no full beta-normal form would prove the
same for the original 44-bit program. The converse is not claimed.

## What is being cut?

Use the notation of [note 63](63-three-questions.md). Juxtaposition
is composition, [t] is B applied to t, and angle brackets are application.

    A = F B B                     V(t) = A⟨A [t]⟩
    p = A A [A] B [X]
    s = V([X] (A⟨X (V(p)⟨X⟩)⟩))

X is rigid. The program closes s by abstracting X. The small export
shares A and B with two nonerasing let bindings. Its definition of A
is the explicit lambda in [note 64](64-hidden-call.md).

Count cuts in the following **unshared tree** before making those
let bindings. The leaves are F or X. Unary constructors are H(t) = t B
and [t], and the binary constructor is ordinary application. Express
each composition u v as [u]⟨v⟩, except the literal t B in H(t).
Use A = H(H(F)) and associate p as

    A (A ((H([A])) [X])).

The tree has 40 internal nodes and eight occurrences of F. A cut
replaces one occurrence of a subtree by a fresh rigid variable.
Exclude the root and the trivial changes of an X leaf. This gives
39 internal choices and eight leaf choices. These are cuts in the
specified grammar, with no claim about cuts inside the lambda bodies
of the primitives.

## Why divergence would transfer

Node 27 in the [graph of L₅](../results/split44.json) is a subterm
of node 40. Identify the rigid names. Write F⟨[[t]]⟩ as A⟨t⟩ by
beta conversion. The [extractor](../fragile.py) checks the resulting
syntax against

    u = F⟨[A]⟩ [[X]]
    V([X] (A⟨u (V(u)⟨X⟩)⟩)).

Replace just the **first** u by X. In the other occurrence use
F⟨[A]⟩ = A A [A] B from [note 41](41-head-projection.md).
Replace the inner [X] of [[X]] by X. The resulting term is s.

For any such replacement, normalization of the original implies
normalization of the weakened term. An infinite reduction after
replacement would lift by substituting the removed factor back for
the fresh variable, contradicting strong normalization of the original
λI term. Each factor is independent of surrounding composition binders.
The cuts may use different fresh variables since identifying rigid
names preserves the reduction tree. This proves the one-way implication
through both cuts and the subterm selection.

## The boundary

The two immediate subterms of s require 1 and 69 completed word states
in fresh proof searches. The eight single F cuts, in left-to-right order,
take the following numbers of states.

| Occurrence | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Completed states | 71 | 71 | 70 | 24 | 32 | 60 | 112 | 214 |

The most expensive of all 47 single cuts takes **293** states. Since
a second cut preserves normalization, the eight leaf proofs settle
all **255** choices of a nonempty subset of F occurrences to replace.
Likewise every proper subtree normalizes by selecting it from one of
the two immediate subterms.

In contrast, an exploratory run on the intact term on goblin filled
a table of 386,547,056 interned nodes after visiting 10,696,216 word
goals. This observation concerns one implementation and search order.
It gives neither a divergence proof nor a lower bound on the length
of the shortest proof. The mathematical result is the collection of
positive proofs around the remaining question.

    python3 fragile.py 01000110100001100110000111000000111100111010
    python3 fragile.py 01000110100001100110000111000000111100111010 --blc
    python3 -m unittest test_word_cover.WordCover.test_fragile

The first command checks all cuts with the finite derivation method
of note 63 and attempts the uncut question with a smaller budget.
A missing proof is reported as `None`.
