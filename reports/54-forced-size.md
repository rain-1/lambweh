# A stack that triples the price of an answer

*Lambweh note 54 · Conditional lower bounds for three full-normalization questions*

What would it take for the three [remaining 44-bit inputs](../results/open44.csv)
to have finite beta-normal forms? Count variable occurrences in the ordinary
unshared normal form, including bound occurrences. Call this count ν.
All three reach weak head. **Full normalization is open for all three.**

| Original row | Closed BLC | Lower bound on ν if finite |
|---|---|---:|
| 9 | `01000110100001011000011100000011110011011010` | 2^346071 |
| 13 | `01000110100001100110000111000000111100110110` | 2^239944 |
| 14 | `01000110100001100110000111000000111100111010` | 2^56402 |

Two different arguments give these bounds. Neither assumes that syntax size
is monotone during beta reduction. In fact a single contraction can decrease it.

## Three uses of the first argument

Use the finite trees of [note 52](52-turn-trees.md). The two programs
differ in the leaf A. In both families, D u = λa b.u (b a),
E u = λa b.u (b (D a)), S(u,v) = λb.u (b v), and J(v) = S(D v,E(D v)).
For a variable z the leaves satisfy

    Left    A z = S(z,J(z))
    Right   A z = S(D z,J(z)).

Every tree normalizes. More precisely, **its normal form starts with a
lambda whose variable occurs exactly three times**. For A, substitute
the definitions into the last display. D z and E(D z) each contain one
z, and the first argument of D z occurs once. Thus J(z) has two z's.
There is one more in the first operand of S. The two leaf normal forms
have 11 and 12 variable occurrences respectively.

For the induction, normalize u and v first. In S(u,v) the first binder
of u is replaced at its three uses by b applied to the normal form of v.
This substitution has a variable head and creates no new redex. Thus the
new b occurs exactly three times as well. The same calculation with
b a and b (D a) proves the result for D and E. In particular,

    ν(S(u,v)) = ν(u) + 3ν(v)
    ν(D u)    = ν(u) + 3
    ν(E u)    = ν(u) + 9.

Here D a in the last line has three variable occurrences.

## A bound on an unfinished application

Put m = ν − 1. If the tree machine finishes the call x y with tree R,
then

    m(R) ≥ m(x) + 3m(y).

Induct on the returning computation. D u applied to y returns S(u,y),
giving equality. E u applied to y returns S(u,D y), with three units
of slack. A applied to y returns the corresponding expression in the
leaf display. Now ν(J(y)) = 4ν(y) + 39, so the returned size is
13ν(y) + 117 or 13ν(y) + 120. Either suffices.

Finally S(u,v) applied to y calls y v and then applies u to that result.
Using the inductive bound twice gives

    m(R) ≥ m(u) + 3m(y) + 9m(v).

The required right side is m(u) + 3m(y) + 3m(v) + 3. The difference
6m(v) − 3 is positive since every tree has m at least 10.

With k pending trees and a live application, the current right operand
lies under k + 1 applications. Its contribution alone gives

    ν(final tree) ≥ 1 + 10 · 3^(k+1).

By note 52 the original term normalizes exactly if the machine finishes,
and the answer is beta-equivalent to the input. In one million transitions
after entering the pure tree machine, the largest observed k + 1 was
218345 on the left and 151386 on the right. A single visit to that depth
is enough. The stack may subsequently shrink.

## The third program counts rigid variables

Use the forward composition words of [note 41](41-head-projection.md).
A word is a composition of A, B, boxes [U] = B applied to U, and
rigid variables X. Each X stands for an actual variable introduced when
looking under a lambda. Here we never cut an arbitrary box to a variable.

We need two elementary facts, assuming the parent normalizes. The terms
are λI, so every subterm normalizes too, by [note 34](34-nonerasing.md).
Applying a normal form to a neutral argument, meaning a variable with
zero or more normal arguments, cannot decrease ν. Either the application
is already normal or the first binder is replaced everywhere by a term
with at least one variable and no new redex. Also, every free variable
occurrence survives at least once during λI normalization.

The search applies a nonsingleton word to a fresh X. This removes a
leading lambda and renames its variable without changing ν. It expands
the application with the forward word equations. Then it can take any
of the following steps without increasing ν.

* Split at a rigid letter. In U X V the body of the composition is
  U applied to X applied to (V z), with the parentheses U (X (V z)).
  The neutral argument preserves the size of U and includes at least
  the size of V. The one-sided cases omit the absent component.
* Open a singleton box [U]. Its body applies U to a neutral argument.
  Similarly a leading B in B U can be removed, as the body has the
  form λv w.(U z) (v w) under the composition binder z.
* Inside a box shorten X V X to one fresh rigid letter and also examine
  V separately. To see this in an arbitrary context, reassociate the
  factor as λs.x (V (y s)). Temporarily replace it by a fresh r and
  normalize the context. This terminates by the substitution argument
  of [note 53](53-box-cycle.md). There is at least one r in the result.
  Restore the factor at every r. At a head r with arguments, the first
  argument enters under y and the entire result still has head x.
  Each remaining argument survives. With zero arguments the displayed
  lambda remains. Induction on the normal context, restoring inner
  occurrences first, shows the restored count dominates the shortened
  one and also ν(V), since V receives a neutral argument. This includes
  the adjacent case X X, where there is no middle to examine.

Consequently every number of rigid occurrences observed after a probe is
a lower bound for the original ν. The implementation counts multiplicities
in shared words, rounding **down** to 24 significant binary digits after
aligning summands by right shifts. Each operation gives a lower bound
by induction. A separate estimate of the number of A's orders the search.
Changing the order can affect how strong a bound is found within the budget.

## Reproduction and scope

    python3 -m unittest test_forced_size
    python3 forced_size.py --trees 1000000 --words 100000 \
        01000110100001011000011100000011110011011010 \
        01000110100001100110000111000000111100110110 \
        01000110100001100110000111000000111100111010

[The implementation](../forced_size.py) supplies no census verdicts.
The counts apply to the expanded mathematical normal forms. They impose
no comparable lower bound on storage with sharing, on the number of
contractions, or on the length of a proof. A proof of unbounded stack
depth or unbounded rigid counts for the corresponding run would exclude a
normal form. No finite observation of either quantity does so.
