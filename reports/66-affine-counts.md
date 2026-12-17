# A 103-state proof and a 175-digit exponent

*Lambweh note 66 · Counting the normal form by measuring its response to one input*

Here is a new conditional lower bound for the last 44-bit program.

    01000110100001100110000111000000111100111010

**If the program has a full beta-normal form, its number of variable
occurrences and its ordinary leftmost-outermost beta cost are both
greater than 2^(3 × 10^174).** The verdict stays open. Weak head still
takes 16 steps.

The starting point is an *unconditional* calculation. Take the
eight-copy test of [note 65](65-eight-copies.md) and make the single
cut at path 22111, numbering children from one in its constructor tree.
This replaces the [X] inside the outer [[X]] by a rigid variable.
The resulting term normalizes in a proof with only 103 completed word
states. Now ask how many times a free variable occurs in its unshared
normal form, counting all free names together. Write M for this count.

The **exact bit length of M** is

    3095889358655246500046315239424656239143362180766557118633816785413063028653069400823628095591038834391216061132142100316366721387594141501529790601906980194885738992585182005

That integer is the length of the binary representation, not the
representation itself. Counting bound variables as well raises the bit
length by nine. [All 47 results](../results/cuts44.json) are available.
The most expensive proof, at 293 states, gives a smaller bit length of
only 121 decimal digits. These state counts refer to a particular
proof search and make no claim of optimality.

## Why one number per word is insufficient

Suppose W has a normal form. Give each variable occurrence weight
one, or give only free occurrences weight one. Call the sum μ(W).
Apply W to a neutral normal argument N, meaning one headed by a
variable, and put t = μ(N). There are nonnegative integers c and d with

    μ(W⟨N⟩) = c + d t.

If W normalizes to a lambda, d counts uses of its first parameter
and c counts everything else in the body. Substitution of N creates
no redex. If W normalizes to a variable head, d = 1 and c = μ(W).
All terms here are λI, so d is positive. This argument assumes that
we have established normalization. We use the separate proofs from
note 65.

A variable head can be applied to *any* normalizing argument. It
still returns a variable head. Call an object with this stronger
property and the affine counting law for all such arguments an
absorber. Record its bare weight z as well as c and d. A rigid
variable of weight m has (c,d,z) = (m,1,m). Applying an absorber to
an argument of weight t gives a new variable head of weight c + d t.
Whatever arguments come later each contribute their own weight once.

## Counting across a cut inside a box

Use composition notation from [note 63](63-three-questions.md).
Suppose L and R are absorbers with coefficient pairs (c,d) and
(m,n), and U has neutral-input pair (q,s). For an empty U use (0,1).
Then L U R is an absorber with pair

    f = c + d (q + s m)
    g = d s n.

Indeed, on input T it is L⟨U⟨R⟨T⟩⟩⟩. The inner result is neutral,
which licenses the weaker law for U. The outer L can accept whatever
U returns. As an explicit lambda this factor has bare weight f + g h,
where h is 1 when counting all variables and 0 when counting only
free variables. Consequently we can compress two absorbers to one
even deep inside a word, retaining all three numbers. In particular
we can account for the duplication of T without knowing T.

The same calculation supplies the pair of an entire word P L Q
containing a single absorber. On a neutral input, Q has its affine
law, L makes the result neutral again, and P has its affine law.
Compose the three pairs in that order. For any word other than a
single absorber the outermost lambda is explicit, so opening it
with a fresh variable of weight h measures the word itself.

To obtain the pair for a word with no exposed absorber, act on a
fresh rigid marker of formal weight t. Carry a sparse linear form in
the weights through the word machine. At the end, the coefficient
of t is the slope and the other terms are the constant part relative
to t. A nested query uses its own fresh marker. A slope is always an
ordinary integer because it counts occurrences of a parameter
independently of the weights of existing variables. We therefore
need only sums and multiplication by nonnegative integer scalars.
No subtraction of almost equal numbers is involved.

The [counter](../word_counts.py) implements these laws independently
of the C++ proof search. It uses the same composition identities and
absorber cuts. The emitted arguments in the qualitative proof are
now accounted for in the coefficients.

## How to certify the length of a number too large to store

Store a positive integer bound as m × 2^e with at most 2,048 bits in m.
Run the calculation twice. Round each sum and product down in one run
and up in the other. For an exponent gap greater than 2,048 the smaller
summand is strictly below one unit of the larger mantissa. In this case
add zero or one unit, respectively. Otherwise align exactly before
rounding. All arithmetic uses integers. Positive operations preserve
the direction of the bounds. Memoizing equal rounded summaries is
valid within each run because subsequent rounded calculations use
only those summaries and the common word structure.

The bit length of a positive endpoint is e plus the bit length of m.
For every one of the 47 cuts the lower and upper lengths agree, for
both weight conventions. This proves the exact lengths without needing
the exact counts. On nine smaller questions the test also computes
exact integers and checks them against a separate head-exposure graph.

## Restoring the original computation

We need to follow **free** occurrences here. The number of all
variables in a normal form need not increase when an abstraction
is substituted for a free variable.

1. The three weakenings from node 27 to the counted problem each
   replaced a factor containing at least one inherited rigid variable.
   The removed u contains K, the removed inner box contains K and the
   box at 22111 contains K as well. The surviving rigid leaves also
   stand for K or Y. This can be read directly from definitions 4–27
   of [the split graph](../results/split44.json). There is no use of
   atom 0 in those definitions. Distinguish all the names before
   restoring the factors.
2. Assuming the full program normalizes, normalize the weakened term
   first and lift that reduction by substitution. Each of the M
   occurrences now carries at least one K or Y. Every further beta
   contraction preserves each free occurrence at least once by λI.
   Beta conversions of the composition notation preserve the final
   count by confluence. The same argument, normalizing this subterm
   first, carries the lower bound through node 40 to L₅.
3. In [the split](59-rigid-split.md), K is replaced by a variable
   with arguments P₁ through P₁₄. Y is replaced by a variable with
   arguments E₁ through E₄. Both are rigid. Each occurrence in the
   normal form of L₅ therefore contributes a head and all the restored
   arguments. Following the open normal-order computation with those
   substitutions gives a separate computation of each copy of the
   added arguments. Direct head exposure of P₂ costs 445,587 beta
   steps and that of E₂ costs 86. Thus the restored term needs at
   least 86 M normal-order steps, and has at least M variable
   occurrences in normal form.
4. The splitter performs linear beta contractions before making the
   cuts. Precontracting such a redex cannot increase the remaining
   normal-order cost. To see this, induct on the original cost. If
   it was the first redex the claim is immediate. Otherwise the first
   redex still contracts first. Doing it first instead leaves zero or
   more disjoint residuals of the selected redex, all still linear by
   capture avoidance. Contracting those residuals gives the same term
   as doing the selected step first and then the first redex. Apply
   induction successively to those residuals, starting from a strictly
   smaller cost. Thus the lower bound also applies before the linear
   simplifications. The original head exposures and descents to E₅
   select necessary subcomputations of full normal order.

Since M is at least two to the displayed bit length minus one, the
claimed bound follows. It concerns ordinary unshared beta reduction.
It gives no comparable lower bound on time with sharing, the height
of the answer or the difficulty of proving that an answer exists.

## Reproduction

    python3 word_counts.py 01000110100001100110000111000000111100111010
    python3 word_counts.py 01000110100001100110000111000000111100111010 --prices
    python3 -m unittest test_word_counts test_word_cover

The first command reproduces the [table](../results/cuts44.json).
The second replays the head costs directly from the bits. The tests
also reconstruct the normalization proofs used above.
