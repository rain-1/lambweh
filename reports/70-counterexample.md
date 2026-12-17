# A normal argument that makes the shortcut diverge

*Lambweh note 70 · A separation between two normalization properties*

[Note 68](68-reset.md) reduces one line of attack on the last
44-bit case to understanding Z₁ B = X K₀ B. If K₀ B preserved
normalization on all inputs, the X would absorb it and that entire
line of attack would close positively.

**The proposed rule is false.** K₀ B preserves endomorphisms of
normalizing terms but fails to preserve normalizing terms. So does
K₀. In each case there is even a closed beta-normal input satisfying
the strict order of [note 64](64-hidden-call.md) on which the
application has no beta-normal form.

Use composition notation only in the definition

    P = A A [A [X]] B             K₀ = A [P] A [X]            Wₖ = K₀ Bᵏ.

Here X is rigid, B is composition, [t] is B applied to t, and
A x y z = x (x (λw.x (y (z w)))). Below, juxtaposition means
**ordinary application**. All claims concern full beta-normalization
in the nonerasing calculus. Write S for the normalizing terms and
E for the functions mapping S to S. The proofs of W₀ and W₁ mapping
E to E have 35 and 38 states. We will disprove membership in E.

## The exposed call

Take two fresh names r and m. Give Wₖ this argument

    λz s t.z (r s) (m t).

Expose a variable head under lambdas, choose one argument of the
head, and repeat. Number the arguments from zero, left to right.
For k = 0 and 1 the following single schedule works. Powers mean
repetition of a sequence of choices.

    0^12 1 (0 0 0 0 1)^8 0^k

The last suspension exposes a head r with at least two arguments.
Its second argument exposes a head m. Neither exposure crosses a
new binder. In particular, with letters for the suspended arguments,
there is now a subterm

    r S (m T a)            for k = 0
    r S (m T a b)          for k = 1.

The names S and T in this display denote arguments, independent of
their contents. The [search and replay](../word_resets.py) check both heads,
both binder counts and the exact arity of m with the ordinary
de Bruijn closure machine. It performs 53 and 54 argument selections
before the two final exposures. The claim about a subterm follows
by taking the displayed prefix of the application spine.

This calculation can be used with arbitrary substitutions for r
and m. Lift all contractions with the substitution, leaving new
redexes uncontracted until the end. Even if substitution enables
an earlier redex, the chosen subterm is still present in this
reduction order.

## Choosing two functions to meet there

For any p independent of the four local binders, write

    D(p) = λx y.x (λa b.x a (p (y b))).

By the copier lemma of note 64, D(p) D(q) diverges for any
nonerasing p,q. The operator passes its parameter directly, and
the operand passes it through the call x a. Contracting and
selecting that call repeats the situation indefinitely.

Choose

    r  = λs u v.u D(s v)
    m₀ = λt a.D(t a)
    m₁ = λt a b.D(t a b).

Reduce r S on the displayed second argument under its new binder v.
For k = 1 we reach D(T a b) D(S v). For k = 0 we reach
D(T a) D(S v). The copier lemma supplies an infinite reduction
inside the chosen occurrence. Nonerasure rules out a full normal
form for the original application.

The actual probes are obtained by contracting r s and m t inside
the given argument. Both are closed and in beta-normal form.
At the outer application spine, z precedes s and s precedes t.
In the first operand of z, the binder u precedes v. In the second,
t precedes the parameters used in the expression inside D.
Within D, x precedes a and the last free variable of the right
operand of x a is b. These give the required strict comparisons
along with those in y b and p (y b). The tests also check every
comparison directly. This is why restricting the proposed rule
to ordered normal arguments would still be unsound.

## Automatic synthesis

The procedure `refute_preservation` takes an arbitrary nonerasing
operator with at most one free name. It applies the symbolic argument
above and searches the argument tree breadth first. When it finds
r S with second argument m T a₁ … aₙ, it generates

    m = λt a₁ … aₙ.D(t a₁ … aₙ).

The second argument must expose m without any intervening lambdas.
Its remaining arity determines n. The proof just given works for
all n including zero, and allows further arguments of r. The tests
rediscover both paths from scratch before comparing them to the
fixed schedules. This procedure refutes an asserted closure property.
It does not infer divergence of the operator in isolation. An
unsuccessful search gives no verdict.

## An independent check with literal Ω

Here are simpler probes with no order restriction. Write d = λx.x x
and R = λu.u d. Use

    M₀ = λa v.X a (v v)           M₁ = λa b v h.h a b (v v)
    Tₖ = λz.z R Mₖ.

Give Wₖ the argument Tₖ and use the same schedule. Make one
additional choice, argument 1 + k. The resulting closure has body
i i with both references pointing to the closed d. Thus this
occurrence is exactly Ω. The verifier inspects the body and its
environment. No inference is drawn from a timeout.

    python3 word_resets.py 01000110100001100110000111000000111100111010
    python3 -m unittest test_word_resets

The [record](../results/resets44.json) separates the two literal
checks from the two calculations with r and m. We have proved
Wₖ belongs to E for k ≥ 4 by the k = 4 proof of note 68 and closure
under composition with B. These calculations give no answer at
k = 2 or 3. Most importantly, none of the probes is established
to be supplied by the original 44-bit computation. That application
still needs its own proof.
