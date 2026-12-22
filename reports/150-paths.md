# Infinite paths inside programs with normal forms

*Lambweh note 150 · [Search and replay](../intersection_paths.py) · [Five witnesses](../results/intersections/paths.json)*

The [intersection search](148-intersections.md) found 195 normal forms and gave strong proofs for 188 of the source terms. What did the seven proofs with empty domains conceal? Here we revisit just those seven, so the benchmark remains reproducible. **Two more are strongly normalizing, three admit infinite β reductions, and two are still open for strong normalization.** All seven have terminating weak-head and leftmost-outermost evaluations.

## A loop that normal order is allowed to ignore

Consider the 47-bit program

    01000110100001100101100011001100000011100111010

    N = λf x.f (f x)
    K a = λu.a
    H = λx.x (x (λy.x) (x N))
    P = (λx.x x) H

**Claim.** $P$ admits an infinite sequence of full β reductions. The choice of redex matters.

Reduce to $H H$, then to $H\big((H(K H))(H N)\big)$. Focus on $H(K H)$ and expand it,

$$
H(K H)\to (K H)\big(((K H)(K(K H)))((K H)N)\big).
$$

The function at the front wants to discard its argument. Instead reduce the two occurrences at the heads of the factors in the argument. Each returns $H$. Now **the discarded argument is $H H$ again**. Repeat inside it forever. The same witness works under an extra lambda at 49 bits. Existence of a normal form is certified separately by the archived intersection derivations.

A second example at 50 bits is even shorter to explain,

    01000110100000010111000000111001110100101110110110

    J = λx y.x N (x x x)

After the initial self-application wrapper, $J J$ becomes $\lambda y.J N (J J J)$. The left child of the last operand is $J J$. One contraction of the repeated subterm suffices for every subsequent round.

## The automatic rule

Search a graph of focused subterms. An edge either descends into a child, contracts one redex on the left spine, or performs a bottom-up β pass. Descents can enter arguments or go under lambdas. The certificate records a starting offset and the edges. Replay requires the focused term at that offset to be closed, to recur literally at the end, and at least one reduction on the intervening segment to change syntax.

**Soundness.** Descents select a context hole. By compatibility of β reduction, every subsequent contraction is legal inside that hole. Thus a repeated closed term $T$ witnesses $T\to_\beta^+ C[T]$ for some context $C$, possibly empty. Closedness lets the same de Bruijn syntax recur under additional binders. Iterating the segment constructs an infinite reduction. This rule says nothing about whether the context will ever demand the hole. Using it to prove weak-head divergence or absence of a full normal form would give a wrong answer on every hit here.

The bounded breadth-first search stops at depth 18 or 1,500 expanded states. It merges syntactically identical states even if their histories differ and can miss witnesses. It skips unchanged edges, including the trivial self-loop of $\Omega$. These are limitations of the search. Only the replayed paths count.

## Recovering strong proofs

For an internal erasing redex, the missing argument proof may need types for surrounding variables which were fixed earlier. One remedy is to **delay that contraction while its operand is open**. Later substitutions may close the operand. For a closed discarded argument, allow the recursive strong spine search from note 148 instead of requiring a simple type. We use the same local typing rules and the same checker. A syntactic postponement by itself supplies no proof.

| Source | Strong normalization | Method |
|---|---|---|
| `01000110100001100101100011001100000011100111010` | no | discarded self-application |
| `0001000110100001100101100011001100000011100111010` | no | same under a lambda |
| `01000101100000011100111010001100001100001100110110` | yes | type a closed discarded argument |
| `01000101100110100110001100000000111100111100111010` | yes | delay open erasure |
| `01000110000001110011110000111101100001100101101010` | unknown | |
| `01000110100000010111000000111001110100101110110110` | no | immediate subterm recurrence |
| `01000110100001100110000001110010101111000111011010` | unknown | |

The first positive example returns to [the 47-bit iterator](149-return.md). In that notation the program reduces to $(L N)(K L)$, hence to $S(S(K L))$ with $S=R N$. The inner $S(K L)$ reduces to $L$, and $S L$ reduces to $L(L N)$. This identifies its normal form. The extra intersection proof certifies every reduction path from the original source.

## Replay

    python3 intersection_replay.py
    python3 intersection_paths.py
    python3 intersection_paths.py --write
    python3 -m unittest test_intersections

The first command verifies the normal forms exist. The second checks the additional witnesses and the third regenerates them. The lookup field `strong_normalization` can now say `yes` or `no` when the optional through-50 index is enabled. Missing means that no such answer has been attached here.
