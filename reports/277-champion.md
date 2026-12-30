# 277. One challenger for the 32-bit crown

**Update.** [Note 278](278-champion.md) resolves the last comparison. [Lean checks both numerical domains](../formal/period/Domains.lean) and proves that J leads S from cutoff three onward.

Apply a closed program to $M=C_n=\lambda f x.f^{[n]}x$, using full β-normalization without η. Only a literal Church numeral contributes its index. Compare the maximum through N, initially $-1$, by eventual strict dominance. Only the closed source is charged.

[The 32-bit minimum theorem](274-tiny.md) excluded every shorter rival to J. Here we test the same size, leaving exactly one unresolved comparison. The programs exchange two operands.

~~~text
R b c = c b

J m = m (λa.a R m) m     00010110000101100000011011011010
S m = m (λa.a m R) m     00010110000101101100000011011010
~~~

**J eventually beats all but possibly S** among the 2,148,823 programs through 32 bits. S cannot contribute new records on a tail outside $n\equiv8\pmod{12}$. We also close the one-call uncertainty in [note 276](276-reversal.md). With its scale $\Delta(x)=G_x(x)$, $G_0(x)=x^2$, $G_{i+1}(x)=G_i^{[x]}(2)$, the diagonal depth of J's record is exactly

$$2\lfloor N/6\rfloor-1 \quad\text{for all sufficiently large N}.$$

This question differs from closed BBlambda. J by itself is already a 32-bit normal form. It also fails the strict Church condition at one.

## The same-size comparison

