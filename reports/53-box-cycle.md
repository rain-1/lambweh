# Eight marks around a cut loop

*Lambweh note 53 · A full-divergence certificate for a program with a head normal form*

Row 12 of the [original 44-bit frontier](../results/frontier44.csv) is

    01000110100001100110000111000000111001111010

**It halts at weak head in 12 beta steps and has no full beta-normal form.**
Even head reduction terminates. After 35 contractions the shape is
λa b c d e. d T. The obstruction is inside T.

The [prover](../box_cycle.py) repeatedly throws away information until a word
returns exactly. This creates a genuine proof obligation. The original program
need never return to any previous state. Why can't this artificial loop also
happen in a terminating program?

## A budget that survives abstraction

All terms in the argument are λI. Every binder uses its parameter. Hence
normalizability implies strong normalization, including in open terms
([proof](34-nonerasing.md#the-permission-to-look-anywhere)).

Decorate a term with marks τ and add the rule

    (τ M) N → τ (M N).

Beta reduction still works everywhere, including underneath a mark. Erasing
marks maps every step to a beta step or equality. If the unmarked term
normalizes, there can be only finitely many beta steps. Between them each
mark move decreases the sum, over marks, of the number of application nodes
above the mark. So the decorated term strongly normalizes too.

Its normal form is unique up to renaming. For local confluence, root rules
have disjoint patterns. Disjoint steps commute. A step inside a parameter
of a rule can be performed after the outer step in each residual copy.
This includes steps under a lambda because both rules respect capture-free
substitution. There are no other overlaps. Now use termination.

Let C(M) count the marks in that normal form, **assuming it exists**. Three
facts will be useful.

1. **Selecting a subterm cannot increase C.** Normalize the subterm first.
   Every subsequent contraction preserves every mark at least once, by λI.
2. **Replacing a subword by a fresh variable cannot increase C.**
   In an explicit composition the chosen factor is independent of the
   surrounding composition binders. Its free variables are rigid symbols
   in the current open term. Thus the replacement stays in λI, and
   capture-free substitution of the removed factor recovers the original.
   Any reduction of the abstracted term lifts by this substitution, so
   the abstracted term still terminates. Lift its entire normalization
   and finish normalizing the restored term. None of the marks already
   obtained can disappear.
3. **Dropping one mark decreases C by at least one.** Distinguish that
   mark and all its copies. Normalize first with it present. Erasing just
   those marks maps the reduction to a reduction, possibly with stutters.
   Erasing a mark in normal form exposes no new redex, since a marked
   function in an application would already admit a mark move. At least
   one distinguished mark survives.

Ordinary beta conversions within λI preserve normalizability by confluence.
For marked terms related by the conversions below, both reduce to a common
decorated term, hence have equal C when defined.

## The composition alphabet

In this section juxtaposition of words means composition,
U V = λt.U⟨V⟨t⟩⟩. Angle brackets mean application. A singleton is its
letter. Parentheses in a composition of three or more letters are immaterial
by beta conversion. The input reduces in one step to F⟨F⟩ with

    B y z w = z (y w)                  [Y] = B⟨Y⟩
    H x y   = x (B y)                  F x = x (x (H x))

on the right in ordinary lambda notation. The implementation discovers
the laws on fresh symbols. In particular H x and B y stand for actual
abstractions. The box law is

    [U]⟨V⟩ = V U.

This reverses the order in [note 41](41-head-projection.md). Put G = F B
and A = G B in composition notation. Then

    F⟨X⟩ = X⟨X⟨X B⟩⟩
    G⟨X⟩ = F⟨[X]⟩ = [X] B X X
    A⟨X⟩ = G⟨[X]⟩ = [[X]] B [X] [X].

Take P = G⟨A⟩ and Q = G⟨P⟩. Since F⟨G⟩ = G⟨G⟨G B⟩⟩ = Q,
the whole input is beta-convertible to

    F⟨F⟩ = F⟨F⟨F B⟩⟩ = F⟨Q⟩ = Q⟨Q⟨Q B⟩⟩.

Compute these last two applications using the box law, B⟨X⟩ = [X] and
the A law. This is the finite seed. **Only now** decorate each surviving
letter A by using the representative

    λx. τ ( [[x]] B [x] [x] ).

Erasing τ gives a beta-equivalent representative of A. We need no claim
about the cost of converting the original input into the seed.

## The loop test

Start with a word W of at least two letters. It represents an explicit
lambda. Applying W to a fresh variable gives its body up to renaming, so
it has the same C. Fold the letters from right to left. A box appends its
contents, B boxes the current operand, and each exposed A emits a mark
by the displayed rule. Remove that mark immediately and charge one unit.
A nested A inside the operand may be copied. None of those latent marks
is charged at this step.

From the resulting word choose a contiguous factor. Reassociate to make
it a subterm. A singleton box can be opened since its contents occur
inside B applied to them. The checker splits at fresh variables and skips
initial B letters when choosing factors. It may then replace deep boxes
by fresh variables. Within a box it may also replace the entire factor
from the first to the last such variable by a single fresh variable.
Every hole stands for a separate fresh variable. Sharing the printed
symbol or the storage of identical words has no effect on the count.

Thus, for every chosen successor V, assuming W normalizes,

    V normalizes,    C(W) ≥ C(V) + number of top-level A letters of W.

This also works for the forward box law in note 41, using the corresponding
A law there. It proves nothing from a circuit of zero charge.

## Replay and limits

With eight levels of boxes retained the search finds 53 edges followed
by an 18-edge circuit. The numbers of top-level A letters around it are

    1 0 0 0 0 0   1 0 0 0 0 0   2 0 0 0 0 4

The starting word of the circuit has two letters and 451 occurrences of A
including nested ones. The last word is **structurally equal** to it.
If the program normalized we would have a natural number C ≥ C + 8.

The [certificate](../results/advance44.json) stores the depth, entry
index and 71 zero-based branch choices. The checker reconstructs the
words from the input, independently of the search order and its heuristics.
Its counts measure a particular proof, without a minimality claim. The
depth bounds the projection, not the size of the original lambda term.

    python3 -m unittest test_box_cycle
    python3 head_normal.py 01000110100001100110000111000000111001111010
    python3 advance44.py --discover

This is a computer-assisted proof with a mathematical soundness argument.
The checker is Python. The law test also accepts other β-prefixes and
representatives, for example (λz.z) F in place of F on both sides of
the self-application. A separate subterm argument extends the result
to arbitrary λI contexts. Failure of the search leaves full normalization
undecided.
