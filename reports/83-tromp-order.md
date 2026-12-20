# U preserves normalization. Y does not.

*Lambweh note 83 · A domain theorem and a 52-bit separating input*

Use full β-normalization N of open or closed λI terms, including
reduction under lambdas, without η. In ordinary application put

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              U = S X

where X is rigid. [Note 82](82-tromp-self.md) proved N(U Y) in
15,360 word states and left N(Y U) open. There is a genuine difference
between the two operators.

* **N(U a) ⇔ N(a)** for every λI term a.
* **N(U a b) ⇔ N(a ∘ b)** where ∘ denotes composition.
* There is a closed β-normal Z with **N(Z Y) and ¬N(Y Z)**.

Thus the easy order U Y follows immediately from N(Y). That follows
from [the proof of N(H)](78-tromp-bound.md). The same proof strategy
in the reverse order is impossible. The specific input U may still
be in the domain of Y. [Note 84](84-tromp-relay.md) reduces that
question to two tests.

## How to compare operators beneath lambdas

Write f ≈ g if they are interchangeable for N in all nonerasing
contexts with capture avoided. It suffices that N(f a₁ … aₙ) and
N(g a₁ … aₙ) agree on all finite lists, including open arguments and
the empty list.

Here is a proof for λI. Mark finitely many places for replacement.
Assume the filled term with f normalizes. Induct lexicographically on
its maximum β-reduction length, the number of marks and the size of
the context. The first number exists by [note 34](34-nonerasing.md).
If the context has a β-redex with the marks treated as variables,
contract it on both sides. The maximum length on the source side
decreases, even if marks get copied. Otherwise strip leading lambdas.
An ordinary variable head reduces the proof to the arguments, each
with no larger maximum length or number of marks and a smaller
context. For a marked head, freeze **that occurrence** as literal f
and apply the induction to all other marks, decreasing their number.
Now use the list hypothesis on the resulting arguments to replace the
head. This proves one direction. Interchange f and g for the other.

Consequently, when two terms always expose rigid heads after k
arguments, it suffices to compare the k-argument conditions. Additional
arguments need only normalize. For shorter lists pad to k with fresh
variables since N(t) ⇔ N(t X). All rigid names in a normalization
question may be identified. This extends the exposed tests of
[note 71](71-tests.md) to higher-order uses. No equality of normal
forms or costs is intended.

## The exact action of U

Temporarily use the words of [note 81](81-tromp-transfer.md), with
composition by juxtaposition and application in angle brackets. Put

    [v] = B⟨v⟩        L(v) = C [v]        m = L(X)
    D = m m [m m m]                       D₂ = [D] B²
    M = X m L(X m)                        J = X L(M) B.

By note 71, m takes every normalizing term to a normalizing term.
For clarity, m⟨u⟩ applied to two more variables v,w gives, in ordinary
application, X (u (X (u (λp.X (u (v (w p))))))). The abstraction passed
to the inner u is inert when u normalizes and v,w are rigid. Indeed
its first actual argument enters under w, and all later arguments
are retained by the rigid head. The outer u receives a neutral input.

J also preserves normalization. In words,

    M [t] = X m m [m t]
    J⟨t⟩  = X⟨m⟨m m [m t]⟩⟩.

Probe m m [m t] on a fresh variable. The two outer m's preserve
normalization, and m t X normalizes whenever t does. This proves
N(J⟨t⟩) ⇔ N(t), using nonerasure for necessity.

For arbitrary a,b put v = J a b. The formula for S in note 81 gives

    U⟨a⟩⟨b⟩ = m L(X m m L(v)) ≈ D [[v]].

Indeed D [[v]] = m C [X m m m [v]]. The last m [v] is C [X v],
and since v begins with X, adjacent rigid letters collapse to one
by [note 63](63-three-questions.md). Now return to ordinary application.
Note 71 gives N(D h d e) ⇔ N(h (d (e X) X)). Substituting
h = [v] ∘ c, probing the resulting composition and using the J lemma
above gives the five-input law

    N(U a b c d e)  ⇔  N(a (b (c (d (e X) X) X))).

In detail the condition is N(v ∘ (c (d (e X) X))). On a fresh variable
this is J applied to the expression on the right, with v expanded as
J ∘ a ∘ b. The formula also shows why the first two arguments play
different roles. Padding with fresh variables gives the two shorter
claims, since substituting a neutral variable-headed normal term for
a fresh variable preserves and reflects N.

We also get U X ≈ D₂. Either pad the five-input formula on the left
or expand U X directly. With four arguments left it has a rigid head
and condition N(a (b (c (d X) X) X)), exactly that of D₂. In fact
the [word checker](../tromp_relay.py) compiles U X to the literal D₂
word after discharging the rigid cuts.

## A witness for Y

In ordinary application define closed normal forms

    δ = λx.x x       r = λu.u δ       m₀ = λa v.v v a
    Z = λf a b.b r m₀ a f

    0000000101010110000110000110100000010110101101101110

The last line is Z in BLC. The application Z Y reduces to
λa b.b r m₀ a Y, which normalizes. So does U Z by the domain theorem.

For Y Z we can make the two closed functions r and m₀ meet. First
compute Y q with a fresh rigid q. Expose a variable head, descend
into its last argument and repeat. After **nine** descents there is
a head q with **four** arguments. Call them F,A,B′,C′. Take B′ with
its environment, apply it to fresh rigid names r′ and m′ and follow
the last argument **eighteen** times. This exposes r′ whose first
argument exposes m′ with one operand T and no intervening lambda.
These are finite [closure-machine checks](../tromp_order.py) on the
literal H of [note 77](77-tromp-size.md). That spelling matters for
step counts. The displayed normal C gives the same normalization
claim by β-conversion.

Restore q = Z in the first calculation. We can now contract

    Z F A B′ C′ →* B′ r m₀ A F C′.

Reduce inside the prefix B′ r m₀. All the second calculation's steps
lift under substitution of Z for q, r for r′ and m₀ for m′. Some earlier
redexes are now available, but we are free to leave them untouched.
Inside the resulting term we can contract

    r (m₀ T) → (m₀ T) δ →* (δ δ) T.

This exhibits a literal self-loop, so nonerasure rules out a full
normal form. Y Z itself has a head normal form. The divergent redex
is internal. The proof uses the freedom to continue inside an argument
of q **before** contracting the newly enabled outer application.

The same schedule works for any two closed normal functions r,m₀
such that r (m₀ T) diverges for every λI term T. This does not identify
U with one of those probes.

    python3 tromp_order.py
    python3 -m unittest test_tromp_relay
