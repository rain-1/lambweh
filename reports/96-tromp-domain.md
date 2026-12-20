# The domain of h has a fixed part and a six-test part

*Lambweh note 96 · Removing the assumption from the reset rule*

Work in λI under full β-reduction without η. Write N for existence
of a β-normal form and ≈ for interchangeability for N in all λI
contexts. X is a rigid variable. In ordinary application use

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w)))).

From here juxtaposition means composition, angle brackets mean
application and [u] = B⟨u⟩. Put

    S = C C [C] B               P = S [X]                    L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B
    O(t,v) = t L(t) L(t) L(v)   K_t(v) = L(t) L(O(t,v))
    Z_t(v) = [K_t(v)] B²        o = O(P,J(P) X)
    α = X (C⟨P B⟩)             β = S⟨α⟩                    j = J(α)
    z = o β                     b(e) = X z z [e]
    e = z S [b(z)] B X          h = b(e)
    M = o B                     h₀ = X z M.

The lowercase h occurs in both surviving applications of
[note 95](95-tromp-observe.md). The new result is an exact domain
theorem for arbitrary a.

    N(h⟨a⟩) ⇔ N(h) and N(h₀⟨a⟩)
    N(h)    ⇔ N(z⟨S⟨h₀⟩⟩) ⇔ N(K_h(X)).

**N(h) remains open.** There is an unconditional proof of N(h₀).
If h normalizes, h ≈ h₀. If it fails, its domain is empty.
We give finite tests for both parts below.

## A reset with its exact price

For every t we have

    z⟨t⟩ ≈ M⟨j t⟩.

Indeed [note 93](93-tromp-specialize.md) gives
N(β⟨t⟩⟨q⟩) ⇔ N(j⟨t⟨q⟨X⟩⟩⟩) ⇔ N([j t]⟨q⟩).
Putting X on the left makes all longer argument lists agree.
Shorter lists can be padded with X. By the context lemma of
[note 83](83-tromp-order.md), X (β⟨t⟩) ≈ X [j t]. In o⟨u⟩
the only use of u is under J(P) X, proving the formula.

Let c be any word ending in X. Then

    N(b(c)) ⇔ N(j c)
    b(c) ≈ h₀   given N(j c).

For necessity probe b(c) with X. This exposes z⟨c X⟩ and hence
β⟨c X⟩. Probe the latter with X and apply the rule from note 93.
Since c ends in X the result requires N(j⟨c⟨X⟩⟩), exactly N(j c).
For sufficiency, j starts with X, so j c begins and ends with X.
Given N(j c) it is interchangeable with X by
[note 81](81-tromp-transfer.md). More precisely j c a ≈ X a.
The reset above gives z⟨c a⟩ ≈ M⟨X a⟩ ≈ M⟨a⟩. The last comparison
holds because X [X a] ≈ X [a] by testing arbitrary lists, and o
uses its input under X. Thus b(c) and h₀ agree on every first
application under their rigid heads. Use N(h₀), proved independently
by the [replay](../tromp_domain.py), to finish.

## What remains of h itself

The replay proves N(j⟨z⟨X⟩⟩). Apply the reset to c = z X to obtain
b(z) [X] = b(z X) ≈ h₀. Here N(j (z X)) follows by probing and
identifying the two rigid names. Hence

    e⟨X⟩ = z⟨S⟨b(z) [X]⟩⟩ ≈ z⟨S⟨h₀⟩⟩.

The reset with c = e now gives N(h) ⇔ N(j⟨z⟨S⟨h₀⟩⟩⟩).
For arbitrary rigid R = X Q the replay checks that opening
j⟨z⟨S⟨R⟩⟩⟩ and z⟨S⟨R⟩⟩ on opaque Q produces the identical
50 judgments. Four generate them by the closure rule of
[note 92](92-tromp-twelve.md). Their argument volumes are 467,
469, 162,915 and 315,267. Take Q = h₀ since X h₀ ≈ h₀.

Consequently N(h) forces N(S⟨h₀⟩). Probe twice and collapse
J(h₀) X, using that J(h₀) starts with X. This gives N(K_{h₀}(X)).
But N(h) also gives h ≈ h₀, so N(K_h(X)) follows. Conversely h is
a subterm of K_h(X). In particular the shared premise from note 95
costs exactly N(h).

## The automatic domain test

The checker opens h₀⟨Q⟩ with Q opaque. A call Q⟨t⟩ records its
argument and produces a placeholder. No placeholder may be applied
or enter a saved argument. Normalization of each call is necessary
by nonerasure. Given those calls the accepted calculation can be
replayed for arbitrary normalizing values of the placeholders.
This is the unary version of [note 91](91-tromp-binary.md).

There are **101 calls and six generators**. All six have the form

    N(Q⟨Z_r(X)⟩)

for rigid r depending on Q. The program checks the actual word
structures. Following the arguments recursively gives 129 distinct
calls, 97 on K_r(X), 29 on Z_r(X) and three others. The dependency
graph is acyclic. In particular any Q mapping all normalizing terms
to normalizing terms passes, by induction in completion order.

For the literal lists use

    from tromp_domain import Unary, shared, templates
    m = Unary()
    calls, six, inner = templates(m)
    four = shared(m)

In `six` the marker m.q stands for the proposed input a. In `four`
it stands for h₀. The calls in `four` test N(h) itself. The two
uses of the marker are independent. The tests are finite symbolic
reductions and still require decisions on the resulting arguments.

    python3 tromp_domain.py
    python3 -m unittest test_tromp_domain

[Note 97](97-tromp-boxes.md) uses the dependency graph with a
function that only needs two fixed probes. [Note 98](98-tromp-arguments.md)
gives short formulas for the two inputs in the original problem.
