# A loop that never needs its old stack

*Lambweh note 56 · Two full-divergence proofs from a common tree pattern*

Both programs below reach a lambda. **Neither has a full beta-normal form.**
The longer proof repeats over 32 million tree transitions, but the invariant
at its entrance fits in 240 stored nodes.

| Row in the [44-bit frontier](../results/frontier44.csv) | Program |
|---|---|
| 9 (Left) | `01000110100001011000011100000011110011011010` |
| 13 (Right) | `01000110100001100110000111000000111100110110` |

## What is looping?

Consider nonerasing terms that reduce to F F with the following laws on
fresh symbols. Use ordinary beta contraction, including under lambdas.

    Left      F x →* x (H x) x
    Right     F x →* x (x (H x))
              H x y →* x (D y)
              D u = λa b.u (b a)

Write A = H (H F), E u = H (D u), S(u,v) = λb.u (b v), and
J(y) = S(D y,E(D y)). Start with the finite initialization of
[note 52](52-turn-trees.md#reconstructing-the-initial-states), which
takes 40 actions for Left and 13 for Right. The remaining calculation
uses only trees built from A, D, E, S. A pair (x,y) means x applied to y.
The stack, top first, gives the left operands of enclosing applications.

* At (S(u,v),y), push u and continue at (y,v).
* At (D u,y) return S(u,y). At (E u,y) return S(u,D y).
* At (A,y) return S(y,J(y)) for Left, or S(D y,J(y)) for Right.

A return of r pops p and continues at (p,r), or finishes if the stack
is empty. Each rule makes positive beta progress. For instance A y reduces
to F (D (D y)). Put w = D (D y). Then w (H w) reduces to J(y), leaving
J(y) w or w J(y), which give the two stated results. The other rules are
direct contractions. Since the input is λI, an infinite reduction anywhere
excludes a normal form by [nonerasure](34-nonerasing.md#the-permission-to-look-anywhere).

A stack can grow without bound and the pair of trees can keep changing.
An exact search for a repeated state would miss the following kind of loop.

## The return lemma

Let a hole stand for an arbitrary tree. **Different occurrences may be
filled independently**, even if they have the same storage address.
A pattern covers all pairs obtained by filling its holes. For instance
S(□,D □) covers S(A,D (E A)). A pattern can also cover a more specific
pattern, in which case every concrete instance of the latter is covered.

Suppose a reachable pair is covered by P. Run P for a positive number of
transitions with an empty stack. Require three checks.

1. A hole is never used as the current function.
2. Every return finds a frame pushed during this run.
3. P covers the final pair.

Then the original program has no normal form. Indeed, fix any concrete
instance and any stack below it. Each transition is determined by the
visible constructor and, on a return, the top local frame. Transporting or
copying holes is safe. The concrete computation might produce equal copies
where the symbolic result allows different ones, which only strengthens
inclusion. Induction on the transitions shows that the whole segment lifts
to every instance and leaves the old stack untouched. Its result is again
an instance of P with some stack. Repeat indefinitely.

## Finding P automatically

Record only the sequence of constructors used as functions. Look for two
equal adjacent suffix blocks and extend the agreement backward. Read S as
+1, the other three as −1. Rotate the proposed period to a minimum of the
partial sums. For a nonnegative total this ensures no prefix needs an old
stack frame. **Left needs a rotation by one transition.** Starting just
one earlier fails the empty-stack test.

At the proposed cut, compute the concrete pair C and, ignoring its old
stack, run one block to get R. Build P by retaining each common constructor
of C and R recursively, replacing mismatches by holes. Apply the same
operation to each component of the pair. This is the most specific common
pattern with independent holes. It covers C by construction. For the last
check of the lemma, taking the common pattern of P and the symbolic return
must give P itself. Mere agreement of the observed instruction strings
would provide no such guarantee.

| Quantity | Left | Right |
|---|---:|---:|
| Cut after initialization | 3,201,696 | 72,686,509 |
| Frames at cut | 696,879 | 10,877,073 |
| Tree transitions per period | 223,984 | 32,297,348 |
| Frames added per period | 47,314 | 4,850,840 |
| A rules per period | 6,034 | 1,420,697 |
| Reachable non-hole nodes stored for P | 154 | 240 |

These are tree transitions, not beta-step counts. After k periods Right
has exactly 10,877,073 + 4,850,840 k pending frames. Each contains at least
one A, so this also answers the unbounded-leaf question of note 52 directly.
The storage counts depend on sharing. They measure the patterns found by
this search, with no minimality claim.

## Reproduction and limits

    python3 -m unittest test_turn_trees test_turn_period
    python3 advance44.py
    python3 advance44.py --discover

The [Python layer](../turn_period.py) checks the laws on fresh symbols,
reconstructs the seed and compiles the [C++17 helper](../turn_period.cc)
in a temporary directory. Replay takes the cut and period from the
[packet](../results/advance44.json), rebuilds the pattern and checks the
lemma without using the trace search. Discovery tries 5 million and then
180 million transitions. The runs on goblin used an ordinary CPU. This
is a computer-assisted proof, with the transition implementation and
pattern comparison in the trusted base. A failed comparison or search
budget gives no answer. The forward composition law of row 14 has a
different operand order and does not pass this family test.
