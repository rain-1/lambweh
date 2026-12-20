# Two applications of one operator

*Lambweh note 95 · What the 76-call families test*

Take full β-normalization N in λI, without η. In ordinary application
let X be rigid and put

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X.

Switch to composition by juxtaposition and application in angle
brackets. Use [u] = B⟨u⟩ and define

    P = S [X]                    L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B
    O(t,v) = t L(t) L(t) L(v)    K_t(v) = L(t) L(O(t,v))
    Z_t(v) = [K_t(v)] B²         o = O(P,J(P) X)
    α = X (C⟨P B⟩)              β = S⟨α⟩                    j = J(α)
    z = o β                      b(e) = X z z [e]
    e = z S [b(z)] B X           h = b(e)
    k(v) = z [Z_h(v)] B²         T(v) = z⟨z⟨k(v)⟩⟩
    d = C⟨h [X] B⟩              g(v) = j o B B [v] B.

For v₂ and v₃ of [note 94](94-tromp-rows.md) at Q = β the result is

    N(F⟨X⟩⟨β⟩)  ⇔  N(h⟨g(v₂)⟩) and N(h⟨g(v₃)⟩).

**Both judgments are open.** Each implies N(h⟨C⟨h d⟩⟩), which is
equivalent to the smallest individual generator of the twelve. We give a
finite proof of that equivalence and a rule for infinitely many inputs.
The code checks the finite parts. The transfer to arbitrary inputs
is a mathematical proof below.

## A finite proof with 564 calls

Write U₀ for the fixed normalizing second operand of volume 996.
[Note 93](93-tromp-specialize.md) gives, for any t,u,

    N(β⟨t⟩⟨u⟩)  ⇔  N(j⟨t⟨u⟨X⟩⟩⟩).

Open each β⟨k(vᵢ)⟩⟨U₀⟩ with this rule. Keep the two operand
judgments separately, which is exact by nonerasure. The 76 additional
calls in each case have a single first operand

    tᵢ = Z_h(vᵢ [U₀⟨X⟩]).

The [checker](../tromp_rows.py) verifies the formula and checks
that replacing tᵢ by X throughout the 76 pairs gives the same set
in every row. Each set has three generators by note 92. Instead of
taking those three as hypotheses, open the second operands, then
the second operands of the resulting calls and so on. The first
operand stays fixed. The resulting dependency graph is acyclic with
564 distinct calls in each case.

For every pair the checker counts calls remaining after the displayed
β rule and subtraction of both operand lists.

| v volume | 0 extra | 77 extra | 154 extra | 231 extra |
|---:|---:|---:|---:|---:|
| 1 | 564 | 0 | 0 | 0 |
| 17,189 | 1 | 0 | 22 | 541 |
| 21,485 | 1 | 563 | 0 | 0 |

In the first row assume N(t₁). In dependency order each second
operand now normalizes by the earlier calls. The zero column proves
the call itself. The same induction works for a second graph of
564 calls obtained by opening k(X) itself, this time with fixed
first operand p = Z_h(X). In particular

    N(k(X)) ⇔ N(p).

Necessity also follows directly from the occurrence of p. Finally,
opening t₁ and p produces identical lists of conditions. Since U₀
normalizes, this proves

    N(β⟨k(X)⟩⟨U₀⟩) ⇔ N(k(X)) ⇔ N(p) ⇔ N(K_h(X)).

The last step probes p at X and collapses X X. The other rows of
the table describe the limits of this particular subtraction rule.
Positive entries do not establish independence.

## The shared premise

Write A for N(K_h(X)). Use ≈ for interchangeability for N in all
λI contexts. [Note 83](83-tromp-order.md) proves it suffices to
compare all finite application lists. Short lists can be padded with
fresh variables. A word beginning with X will be called rigid.

For rigid w the following hold.

    N(K_h(w)) ⇔ A and N(w)
    K_h(w)⟨X⟩ ≈ d                         given N(K_h(w))
    A ⇔ N(h⟨C⟨h d⟩⟩).

To see this, probe O(h,w). The inner L(w)⟨X⟩ is C⟨w X⟩, which
is interchangeable with C⟨X⟩ given N(w), by rigidity. Hence
N(O(h,w)) is equivalent to N(w) and N(O(h,X)). The latter is
exactly N(h⟨C⟨h d⟩⟩) by probing and using C⟨X⟩ ≈ [X] B.
In particular it implies N(d). Now

    K_h(w)⟨X⟩ = C⟨h C⟨O(h,w) X⟩⟩.

Normalization requires N(O(h,w)) by nonerasure. Given that, the
inner rigid word ending in X collapses to X, giving d. This proves
all three assertions, including the converse for A.

## How little j can see

If q⟨X⟩ ≈ q′⟨X⟩, then N(j⟨q⟩) ⇔ N(j⟨q′⟩).
The [observer](../tromp_observe.py) verifies this by the word rules
of [note 79](79-tromp-r.md). A marked q may be applied only to X.
At that point replace q⟨X⟩ by a new letter standing for its literal
value. Applications of the new letter are saved literally and their
arguments may contain no unobserved q. Freeze an entire judgment
as soon as q is absent. This includes all side conditions. A cycle,
a different probe or an escape into a saved argument fails the check.

