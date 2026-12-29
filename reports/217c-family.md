# Two unbounded lengths and a congruence modulo six

*Lambweh note 217c · [Case 28](217-words.md) · [Counters](217a-counters.md) · [Algebra](217b-algebra.md) · [Finite rectangle check](../word_family.py)*

A second repetition count in case 28 can vary independently of the first. The same proof works for precisely one residue class modulo six of the new parameter.

Use the templates and compatible β-reductions of [note 217b](217b-algebra.md), with application left associative and no η. Let U be the closed term from [note 213f](213f-words.md), or any closed term with $U x\to^* x(H(x))(K^2(x))(K^3(x))$ uniformly in x. Set

~~~text
W(n,k) = (HI)^n HHII HHII (HI)^(k−1) HH U
~~~

Both parameters are positive. Denote by $Q_{n,k}$ the closed application $U(R(W(n,k)))$.

**Theorem.** For every $k\equiv5\pmod6$ and every $n\ge1$, $Q_{n,k}$ never reaches an outer lambda by call by name. Consequently it has no full β-normal form. The term in the original problem enters the $k=5$ family. Larger values of k here describe new programs, with no restriction to 46 bits.

**Proof.** The stack formula of note 217b holds with $J=(2,3^k,2,3)$. Indeed $(HI)^{k-1} HH U$ acting on $K^2(x)$ reaches $U\,x$ with the list $[2,3^k:x]$, since HH contributes one three and each HI contributes another. The two HHII blocks contribute the final two and three in J. The n outer HI blocks give the same additional list as before. Superscripts in lists denote repetitions.

We will show that the three checks of note 217b pass for every n under the stated congruence. This implies $R(W(n,k))\to^* I(W(n,k))$. For $w=W(n,k)$ and $z=H(I(w))=W(n+1,k)$,

$$
 U(R(w))\to^* (I(w))\,z\,\cdots
       \to w(K(z))\,\cdots
       \to^* U(R(z))\,\cdots.
$$

The first step sequence uses the base law and reduces two occurrences of $R(w)$. The single middle contraction is a head step. The final sequence uses the stack formula with $R(K(z))\to z$. Dots always denote trailing operands, which may accumulate.

If the starting call had finite cost to its first lambda, compatible reductions could not increase that cost by the [residual argument](212a-reverse.md). The displayed head step would strictly lower it. The resulting operator $Q_{n+1,k}$ must itself have finite, strictly smaller cost. Repeating gives an impossible infinite descent.

## The full range of the test

The following table concerns the particular sufficient checks, even when they fail. The failures give no verdict about the actual termination behavior.

| $n\bmod 6$ | Exactly which k pass at n |
|---:|---|
| 0 | odd |
| 1 | $k\equiv2\pmod3$ |
| 2 | odd |
| 3 | all |
| 4 | $k\equiv5\pmod6$ |
| 5 | all |

On success the output pair $(e,b)$ of note 217b is $(0,0)$ for odd n. For even n it is $(1,2)$ when $k+n\equiv1\pmod4$ and $(1,0)$ otherwise. Intersecting the rows gives exactly $k\equiv5\pmod6$, even if we only ask to pass for all sufficiently large n.

## Checking infinitely many k and n

The exponent list is
$$
 E=(3,4,3,4^k,3,4,3,4^{n+1}).
$$

For each $d=0,1,2$ and suffix starting at index i (zero-based), keep the window

$$
 (g_d(i),\ldots,g_d(i+3-d)).
$$

All entries are at most three. By the [backward recurrence](217a-counters.md), to prepend one digit a to the suffix, compute the new first entry by running the counter from zero on the enlarged suffix. For a digit u the reset is the old window entry at offset $u-d-1$. Shift the other entries over by one, dropping the last. Thus windows at the start of any suffix are independent of what precedes that suffix. The empty suffix starts with $(0,\ldots,3-d)$.

