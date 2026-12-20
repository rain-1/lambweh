# John Tromp's second application of TTA

*Lambweh note 77 · Full β-normal forms, counted in unshared BLC bits*

John Tromp asked for the size after a second large composition in the
last 44-bit case. **S normalizes. Its size has 11,912 decimal digits**
and starts 5719642779112662752… . The [complete integer](../results/tromp-s.txt)
has bit length 39,571. Its decimal ASCII without a newline has SHA-256
`8bcaab2f8f6e9e57d6cb91ba97837e1c0807b4025288a0d538e2b39c7bead82f`.

Use ordinary application in these definitions, with no η rule.

    B = o = λf g x.f (g x)
    T = λx y.x (B y)
    A = λx.x (x (T x))
    G = T A                  C = T G = TTA
    TTTAo = T (B C)
    S = B C (B C TTTAo)      H = B S (T (B S))      R = B S H

A here is the F of [note 41](41-head-projection.md). C, S and R here
are its A, P and Q. In particular R here differs from node 40 in
[note 63](63-three-questions.md). The 44-bit input reduces to A A
up to unfolding the abbreviations, then to A R. Normalization of S
alone settles neither R nor the input.

## A word is a machine for making a normal form

In word equations juxtaposition means composition U V = λt.U⟨V⟨t⟩⟩.
Use angle brackets for application. A singleton is the term itself.
Write [u] = B⟨u⟩. The three actions are

    B⟨y⟩   = [y]
    [u]⟨y⟩ = u y
    C⟨y⟩   = [y] [y] [[y]] B.

Indeed G⟨y⟩ = A⟨[y]⟩ = y y [y] B and C⟨y⟩ = G⟨[y]⟩.
Apply the actions from right to left. These are β identities. Counting
the original syntax or identifying η-equivalent answers would give a
different problem.

| Word | Normal form size |
|---|---:|
| B | 19 |
| C | 40 |
| [C] | 64 |
| [C] B | 64 |
| C [C] B | 5,738,050 |
| C C [C] B | about 5.719642779112662752 × 10^11911 |

## Keep the depths, discard the tree

A zero-based index i costs i+2 bits. Each lambda or application costs
two bits. For each free marker i keep its occurrence count aᵢ and the
sum bᵢ of the numbers of enclosing local binders at those occurrences.
Keep a constant c for the other syntax. If marker i is replaced by a
neutral normal term of size sᵢ with fᵢ occurrences referring to outside
binders, the instantiated size is

    c + Σ (aᵢ sᵢ + bᵢ fᵢ).

Neutral means variable-headed. Substitution cannot make a redex at the
join. Lifting a substituent through d binders adds d to the index cost
of each external occurrence. This proves the formula by summing over
positions, including those inside arguments of a neutral head.

Closing λx adds 2 + 2aₓ + bₓ to c, removes x and adds aᵢ to each
remaining bᵢ. Plugging (k,uᵢ,vᵢ) into x instead adds

    aₓ k to c,     aₓ uᵢ to aᵢ,     aₓ vᵢ + bₓ uᵢ to bᵢ.

This is why a plain occurrence count misses part of the answer.

[The counter](../tromp_size.py) computes the summary of a word acting
on a neutral input. A top-level rigid letter splits P x Q. First act
with Q on the input, then form the neutral application headed by x,
then act with P. For a nonempty word with no top-level rigid letter,
probe once on a fresh variable and plug the actual input into the
memoized answer. After acting on the probe the resulting word denotes
an abstraction. Each of B, C and a box returns one, including when a
box concatenates two nonempty words. Open it on a second fresh variable
and close the result. The initial closed word likewise denotes an
abstraction. No unknown variable was η-expanded.

These rules justify a terminating run by induction on its completed
subcomputations. No termination theorem for arbitrary words is used.
The tests compare small words against a separate de Bruijn substituter.

    python3 tromp_size.py | cmp - results/tromp-s.txt
    python3 -m unittest test_tromp

Next come [a lower bound from H](78-tromp-bound.md), [the fourth
child](79-tromp-r.md), [arbitrarily delayed failure](80-tromp-map.md)
and [a smaller equivalent test for R](81-tromp-transfer.md).
