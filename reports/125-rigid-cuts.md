# Two rigid variables can hide an arbitrarily large calculation

*Lambweh note 125 · Full normalization of 45-bit composition cases 11 and 12*

Both terms **have full β-normal forms**. Numbering is from [the 14-row input](../results/arguments/remaining45.csv). All three of the composition programs reach weak head. [Case 13](126-last-letter.md) has the opposite full verdict.

    11  010001101000011000011100000011100111001111010
    12  010001101000011000011100000011110011100111010

The common principle is to prove a statement about a **factor**, a consecutive part of a composition word. On the halting side we find two boundaries across which no application can feed back. On the divergence side we find a factor which perpetuates itself for every possible right boundary. The two certificates have very different shapes.

## The family and its action table

Use full β-reduction under lambdas, without η. Write application explicitly with parentheses in the word calculation. Juxtaposition in a word means composition, outermost letter first. An actual multi-letter word $AB$ denotes $\lambda a.A(B(a))$ with a fresh binder. Opening a word lets us flatten nested compositions by β. No single letter has to be identified with its η-expansion.

Both inputs have the following form, with $\pi$ a word containing both letters.

$$
 (\lambda x.xx)F,\qquad
 F(x)=x(h(x)),\qquad h(x)(y)=x(b(y)),\qquad
 b(u)(v)=\lambda a.\pi(u,v)(a).
$$

Case 11 uses $vvu$ and case 12 uses $uvv$. Put $P=h(F)$, $Q=h(P)$ and $c(u)=h(b(u))$. The input reduces to $F(F)$, then $F(P)$, then $P(Q)$. Since $P(t)$ reduces to $F(b(t))$, the initial word is $\pi(Q,c(Q))$. Acting on $v$ gives the following **words**, by direct substitution.

| Operator | Result |
|---|---|
| $b(u)$ | $\pi(u,v)$ |
| $c(u)$ | $\pi(u,b(v))$ |
| $Q$ | $\pi(b(v),c(b(v)))$ |

Indeed $c(u)(v)=b(u)(b(v))$ and $Q(v)=P(b(v))$. Each step only copies, wraps and concatenates. To quote a word, meaning to normalize it as a value, act on a fresh variable from right to left and normalize the resulting body. For a single letter, normalization on a fresh variable also suffices. For example one can inspect the body of its defining abstraction. More generally, in this nonerasing fragment strong normalization of an application implies strong normalization of its operator by [note 34](34-nonerasing.md).

## The rigid cut theorem

A **barrier** is a letter or block that sends every normalizable argument to a term with a neutral normal form, meaning a variable head with normalized arguments. A fresh variable is a barrier. We write $N$ for any such block. Two occurrences need not stand for the same block.

**Factor theorem.** In a nonerasing composition word, split at any collection of barriers. The word normalizes on a fresh variable if and only if every intervening factor, including the two ends, normalizes on a fresh variable. An empty factor acts as the identity.

For necessity, open the word on a fresh variable. Each factor occurs there acting on its actual suffix. If the whole normalizes, this expression is strongly normalizing by [note 34](34-nonerasing.md). Any infinite reduction of the factor on a fresh variable could be replayed after substituting the actual suffix for that variable. Every contraction is preserved by substitution. This is the direction exploited in [the divergent case](126-last-letter.md), where we can even follow the actual suffix at each step. For sufficiency, work from right to left, using the following substitution observation.

An obligation for a word $M$ asks that $M$ acting on a fresh variable normalize, uniformly in the realization of all barriers in its syntax. It then succeeds on **every neutral normal form**. Substitute that form for the fresh variable in the reduction and its answer, renaming binders as necessary. This substitution cannot create a redex in the answer, even in operator position, because the substituted head is a variable.

**Theorem.** If the obligation for $M$ holds, then $N_1 M N_2$ is itself a barrier. Thus in any composition word we can make the cut

$$
 U\, N_1\, M\, N_2\, V \quad\leadsto\quad U\,N\,V
$$

provided we add the separate obligation $M$. The rule is valid inside stored operands too.

**Proof.** Give the block an arbitrary normalizable argument. The right barrier yields a neutral normal form. The obligation for $M$ now supplies a normal form, which need not be neutral. The left barrier turns it into a neutral normal form. This proves precisely the property required of the replacement. For the empty middle use the identity action.

The cut is a change of description. It makes no claim that the two sides are β-equal. Keep the actual block behind its marker. The three action rules above copy an operand or place it inside another constructor without inspecting the block. When a word is opened we can still read the entire block as one factor. Thus a proof valid for arbitrary barriers applies to the actual block in each copy. In particular we never assume that the as-yet unknown argument on its right normalizes just because we have recorded a cut. That premise must be supplied when using the barrier. ∎

At the end of a round, cut the output into **all** its barrier-free segments, including the two ends. If they succeed, the rightmost segment normalizes on a fresh variable. Each successive barrier delivers the premise for the segment to its left. This proves normalization of the whole output as a word. The implementation uses two extra markers as delimiters to collect those obligations. For example the word $A N B N C$ requires $B$ immediately and can travel inside a box as $A N C$. If quoted now, it also requires $A$ and $C$. If used later inside a longer word, the ends can still interact with their new neighbors.

## Why this is a finite proof

The search keeps at most one top-level marker in every stored word, recursively. Concatenating two such words can enclose at most one new middle. The program records that obligation and compresses the pair immediately. At each goal it performs the table calculation with a fresh marker, collects all intermediate obligations and finally cuts both ends as above.

Words built only from $b$ and barriers need no graph nodes. Induct on the maximum nesting of $b$. With none, all actions are barriers. At positive maximum $r$, each exposed $b(u)$ adds only copies of its payload of depth at most $r-1$ and the result so far. Starting from a fresh variable this gives a word of depth at most $r-1$ within each segment. Use the induction hypothesis there and proceed across barriers from the right. This is the rank argument of [note 124](124-composition-rounds.md) with generalized barriers.

Give each remaining obligation rank one plus the largest rank of its recorded children, using zero for an empty child set. An active revisit gives no proof. A completed acyclic graph proves the initial obligation by induction on rank. In one round, use the lower-rank conclusions in the order cuts were made. Each new barrier is thereby justified before any later cut depends on it. The final segments finish the round. The argument works for every finite $\pi$ using both letters whenever this procedure succeeds.

## Reproduction and proof difficulty

[Prover](../composition_proofs.py) · [Ledger](../results/composition/proofs.json) · [Cross-check](../test_composition_proofs.py)

| Row | Distinct goals | Dependency edges | Root rank | Longest goal in letters | Distinct stored payloads |
|---|---:|---:|---:|---:|---:|
| 11 | 62,084 | 266,724 | 9,400 | 3,354 | 11,446 |
| 12 | 9,469 | 43,594 | 303 | 69 | 3,145 |

    python3 composition_proofs.py
    python3 -m unittest test_composition_proofs

The main search combines two pieces at a time and assigns ranks by depth-first traversal. The cross-check concatenates the entire right-hand side of a rule before finding all separators, builds a graph in a different representation and topologically sorts it. Both recover the table. The height measures dependencies for this particular proof system. It gives neither β-cost nor minimum proof complexity. The 31-fold difference in height comes from moving just one letter from the end of the composition to the beginning.

The width and storage bounds are search limits. A cutoff or failed ranking leaves the input open. Nothing here counts the output or certifies a Busy Beaver maximum. The proof uses mathematical induction and executable Python calculations, without proof-assistant verification. Calculations ran on the authorized backup after goblin timed out.
