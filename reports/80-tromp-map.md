# The first failure of Tromp's operation can be arbitrarily late

*Lambweh note 80 · A self-application recurrence inside composition*

Write B f g x = f (g x), [u] = B u and use ordinary application
except for explicit composition ∘. Consider

    𝒟(X) = X ∘ X ∘ [X] ∘ B.

In the notation of [note 77](77-tromp-size.md), 𝒟(X) = (T A) X,
S = 𝒟(C) and R = 𝒟²(C). We ask for full β-normalization N, under
lambdas too, without η. Work throughout in the nonerasing λI calculus.
Every term here uses each of its binders at least once.

**For every n ≥ 1 there is a closed β-normal X whose first failure of
full normalization under 𝒟 is exactly iterate n.** The failing iterate
still has a head normal form. No finite number of successful iterations,
on its own, guarantees the next.

## What changes in a list of arguments?

For k ≥ 1 put

    X = λf.f U₁ … Uₖ                 V = the list U₂,…,Uₖ.

The list may have repetitions. All entries are independent of f.
To see the next list, apply 𝒟(X) to t and expand just the three X's.
A list after a term means apply it to the entries in order.

    𝒟(X) t = X (X ((B X) (B t)))
            →* (B X) (B t) U₁ V U₁ V
            →* X ((B t) U₁) V U₁ V
            →* t (U₁ U₁) V V U₁ V.

This computation is under the defining lambda of 𝒟(X). The whole
result has the original list shape. Its length goes from k to 3k−1.
Its **only new entry** is the self-application of the old first entry.
The rest are copies. If U⁽⁰⁾ = U₁ and U⁽ⁱ⁺¹⁾ = U⁽ⁱ⁾ U⁽ⁱ⁾ then

    N(𝒟ⁿ(X))  ⇔  N(U⁽ⁿ⁾) and N of every entry of V.

All earlier first entries are subterms of U⁽ⁿ⁾. Necessity follows by
[nonerasure](34-nonerasing.md) and sufficiency by normalizing the
arguments under the variable head. The head calculation still works
when an entry diverges.

## An exact countdown

Let δ = λx.x x. For m ≥ 1 and k ≥ 2 define the closed normal form

    W(m,k) = λx₁ … xₘ.x₁ x₂ … xₘ δ … δ       (k trailing δ's).

When m ≥ 2, give W(m,k) to itself. After the first contraction the
remaining m−1 variables and the first δ fill the m parameters of the
inner W. That δ survives in the body and all remaining δ's are
appended. Thus

    W(m,k) W(m,k) →* W(m−1,2k).

For m = 1 the result instead has the redex δ δ at its head, which
contracts to itself. Start with Xₙ = λf.f W(n,2). After n−1 iterations
the first argument normalizes to W(1,2^n). At iterate n it diverges.
By the list theorem the entire term then lacks a normal form, as do
all later iterates. For immediate failure even λf.f δ suffices.

## A class safe at every depth

Let E be the operators sending every normalizing open λI input to a
normalizing output. If X belongs to E, so does 𝒟(X). For normalizing
t, the term X ∘ [t] normalizes. On a fresh variable v its inner call
[t] v gives t ∘ v, which normalizes because v applied to a fresh name
is neutral. Then X can be used once there and twice more in

    𝒟(X) t = X (X (X ∘ [t])).

This proves closure by induction. Membership in E is a separate
universal obligation. The countdown gives no verdict on Tromp's C,
which has a different shape. The specific second iterate is studied
in [note 81](81-tromp-transfer.md).

    python3 -m unittest test_tromp.Tromp.test_delayed

For n from 1 through 6 this checks the successful iterates by explicit
normalization, the sizes in the doubling law, the final self-loop on
the first argument and weak-head success of the failing iterate. The
all-n result follows from the equations above.
