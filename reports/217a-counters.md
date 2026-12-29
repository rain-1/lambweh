# A finite test for infinitely many stack lengths

*Lambweh note 217a · [Counter checker](../word_counters.py) · [Application to case 28](217-words.md) · [Reduction identities](217b-algebra.md)*

**Claim.** For every fixed finite list $J$ over $\{2,3\}$ of length at least two we can decide whether the three sufficient counter checks in [note 217b](217b-algebra.md#three-sufficient-checks) pass for all $n\ge n_0$, where $n_0\ge1$. This removes the need to guess how long a numerical pattern persists. It does not decide divergence in general.

## Where the counter comes from

Use full compatible β-reduction without η for the identities, with fresh binders and $K(x)=\lambda z.x$. Write $[D:x]$ for the list of operands $K^{d_i}(x)$ in order. Fix an n, set

$$
 E=(3,4,J+1,3,4^{n+1}),\qquad c=|J|+3,\qquad m=c+n+1,
$$

where $J+1$ increments each entry and $4^{n+1}$ denotes repetition. Suppose a term P satisfies

$$
 P\,x\to^* x\,[E:x].
$$

Consider companions $T_d$ for $d=0,1,2$ with $T_0=P$ and

$$
 T_d(K^d(x))\to^* x\,[E:x].
$$

In our application P is three nested I operations on a word. The companions omit d of these operations. The companion assumption follows directly by doing the other operations, so no β-expansion of an operand is needed.

For $j\ge0$, both $P(K^j(T_d))$ and $T_d(K^{j+d}(T_d))$ reduce to

$$
 K^{g_d(j)}(T_d).
$$

To compute $g_d(j)$, begin with a counter of j. Read E from left to right. At each entry a, decrement a positive counter. At zero reset it to $g_d(j+a-d)$. Return the final counter.

**Proof.** Both starting terms reduce to $K^j(T_d)[E+j:T_d]$. If $j\ge m$, exactly $j-m$ binders remain. Otherwise use descending induction on j. With positive counter the binder discards the next argument. At zero the call $T_d(K^{j+a}(T_d))$ uses the induction hypothesis because $a>d$. In particular no claim that a recursive call terminates is made before proving it. The finite reductions can be performed inside any larger term.

## Why this becomes finite-state

Fix d, write $k=4-d$, and note that $k\in\{2,3,4\}$. In the uniform part of E, $j\ge c$, the first j entries are erased, leaving only fours when $j<m$. Thus $g_d(j)=b_k(m-j)$ where

$$
 b_k(s)=
 \begin{cases}
 -s & s\le0,\\
 (-s)\bmod (1+b_k(s-k)) & s>0 .
 \end{cases}
$$

Indeed after the erasures each of the s remaining operands decrements a counter modulo one plus its reset value, starting from zero. For $s>0$ the reset value is at most $k-1$ by induction, including the boundary $s-k\ge1-k$. The same bound holds for every $g_d(j)$ with $0\le j<m$, since after the first j erasures all resets refer to indices no higher than $m+k-1$.

Record the following state at n.

* $n\bmod 12$ and $\min(n,3)$.
* For each d the k numbers $g_d(c),\ldots,g_d(c+k-1)$.

These windows contain $b_k(n+1),\ldots,b_k(n+2-k)$. To advance to $n+1$, shift each window by one and compute the new first entry from the old last entry. The modulus divides 12 because it belongs to $\{1,2,3,4\}$. This is a deterministic transition on a finite set.

**The recorded state also determines all outputs.** Work backwards from $j=c-1$ to zero. After erasing j operands, the fixed part of E is known and every reset refers to a value already computed, at most k places ahead. The last $n+1$ identical digits act by repeated decrement, resetting at zero to the same value p each time. If the starting count is q, the result after r copies is $q-r$ for $r<q$ and $(q-r)\bmod(p+1)$ otherwise. Both q and p are at most three. Hence the two recorded facts about n suffice. Exactly the same argument applies to the repeated threes in the first check in note 217b. The bound $b\le n$ in the second check also needs only $\min(n,3)$.

Consequently we can run the literal counter algorithm at successive n, recording this small state. Stop at a failed check or the first repeated state. Repetition certifies every later check by induction. The code computes the windows from the literal recurrence, so the transition argument is needed only for the inference from a repeat.

## Case 28

Here $J=(2,3,3,3,3,3,2,3)$, $c=11$. The first repeat is at **17**, matching **5**. The first sixteen indices give the table below. Since the cycle length 12 is divisible by four, its description by residues remains valid indefinitely.

| $n\bmod4$ | $g_0(1),g_0(2),g_0(3),g_0(4)$ | $g_1(1),g_1(2),g_2(0)$ | $(e,b)$ |
|---:|---|---|---|
| 1 | 0, 0, 0, 0 | 0, 0, 0 | (0, 0) |
| 2 | 3, 0, 1, 0 | 0, 0, 0 | (1, 0) |
| 3 | 0, 0, 0, 0 | 0, 0, 0 | (0, 0) |
| 0 | 1, 0, 3, 0 | 0, 0, 0 | (1, 2) |

Run `python3 -B word_counters.py` for the counter certificate, or `python3 -B -m unittest test_round218` for the table and additional checks. This is a finite decision procedure for the stated sufficient tests. If the test fails we have no conclusion about the behavior of the lambda term.
