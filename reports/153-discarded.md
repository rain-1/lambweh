# Two infinite paths hidden by erasure

*Lambweh note 153 · [Search and checker](../intersection_paths.py) · [Paths](../results/ranks/paths.json)*

[Note 150](150-paths.md) left two strong-normalization questions open. Both terms have β-normal forms, with certificates checked in [note 148](148-intersections.md). **Both also admit infinite β reductions.** This completes the distinction for the original 195 programs. Of these, 190 are strongly normalizing and five admit infinite paths. All 195 terminate under leftmost-outermost reduction.

In the following proofs, $K a$ abbreviates the expression $\lambda u.a$ with a fresh binder. We may choose a subterm, take arbitrary β steps inside it and then choose a deeper subterm. Denote this combination by $\rightsquigarrow$. If a closed term returns literally to itself in this way with at least one contraction, the same choices can be repeated inside the resulting context forever. Descent by itself costs zero β steps. The temporary focus can be open under the surrounding lambdas.

## The first loop

    01000110000001110011110000111101100001100101101010

    F = λx.x (x x x)
    B = λy z.y (F (K (y z)))
    P = (λx.x (λy z.y (x (λu.y z)))) F

Put $C=B B$ and $T=F(K C)$. We have $P\to^* F B\to B(B B B)$. In the operand, $B B B\to^* B(F(K(B B)))$, exposing $T$.

To repeat, use $F(K C)\to (K C)((K C)(K C)(K C))$. Follow the operand that the outer $K$ would discard and reduce just its leading application. This gives $C(K C)$. Therefore

$$
T\rightsquigarrow B B (K C)
 \to^* B(F(K(B(K C)))) \rightsquigarrow F(K(B(K C))) .
$$

This time allow $F(K a)$ to return $a$. The result $B(K C)$ reduces to $\lambda z.(K C)(F(K((K C)z)))$. Go under the lambda into the operand of the outer $K C$. Contract $(K C)z$ under the inner constant function. We have reached $F(K C)=T$ again. The reduction under that binder is why a search confined to the head can miss this loop.

## The second loop

    01000110100001100110000001110010101111000111011010

    G x = λy z.y (x (K y) y z)
    F   = λx.x (x (G x))

Here $G x$ stands for the displayed abstraction with $x$ substituted. The source is $(\lambda x.xx)F$. Put $U=G F$, $V=G U$, $P=U V$, $J=K V$ and $T=F J V P$.

**Entry.** The source reaches $F F$, then $F(F U)$. Expanding the last outer $F$ exposes $F U$ as a subterm. It reduces to $U(U V)=U P$. Under the remaining binder, $U P$ exposes $F(K P)P$, which reduces to $P P$. Since $P P=U V P\to^* V(F J V P)$, we can focus on $T$.

**Return.** First $F J$ reduces to $V$. Then

$$
T\to^* V V P\to^* V(U J V P)
\rightsquigarrow U J V P\to^* V P.
$$

In $V P\to\lambda z.P(U(K P)P z)$ go under the binder to the argument of $P$. Now

$$
U(K P)P z\to^* (K P)\big(F(K(K P))(K P)P\big)z .
$$

Enter the argument about to be erased. The prefix $F(K(K P))$ reduces to $K P$. Hence the focus reduces to $(K P)(K P)P$, then to $P P$, which we already saw exposes $T$. The repeated focus is closed.

## Automating the search

The new breadth-first search tries one left-spine contraction, descent into a right operand, and a pass contracting outermost **erasing** redexes everywhere, including beneath lambdas. The last move contracts a redex only when its binder is absent from the body. It leaves the surrounding non-erasing redexes in place. On a spine whose operator is already an erasing lambda we can jump directly to the about-to-be-discarded operand. At a lambda or neutral head we also allow descent to the first child.

The queue tracks the earlier closed focuses on its path. Repetition proposes a witness. Replay independently checks its starting index, reductions, descents and exact closed recurrence. The two saved paths have 18 and 39 instructions, including descents, with starting offsets 6 and 18. The proofs above shorten some of the routes by choosing convenient subterms. These lengths are search artifacts and give no minimality result.

The search caps expanded states at 5,000, stops expanding paths at 65 instructions, and uses the existing 1,000-node syntax guard. Merging states can lose paths. A failed search or a sequence of unsuccessful rank tests cannot establish an infinite reduction. Both negative strong verdicts here have explicit witnesses.

    python3 rank_replay.py
    python3 -m unittest test_rank_types.Ranks.test_contexts
    python3 lookup.py --through50 01000110100001100110000001110010101111000111011010

The first command verifies the saved paths, the test rediscovers them, and the lookup reports a full halt together with `strong_normalization` equal to `no`.
