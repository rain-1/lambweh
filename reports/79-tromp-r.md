# The seven children of R reduce to one

*Lambweh note 79 · A full-normalization equivalence for Tromp's R*

Use ordinary application and no η. Let N mean existence of a full
β-normal form. The term in question is

    B f g x = f (g x)      T x y = x (B y)      A x = x (x (T x))
    C = T (T A)            S = B C (B C (T (B C)))
    H = B S (T (B S))      R = B S H.

**N(R) if and only if N(E₄)** for the explicit fourth suspension below.
The equivalence is computer-assisted. R has weak head and head normal
form. Its full verdict is open. The original 44-bit term converts to
A R, so divergence here would settle the original by nonerasure. A
positive answer would leave the later applications to check.

## Where to look

[The closure replay](../tromp.py) inlines exactly the definitions
above. Weak head takes two β steps and the head normal form takes
140 including those two. Its head is the first of 15 binders with
one argument. Follow that sole argument, always exposing lambdas and
then the variable head. There are 81 consecutive unary heads on the
first variable. The next is on the second variable with seven arguments
E₁ through E₇. Along the path we opened 463 binders and made 6,972
head contractions in total. These are counts for this spelling of R.

Since variable heads never reduce, N(R) is equivalent to normalization
of all seven suspensions in their open environments. Starting on E₄,
expose a head eleven times, choosing the last argument to continue.
The eleventh argument list contains the original E₁, E₂ and E₃.
The comparison includes the captured environments, before identifying
rigid variables. Thus N(E₄) suffices for those three by
[nonerasure](34-nonerasing.md).

## Removing the last three obligations

Use the graph constructors of [note 59](59-rigid-split.md). F means A,
H(u) there means T u and B(u) means B u. The helper named H above is
separate. Identify rigid names, since their identities change no β
step. Recompute the same head path starting with G (G C) where G = T A.
Replacing the original definition by this convertible one preserves the
open child questions by confluence. The stack machine contracts the
three defining functions on demand, providing fresh rigid variables
when a lambda has no argument.

In child i cut occurrences of a rigid head already supplied with
E₁,…,Eᵢ₋₁ to a fresh rigid leaf, after the linear simplifications of
the splitter. Call the result Jᵢ. Replacing such a prefix by a name
preserves normalization in both directions **given normalization of
the earlier children**. Indeed, substitute the restored neutral normal
prefix into a normal form of the cut term. No new redex appears. The
converse lifts reductions through substitution. The triangular
dependencies matter here.

| Child | Shared constructors in Jᵢ | What suffices |
|---|---:|---|
| 1 | 1,255 | N(E₄) |
| 2 | 2,279 | N(E₄) |
| 3 | 2,737 | N(E₄) |
| 4 | 2,967 | Open |
| 5 | 122 | Earlier children and the finite proof |
| 6 | 42 | Earlier children and the finite proof |
| 7 | 28 | Earlier children and the finite proof |

[Tromp's word checker](../tromp_words.py) proves J₅, J₆ and J₇
together in 15,494 completed nonempty states. As a cross-check J₅
matches the [old fifth graph](../results/split44.json) after replacing
node 8 by the rigid K and identifying X with K. This cut changes the
question. It does not settle the old fifth graph.

## What the proof search trusts

Use the words of [note 77](77-tromp-size.md). Compile the occurrences
T (T A) to C and A applied to [u] to u u [u] B. Other applications
use the three actions of that note. On hitting a rigid operator X
require normalization of the argument before replacing the result by
X. This is the same neutral-prefix argument. All emitted obligations
are retained even when the final answer is itself rigid.

Store [p] followed by k copies of B as (p,k). Two adjacent contexts
(p,k),(q,j) fuse into (p box^k(q), k+j) by [note 63](63-three-questions.md).
An absent prefix contributes nothing. In any context, X U X reduces
the question to X together with N(U), by that note's inertness
argument. For an entire goal U X V require N(U) and N(V), ignoring
empty sides. Otherwise open the word on a fresh rigid variable and
require the resulting word and all side conditions. An unfinished
state is never a proof. A successful finite derivation proves every
child by induction in completion order.

[Note 81](81-tromp-transfer.md) gives a single equivalent test directly
from R. It avoids constructing any of these large graphs.

    python3 tromp.py
    python3 tromp.py --search
    python3 -m unittest test_tromp

The first command verifies the claims. The optional second command
tries the smaller tests under a resource cap. A limit gives no verdict.