Five expanded word judgments and one use of the probe give eight
frozen judgments. None is assumed true. They are the same contexts
of the probe value on both sides, proving the implication.

A implies N(j⟨K_h(X)⟩). Indeed the second 564-call calculation above
gives N(β⟨p⟩⟨U₀⟩), hence N(β⟨p⟩⟨X⟩) by cutting U₀. The β rule
gives N(j⟨K_h(X)⟩) up to rigid collapse. The observation rule
compares K_h(X) with **any K_h(w)** having the same probe d.

## Replacing a family by two boxes

Assume A. For any rigid w and arbitrary q we have

    N(β⟨Z_h(w)⟩⟨q⟩)
       ⇔ N(j⟨K_h(w (q⟨X⟩))⟩)
       ⇔ N(w (q⟨X⟩)).

The first line uses Z_h(w)⟨a⟩ = K_h(w a) from
[note 81](81-tromp-transfer.md). The second uses nonerasure for
necessity, then the shared premise and observation rule for
sufficiency. In particular we need no assumption on N(q).

But the last condition is exactly N([[w]]⟨q⟩), by probing [w] q.
An outer X retains the condition and absorbs any further normalizing
arguments. Consequently

    X (β⟨Z_h(w)⟩) ≈ X [[w]]
    z⟨Z_h(w)⟩ ≈ o⟨[[w]]⟩.

For the second line, o⟨a⟩ uses a only in the composition J(P) X a,
as seen by opening its last L. This is the reason for keeping the
outer X in the first line.

Now k(v)⟨u⟨X⟩⟩ = z⟨Z_h(v [u⟨X⟩])⟩ by box fusion. Apply the rule
with w = v [u⟨X⟩]. For every rigid v and arbitrary u this gives

    N(β⟨k(v)⟩⟨u⟩) ⇔ A and N(g(v)⟨u⟨X⟩⟩).

Here A is necessary even before using the rule. The left contains
Z_h(v), and probing it requires K_h(v X), hence A. As before compare
all arguments under X. Given A we obtain

    X (β⟨k(v)⟩) ≈ X [g(v)]
    z⟨k(v)⟩ ≈ o⟨[g(v)]⟩.

There is an infinite easy class in the first formula. If v = X
and u⟨X⟩ takes every normalizing input to a normalizing output,
then X [u⟨X⟩] ≈ X by the list test. The remaining condition
N(j⟨o⟨[[X]]⟩⟩) has a direct proof in 15,482 word states. Thus
only A remains. This includes every normalizing u = S⟨r⟩ with r
rigid. Indeed u⟨X⟩ ≈ Z_r(X), which takes a to K_r(X a).
The shared-premise calculation for r in place of h applies here,
and N(u) supplies N(K_r(X)) by two probes.

## Why the same h returns

Under A we have N(h). Probing h exposes z⟨e X⟩, hence β⟨e X⟩.
Probing this last application and using the β rule gives
N(j⟨e⟨X⟩⟩) because e ends in X. For any a and q we therefore get

    N(β⟨e a⟩⟨q⟩)
      ⇔ N(j⟨e⟨a⟨q⟨X⟩⟩⟩⟩)
      ⇔ N(a⟨q⟨X⟩⟩)
      ⇔ N([a]⟨q⟩).

The middle equivalence holds because the last X of e turns a
normalizing argument into a neutral one. Nonerasure gives necessity.
Thus X (β⟨e a⟩) ≈ X [a] and z⟨e a⟩ ≈ o⟨[a]⟩. Expanding h gives

    N(h⟨a⟩) ⇔ N(z⟨o⟨[a]⟩⟩)              given A.

Taking a = g(v) proves N(T(v)) ⇔ A and N(h⟨g(v)⟩). Necessity
of A follows already from k(v) inside T(v).

## The premise is inside both arguments

We can now drop A from the final criterion. The replay finds a
literal copy of **Z_h(J(h))** inside each of v₂ and v₃. It checks
the whole word and descends only through box contents, without
opening any suspended application. Thus either N(h⟨g(vᵢ)⟩)
requires N(vᵢ), hence N(Z_h(J(h))). Probe this last term. The
result K_h(J(h) X) requires A by the rigid-word calculation above.
This proves the claimed two-test criterion by note 94. In fact
each of the eight retained generators forces A, since each contains
k(vᵢ) either directly or through a saved operand.

    python3 tromp_rows.py
    python3 tromp_observe.py
    python3 -m unittest test_tromp_rows test_tromp_binary

This is a full-normalization criterion. The position of this test
inside Y Y is given in [note 90](90-tromp-common.md). Divergence of
either judgment would settle the original 44-bit term
by [note 82](82-tromp-self.md). A positive answer to both
would settle only the smallest fixed test.