A run of a single digit acts on a counter between zero and three by decrementing positive values and resetting zero to a fixed value at most three. After three moves it is in a cycle of length one, two, three or four. Thus run lengths at least three differing by twelve give **the same transformation on every starting counter**. This applies both inside the window recurrence and to the final two lists used for e and b.

**First period.** At the start of the final run the three windows for $n=5$ equal those for $n=17$. This is a finite test at index 10 for $k=4$. Independence from the preceding digits makes it valid for every k. Now increase both n values by one. The new windows are obtained by prepending one four to both runs, whose enlarged lengths still differ by twelve. Their counter transformations coincide, so the new windows still match. Induction gives equality at n and $n+12$ for all $n\ge5$.

Prepending the common preceding digits one at a time preserves equality by the same run argument. Thus all needed small-index values coincide. The final counter for e has a run of $n+1$ threes with the same period property. The test $b\le n$ is stable for $n\ge5$ since $b\le3$. Hence all n reduce to $1,\ldots,16$ preserving the verdict and the output pair on success.

**Second period.** For each of these sixteen representatives compare $k=4$ and $k=16$ at index 3, the start of the middle run. The three windows agree in each comparison. Increasing both k values prepends one four to the respective suffixes, which now have a longer middle run followed by an identical fixed tail. The middle runs again give the same transformations and the identical tails preserve equality. Inductively the windows at index 3 agree for k and $k+12$ whenever $k\ge4$. This includes the value $g_0(4)$ at offset one. Prepending the fixed first three digits recovers the remaining required values. The checks for e and b use a middle run of k identical digits, either threes or fours, so their results are also preserved. Thus every k reduces to $1,\ldots,15$.

The table and the output formulas have period twelve in both parameters. It remains to check $15\cdot16=240$ entries. From the repository root run

~~~sh
python3 -B word_family.py
~~~

This checks the two window comparisons, the J profiles in the finite rectangle and all 240 entries against the formulas. The periodic extension and the divergence argument are mathematical proofs. Only the exact sufficient conditions have been classified.

## Beyond this family, the successful profiles form a regular language

Consider **arbitrary** profiles J over the alphabet $\{2,3\}$ with at least two digits. Which ones pass all three checks of note 217b for every positive n? This set of finite strings is regular.

The first period argument above never used any particular digits before the final run. Consequently $1\le n\le16$ are sufficient representatives for every J. Fix one of these n values and scan J from right to left.

For a processed suffix of E store a table. For each of the sixteen possible pairs of reset values for the digits 3 and 4, record the effect of reading the suffix on each of four starting counters. Initially all maps are the identity. To prepend a digit, first take the counter step on the new digit and then use the old map. The enlarged table gives the next three windows directly. For a window of width $4-d$, the required resets are its last two entries and the new counter starts at zero.

Initialize with the fixed suffix $(3,4^{n+1})$. Process each digit of J increased by one. Also maintain a separate table of the same kind for $J+1$ alone. Prepend the final fixed digits 4 then 3 to the full table and update the windows at each step. The windows at index 1 supply $g_0(1),\ldots,g_0(4)$ and $g_1(1),g_1(2)$, and the window at zero supplies $g_2(0)$. For the final checks we can now evaluate the action of J itself from the separate table with reset pair $(g_0(2),g_0(3))$. Use $(g_0(3),g_0(4))$ for the action of $J+1$. The surrounding digit sequences are fixed for the chosen n.

The tables, windows and a length check capped at two take finitely many values. Thus we have a finite automaton reading in reverse for each n. Regular languages are closed under finite intersection and reversal, proving the claim. The routine `stream_index` in [word_family.py](../word_family.py) implements this construction and checks it against the ordinary algorithm on the entire rectangle. In particular its working memory for one index is independent of the length of J.

The replay also compares both algorithms at the sixteen representative indices for all 252 profiles of lengths two through seven, and checks another full period for each. This classifies a language of **successful proofs**. It leaves open whether every divergent member of the wider word family admits such a proof.
