# A delay of 2, 7, 37, then 161,914

*Lambweh note 44 · A finite calculation for an open full-normalization problem*

The tenth [original holdout](../results/frontier44.csv) reaches a lambda in 27 weak-head steps. What happens underneath it is open. Here is a reduction to a much smaller question and a checkable reason why short traces misled us.

    01000110100001011000011100000011110011101010
    (λx.x x) F
    F = λx.x (λy.x (λa b.y (a b))) x

After a finite prefix, we can keep following a particular nested F call. For an arbitrary part Q of the computation, we can ask how many transitions are possible before the machine must apply Q. The answer depends dramatically on the number of layers around it.

| Initial layers | First transition index with Q exposed |
|---:|---:|
| 1 | 2 |
| 2 | 7 |
| 3 | 37 |
| 4 | 161,914 |
| 5 | None through 3,000,000 |

The first four are exact for the symbolic procedure below. The fifth is a lower bound. These count transitions of a chosen subcomputation. They give neither the weak-head time nor a normal-order running time.

## Why a nested call matters

Every binder uses its parameter. The λI argument in [note 34](34-nonerasing.md#the-permission-to-look-anywhere) shows that **an infinite beta reduction anywhere would exclude a beta-normal form**. We may therefore follow an operand even if ordinary weak-head evaluation ignores it. Every transition below contracts at least the current F redex and finds another one in a subterm of the reduct.

Write UV for composition and U⟨V⟩ for application. Use letters F, B and boxes [U]. Their actions on words are

    B⟨x⟩   = [x]
    [U]⟨x⟩ = U x
    F⟨x⟩   = x⟨x B⟩⟨x⟩.

Here B is the operation of building a box. No expansion of a beta redex is needed to introduce B. More precisely define the action context C of a word by composing the following contexts from right to left, using fresh binders.

    C_F(t)   = F t
    C_B(t)   = λa b.t (a b)
    C_[U](t) = λb.C_U(t b)

A term u represents U if u z reduces to C_U(z) for a fresh z. Substitution allows any operand in place of z. If u represents U, then λy.u (λa b.y (a b)) represents U B. The actual F contraction therefore gives exactly the third action above. If t represents T then C_B(t) represents [T], and C_[U](t) represents UT. This verifies the other two actions. In a composed action we can reduce the innermost argument first. We can stop at any literal F call in the resulting context. This explains why the word calculation produces actual forward beta reductions even when the selected occurrence lies under binders.

Starting with F⟨F⟩, the 32nd letter action of the recursive word calculation encounters F⟨Z [[Z]]⟩ with Z ending in F. The [prefix routine](../suffix_orbit.py) checks the original syntax and finds this shape.

## Throw away the prefix

For a string of boxes W, let dW be the concatenated contents. W⟨x⟩ then represents (dW)x. At a call F⟨W⟩ there are two cases of interest.

* If W = P F R with the **last exposed F** indicated, expand to W⟨W B⟩⟨W⟩. Select the subcall F⟨R⟨W B⟩⟩.
* If W consists of boxes and dW = P F R, the same expansion gives ((dW) W B)⟨W⟩. This acts as (dW)⟨W⟨[W]⟩⟩, hence (dW)⟨(dW) [W]⟩. Select F⟨R⟨(dW) [W]⟩⟩.

In both cases R consists of B and boxes. The prefix P no longer matters except through the word supplied to R. A failure of either shape test is inconclusive.

## Record only depth and suffix action

Assign W the pair (n,f) when n strips first expose an F and f is the action of the suffix after its last exposed F. Each prior strip requires a word entirely of boxes. Only words for which the recursive calculation is defined are used. Write p(x) for the operation of composing a projected word x on the left. Juxtaposition of actions means function composition. B increases the depth by one.

The product of x = (n,f) and y = (m,g) is

    x · y = y                                if m ≤ n
          = (n, f p((m−n−1,g)))              if m > n.

Indeed, strip both factors until the first F appears. In a tie the right factor wins. When the left wins the right still consists entirely of boxes, so its action prefixes the contents of one more strip. This proves the formula. It gives an associative product on these projections through concatenation of words.

The two selected calls now have the following remarkably short descriptions.

    (0,f)  ↦  f((0, f B))
    (1,f)  ↦  f((0, f p((1,f))))

The observed entry Z [[Z]] projects to (0,p((1,id))). The code interns repeated expressions and uses two identities. Both follow from the product law.

    p(x) p(y)     = p(x · y)
    p((n+1,f)) B  = B p((n,f))

## A calculation that works for every Q

Write L(Q) = p((0,Q)). Begin at (0,Lᵏ(Q)). Leave Q as a formal variable. The [symbolic machine](../suffix_orbit.py) implements the two identities above, and stores Q followed by more operations as an unevaluated composition. It stops when Q is first the outermost operation of the state. At the four finite returns it checks that the state is (0,Q L(H)) for a computed H, possibly containing Q. The stop rule deliberately leaves Q uninterpreted even if a particular substitution would permit further simplification.

This gives a finite universal calculation by substitution. Until that return the same steps work for every admissible Q, since every rewritten expression is an identity and the machine never branches on Q. The check also requires depth zero at every intermediate state. The sequence in the opening table comes from these computations. In particular any admissible five-layer instance supports at least three million further nested F contractions.

There is a short connection to the actual program. At depth one with f = Lᵏ(Q) and k ≥ 2, the next state is (0,Lᵏ⁺²(Q)). Indeed f p((1,f)) reduces to L²(f) by multiplying the two adjacent prefixes twice. Applying f to a depth-zero pair leaves that pair unchanged.

## A return theorem for every positive k

There are only two possibilities starting at (0,Lᵏ(Q)). Either the formal calculation continues forever at depth zero, or its first exposure of Q has the form (0,Q L(H)). In particular a positive-depth obstruction cannot occur before that exposure. This part does not depend on a step limit.

Here is the integer invariant. Write pᵢ(g) for p((i,g)). Give each action string two boundary numbers a and b, reading from left to right. A B decreases the number by one. A pᵢ(g) requires the number to be exactly i+1+b(g) and leaves it unchanged. Adjacent boundaries must agree. Use the following recursive conditions.

* The opaque Q has right boundary −1. Also admit Q L(H) with b(H) = −2 and the same right boundary −1.
* An ordinary string begins with p₀, has left boundary a ≥ 0 and right boundary b ≥ −2. Every child g is itself admitted.
* A running outer string is ordinary and has b ≥ −1. Initially Lᵏ(Q) has a = b = k−1.

First check that appending a multiplier at a matching boundary preserves admission and both outside numbers. It may meet a final pᵢ(g). When the incoming index j ≤ i, multiplying the two prefixes simply keeps the incoming one with the same boundary. For j > i, the product law appends pⱼ₋ᵢ₋₁(h) inside g. Its required boundary is j−i+b(h), exactly b(g) by the original match. This recursion descends into a proper child. A leading p₀ remains p₀. At a bare Q the match requires j+1+b(h) = −1, so j = 0 and b(h) = −2. At Q L(H) the new L replaces the old one. This proves the claim. Appending B to a running string is also legal. The right boundary falls by one, and moving B left past a positive-index multiplier preserves both outside numbers. It cannot cross the leading p₀.

Now give a pair (m,h) the number m+b(h). Acting right to left, the pair at a boundary c always has number c−1. This holds initially for (0,f B) at the right of f. Moving past B increases both numbers by one. At pᵢ(g) the pair has number i+b(g). If m ≤ i it passes unchanged. Otherwise the new pair has depth i and its action is g with pₘ₋ᵢ₋₁(h) appended at a matching boundary, as above. Its number is again i+b(g).

The leading p₀ therefore returns depth zero with right boundary a−1 ≥ −1. The action is either ordinary or Q L(H). It cannot be a bare Q, since we started with f B and only kept an action or appended a multiplier. This closes the induction.

One consequence is that a nonreturn at any layer would imply nonreturn at every higher layer, by substituting another L around the formal variable. For this particular program, proving nonreturn at five layers would suffice for full divergence. A finite return would give a new concrete state to study.

## Where it happens

In a run of three million transitions, the **only** depth-one states occurred at the following zero-based indices.

    2, 3, 7, 11, 16, 20, 161936, 323853, 485769

The first 100,000 transitions could easily suggest that the last such visit was at 20. It was followed by a gap of 161,916. At indices 20, 161936 and 323853 there are two outer L layers. The next step makes four. The symbolic delay above accounts for 161,914 more transitions in each gap. At 485769 there are **three** layers and the next step makes **five**.

The interesting open question is whether one can classify returns for arbitrary k, or show that some layer never returns. A finite run, however long, does not certify divergence. This experiment is separate from the census checker.

## Reproduction

    python3 -m unittest test_suffix_orbit
    python3 suffix_orbit.py 3000000
    for k in 1 2 3 4 5; do python3 suffix_orbit.py --layers "$k" 3000000; done

The tests compare the first 23 projected states with explicit words, check the product on examples including tied depths, verify the integer boundaries on the interned expressions, and reproduce all four finite symbolic returns. Long runs retain the expression graph in memory.
