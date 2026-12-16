# From 125 quadrillion steps to a tower of powers

*16 December 2026 · Lambweh note 7*

Adding one bit to the census changes the scale of the longest halt. Two 40-bit terms have costs whose decimal expansions are impractical to write out. Both have finite, exact expressions. We can even decide which is larger. All costs here count weak-head call-by-name beta contractions. No sharing discount applies.

## Three programs

Write S = λf x. f (f x), the Church numeral two. Set H = λx.x S x and J = λx.x (x S) x. Read application left-associatively.

| BLC | Input | Cost |
|---|---|---|
| `0100011010000101100110000001110011101010` | (λx.x x) J | 21,222,650,120 |
| `0100011001101000010110000001110011101010` | (λx.x (x x)) H | 2 + d(Fold([0,0], S)) |
| `0100010110101000010110000001110011101010` | (λx.x x x) H | 20 + d(Fold([0,0,2,0,6,0,2,0,8,0,2,0,6,0,2,0], S)) |

The third is the longest halt through 40 bits. The remainder of the note defines these expressions using natural numbers and finite lists, and proves the comparison.

## Termination comes first

Let level 0 consist of terms beta-reducing to a positive Church numeral. Applying numeral m to numeral n represents nᵐ. Level j > 0 consists of terms that reach WHNF and map each lower level into itself. A positive numeral applied to an endomorphism gives another endomorphism at the same level, by finite iteration. In particular it exposes a lambda even before receiving the iterated argument. These claims use standardization for weak-head evaluation, so reducing inside a term to show that a lambda is reachable suffices for termination.

H and J preserve level 0 by closure of Church numerals under application. Both preserve level 1 as well. If x has level 1 then x S and x (x S) are numerals, and applying either to x returns level 1. The same reasoning works for level 2. So both functions have levels 1, 2 and 3. After one step J J, H (H H) and (H H) H all have level 1. For example, H H has level 2 by taking the first H at level 3 and the second at level 2. This proves all three halts. [church.py](../church.py) checks those finite typing derivations independently of the large arithmetic.

## How to charge every step

Ordinary Church arithmetic loses information about evaluation costs. Attach a **gap list** u = [u₀,…,uₘ] to a numeral M. Start with M f x for fresh, opaque variables. In u₀ steps it becomes f R₁. Force R₁ alone and in u₁ steps it becomes f R₂. Continue until Rₘ reduces to x in uₘ steps. Each exposed f has exactly one argument. The construction below proves this property for the expressions used here. Write d(M) for the head cost of M Z with any single operand Z. It stops at an unapplied lambda before inspecting Z. The base S has list [2,0,0] and d = 1.

Adding r steps of delay to an expression means paying r each time it is forced. For a numeral this adds r to u₀ and d, leaving the remaining gaps unchanged. Such delays represent actual reduction prefixes with a suspended tail.

**Product rule.** Given M with gaps u and N with gaps v, the descriptor of M N is computed as follows.

1. Set the tail word to [uₘ,0].
2. For i from m−1 down to 0, take the word v and replace each of its function calls by the current tail word. Concretely, start a fresh list with v₀. For each j = 1,…,n append the tail word, merging the adjacent endpoints by addition, then add vⱼ to the new last entry. Add uᵢ to the first entry. This is the next tail word.
3. Return the final word and d(M N) = u₀ + d(N).

To justify the substitution, evaluate M N f x. The first gap exposes N R₁ x. Each time N invokes R₁, the latter first spends u₁ to expose N R₂, and so on. At depth m, Rₘ exposes f after uₘ steps, leaving the supplied argument untouched. This is exactly the word substitution above. With only M N f present the evaluator instead stops at N R₁ after paying N's partial cost. These symbolic traces hold for arbitrary closed replacements until the marked head is inspected.

One consequence is particularly useful. The first gap of M N is the sum of u plus m v₀. It follows by tracking the first entry in the loop. No expansion of nᵐ entries is needed for this number.

For J J, put N = J S, which takes one step to S (S S) S. Three steps from the original input expose N (N S) N J. The product rule gives m = 65,536, sum(u) = 192,757 and d(N) = 16. The remaining partial cost is the first gap of N (N S) plus d(N). Thus the full cost is

    3 + 192757 + 65536 (192757 + 2 · 65536) + 16 = 21222650120.

## Fold is a terminating arithmetic recurrence

A list b = [b₀,…,bⱼ] represents E₀ = delay(b₀,H) and Eᵢ = delay(bᵢ,H Eᵢ₋₁). Fold(b,N) gives the numeral descriptor for Eⱼ N.

* For a singleton list return the product (N S) N with b₀+1 extra steps.
* Otherwise remove the last entry to obtain a shorter list c. Compute M = Fold(c,S). Start with N delayed by the last gap of M. Traverse the remaining gaps backwards. At each gap g replace the current numeral V by Fold(c,V) delayed by g. Finally add bⱼ+1 steps.

Indeed Eⱼ N first becomes (Eⱼ₋₁ S) Eⱼ₋₁ N. The gaps of M determine exactly when each copy of Eⱼ₋₁ is demanded. Every recursive call uses a shorter list and every loop is finite. [church_cost.py](../church_cost.py) includes the recurrence with a materialization guard. The exact symbolic expressions use the recurrence without the size guard.

The second program reaches (H H S) (H H) in two steps. H H has vector [0,0], giving the second formula. For the third, (H H) H reduces to M H H in two steps where M = S S S represents 16. Its word is

    [16, 0, 2, 0, 6, 0, 2, 0, 8, 0, 2, 0, 6, 0, 2, 0, 0].

After 16 more steps we have H R₁. One more gives (R₁ S) R₁. The original input had one preliminary step. This accounts for 20. Reading the remaining gaps backwards gives the 16-entry vector in the table.

## Ranking without expansion

The long vector begins [0,0]. Every further entry strictly increases the partial cost of Fold(b,S). To see why, Eⱼ S Z must spend bⱼ+1 steps to expose (Eⱼ₋₁ S) Eⱼ₋₁ S Z. It then has to expose the operator prefix (Eⱼ₋₁ S) Eⱼ₋₁, costing precisely d(Fold(c,S)). The third program therefore exceeds the second.

For scale, put N₀ = S and Nᵢ₊₁ = H Nᵢ. Their numerical values satisfy

    a₀ = 2,     aᵢ₊₁ = aᵢ ^ (2 ^ aᵢ).

H H S reduces internally to N₁₆ because H H reduces to (S S S) H. Internal contraction cannot increase the remaining finite head cost, as explained in [note 4](04-replacing-a-stack.md). Consequently the second program costs at least d(N₁₆). This equals two plus the first gap of N₁₅. In N₁₅ → (N₁₄ S) N₁₄ the function numeral has value 2^a₁₄, so the first-gap formula gives a lower bound of **2^a₁₄**. Already a₁ = 16 and a₂ = 2^262144. This exceeds all other halting costs in the census apart from the third program. Most of the output size of the champion's exact expression is implicit in the finite lists that Fold specifies.

The census stores the delay vectors and checks their derivation. It does not expand the two enormous final costs or simulate their individual steps. The termination tests stand on their own. Tests compare the small descriptor products against direct reductions.