Use the [Church Growth comparison archive][archive], the [conditional upper bounds][budget] and the [supplementary proof rules](274-tiny.md#excluding-every-shorter-source).

| First applicable bound at exactly 32 bits | Sources |
|---|---:|
| Original strict, arithmetic, shape and data tests | 974,774 |
| Second-stage constants, exclusions and small bounds | 3,544 |
| Failure of totality, hence a primitive recursive bound by [the domain audit][domain] | 25 |
| Restricted word proofs, 39 marked and 59 shell | 98 |
| Four direct calculations below | 4 |
| J and S | 2 |
| **Total** | **978,447** |

All the upper bounds except the last line fit below a fixed iterate of Ackermann, hence lose to J. In the word proofs we disallow map loops and extraction of fresh numeral clocks from an arbitrary word. This is the same finite-height budget as in note 274. The first-pass rules are those of [the original comparison][budget]. The 25 point failures need the separate domain theorem. A single failure alone would give no growth bound.

### Four small calculations

Take $n\ge2$ and $K x y=x$.

* `00010110000110000101101101000110` iterates $x\mapsto x(\lambda b.b\,x\,b)$ from $K M$. One step gives M. Each remaining step adds one [right rank][rank], leaving exactly one initial lambda. To see the invariant, a numeral has rank zero and a positive power of $B_u=\lambda b.b\,u\,b$ has rank one above u. Application preserves the right rank by induction on the sum of ranks, since $B_u v=(v u)v$ uses smaller sums, and a numeral repeats or exponentiates. A positive rank appends normalized arguments under a fresh binder.
* The remaining three have form $\lambda m.m\,F\,m\,m$. Write $X_0=M$, $X_{i+1}=F X_i$. The answer is $X_n M$.
  * `00010101100000011100110001101010` has $F a b=a(b(K b))$. The argument update $b\mapsto b(K b)$ swaps M and $K M$. Thus the result is either $C_{n^n}$ or $K M$.
  * `00010101100000010110110001101010` has $F a b=b\,a\,(K b)$. Then $X_{i+1} M=X_i^{[n]}(K M)$, $X_{i+1}(K M)=K^2 M$ and $X_{i+1}(K^2 M)=M$. Here $K^2 M=K(K M)$. Since $X_1 M=K M$, these three values suffice from the first update on. Only M is numerical.
  * `00010101100000010111010001101010` has $F a b=a\,b\,(K b)$. Start at $M M$ and append $K M$ repeatedly. After one append we have $K M$, then M, alternating.

## The swap is a shifted orbit

Fix n and put $L a=a R M$, $A_0=M$, $A_{i+1}=A_i M R$, $W_i=A_i M$. Then
$$
S M=A_n,\qquad W_0=C_{n^n},\qquad W_{i+1}=L W_i,\qquad A_{i+1}=W_i R.
$$
These equalities use $n\ge2$. If $A_n=C_k$ with $k\ge2$ then $W_n=C_{n^k}$. Thus a positive block at $W_n$ excludes any large answer. The converse is unsafe. The last application of M can itself turn a positive block into a numeral.

Use [the reversal states](276-reversal.md) with $X_i=R^{[i]} M$, writing $(i,w)$ for the composition power of $X_i$ at positive i, or $C_w$ at zero. From a numeral of index p the first two L steps give $X_p$ and $(p-1,n)$. The third step, just **before** its last M, gives

$$
X_{p-1}^{[n-2]} C_{n^n}.
$$

### Odd n

On an odd numeral, two calls of any $X_i$ give an odd numeral. Indeed $X_i^2 C_z=X_{i-1}^{[z-1]}C_{n^n}$ for $i\ge2$ and $z-1$ is even. The smaller heights are arithmetic. Accordingly from height $i\ge3$ and odd weight $w\ge3$, one L step gives height $i-2$. In $(X_i^{[w-2]} C_{n^n}) M$, both the odd iteration and the supply of M remove one level each. The new weight is still odd and at least n. At height two the same calculation gives a numeral of index at least n.

For S the height after two steps is $n^n-1$, too large to reach zero in the remaining steps for odd $n\ge3$. For J the first return is after $(n+3)/2$ steps, leaving $(n-3)/2$ steps. For odd $n\ge5$ these start a new excursion and cannot complete it. Neither program scores a large index there.

### Multiples of six

The [triple return](274-tiny.md) applies also from $p=n^n$. Thus $W_n$ is numerical, but $A_n$ is the **preceding** expression before the final M of the last triple. The exact calculation gives $(p-2,q)$ at that point, with positive height, where p is the seed of the last triple. S misses.

### Three more even progressions

Suppose n has residue 2, 4 or 10 modulo 12 and $n\ge24$. Write B for $n^n$, of residue four. We prove the following table for the pre-M expression, for $p=n$ or **any** sufficiently large p of residue four modulo 12.

| n mod 12 | Height before M | Weight mod 12 | After M |
|---:|---:|---:|---|
| 2 | 0 | 4 | Numeral of residue 4 |
| 4 | 1 | 4 | Numeral of residue 4 |
| 10 | 1 | 4 | Numeral of residue 4 |

For the last column a numeral of weight w becomes $C_{n^w}$. A height-one block applies $x\mapsto n^x$ repeatedly to n. These give residue four and weight at least B. Hence both seeds n and B give a three-step return repeated as often as needed. Because $3\nmid n$, both final L orbits end at positive height.

For reproducibility, [the checker](../champion277.py) invokes [the moving-height induction][moving]. It keeps counts below 12 exact and larger counts by residue modulo 12 with a large flag. It asks for the action on $(0,16)$ of a block of count code for $n-2$ at heights $n_0-1+3t$ and $24+3t$, for $n_0=26,28,34$ respectively and **all** $t\ge0$. These two progressions cover the first and all later calls. Each guessed row is verified at the base and by unfolding the shifted row, with all dependencies on smaller sorted pairs of heights checked simultaneously. Cycle skipping requires preperiod at most 12 and period dividing 12. The three proofs use 67, 27 and 39 induction rows. None uses the height-limited shortcut for residue eight.

### Exact depth and the remaining question

The upper bound from [note 276](276-reversal.md) suffices through cutoff $6k+2$. Inputs $6k+3$, $6k+4$ and $6k+5$ contribute nothing for large k by the odd and residue 4 or 10 results. The same upper bound with **$2k$** diagonal calls therefore holds all the way through $6k+5$. The lower bound there already covers all five following cutoffs. This proves the claimed exact depth.

For $n\equiv8\pmod{12}$ the existing [six-append argument][six] is restricted to heights at most B. The first triple can begin within this range and leave it. Applying that lemma unchanged to the later heights would leave a hole in the proof. Only S's numerical successes on this progression can still challenge J. We have no proof yet that they do or do not.

## Replay

From Lambweh with a trusted [Church Growth checkout][cg] at revision `71aad073bea231318a762cd1f49e459f40803ba1` run

~~~sh
python3 champion277.py ../church-growth
~~~

The supplementary replay checks counts, identities, simplifications, word derivations and the three moving-height inductions against the archived files. To recreate the original files run `python3 screen33.py 32` and `python3 partial33.py 32` there first. The comparison and exact depth are mathematical arguments supported by executable checks. Only the [witness lower bound](../formal/period/Reversal.lean) is checked in Lean.

[cg]: https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1
[archive]: https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1/results/partial33
[budget]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/283-minimum.md
[domain]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/284-small.md
[rank]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/19-ranks.md
[moving]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/203-reversal.md
[six]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/204-reset.md
