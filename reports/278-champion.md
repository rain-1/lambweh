# 278. Two calls pay for an arbitrarily tall reversal

[What does J actually compute?](279-diagonal.md) gives the example at six and the sharper Ackermann estimate.

**J is the unique eventual champion through 32 bits for the running Church index.** The last comparison in [the 32-bit race](277-champion.md) comes down to swapping two arguments.

~~~text
R b c = c b

J m = m (λa.a R m) m     00010110000101100000011011011010
S m = m (λa.a m R) m     00010110000101101100000011011010
~~~

Apply a closed source to the Church numeral $M=C_n=\lambda f x.f^{[n]}x$, with brackets denoting iteration. Use full normal-order β-normalization without η. Only a literal $C_k$ contributes its index k. Write $R_P(N)$ for the maximum index returned by P on inputs zero through N, initially $-1$. Only P costs bits. This is the Church Growth experiment. In closed BBλ, J alone is already a 32-bit normal form.

**Both programs normalize on every input. Their exact numerical domains are**

$$
\operatorname{dom}_{\rm num} J=\{3\}\cup\{6k:k\ge0\},
\qquad
\operatorname{dom}_{\rm num} S=\{0\}.
$$

The swap S scores zero at zero and never scores again. The two records tie through cutoff two. **J takes the lead at three and keeps it forever.** [Lean proves these claims](../formal/period/Domains.lean) for the actual sources on all inputs.

The championship combines this comparison with [J's growth lower bound](276-reversal.md) and [the exclusion of every other source](277-champion.md). The latter uses an executable census and mathematical bounds. Among 2,148,823 closed sources, every rival has a running record eventually bounded by some fixed iterate of Ackermann, while J eventually exceeds every such iterate. Since there are only finitely many rivals, the maximum of the individual crossover cutoffs is finite. We do not know that cutoff. The census comparison is outside the Lean proof.

The gap in the previous proof concerned $n\equiv8\pmod{12}$. There is a shortcut for stripping [reversal towers up to height $n^n$][six], but the output can set the next tower height far beyond that limit. Here the height restriction disappears. The key is that two calls at height d already produce a count at least d, **even when the starting count is tiny relative to d**. We give one argument for all even $n\ge4$ with $3\nmid n$.

## Reversal blocks

Fix such an n and put
$$
B=n^n,\qquad X_0=M,\qquad X_{i+1}=R X_i,\qquad X_{i+1}y=y X_i.
$$
Write $(0,w)$ for $C_w$ and $(i,w)$ at positive height i for the composition power $\lambda t.X_i^{[w]}t$. At weight one this is β-equivalent to $X_i$ itself, since $X_i$ reduces to an abstraction. Every positive block normalizes with exactly one initial lambda. Its body on the fresh variable t is t with w copies of the normalizable payload $X_{i-1}$ appended.

We call w **standard** if $w\ge n$ and $w\equiv4\pmod{12}$. The allowed weights in the calculations below are n and the standard weights. In particular B is standard, as is $n^w$ for every allowed w. Single copies used as operators or as payloads need no weight restriction.

We recall the elementary block induction, adding a quantitative bound. One call of $X_i$, for $i>0$, on $(j,w)$ with allowed w returns a block of height strictly less than $\max(i,j)$. Its weight never decreases. A call on a positive block gains at least six and its output weight is standard. A call on a numeral gives $(i-1,w)$ when $i>1$, or $(0,n^w)$ when $i=1$. The last case also gains at least six.

To prove this, the numerical cases are direct. For $j>0$ the expression becomes
$$
X_j^{[w-1]}(X_j X_{i-1}).
$$
Cancel paired reversals by $X_a X_b=X_{a-1} X_{b-1}$ for $a,b>0$. The inner pair is either $C_B$ or a positive block of weight n. Its height is $\max(i-1-j,j-i,0)$. At maximum height h, first establish the result for $i=h$ and $j<h$. The remaining calls involve only smaller heights. Next take $j=h$ and $i\le h$. The inner pair has height below h, so all remaining calls use the first part at h. In either case the first remaining call gives standard weight, which persists. Two consecutive calls gain at least six since only a transition from a numeral to a positive block can fail to gain six. The output therefore weighs at least
$$
n+6\left\lfloor\frac{w-1}{2}\right\rfloor\ge w+6
$$
for $w\ge n\ge4$. This proves all assertions together.

## Why the large count is available exactly where needed

For $d\ge2$ a cancellation on the second call gives
$$
X_d^{[2]} C_z=X_{d-1}^{[z-1]}C_B. \tag{1}
$$
Indeed the first call gives $(d-1,z)$ and the next supplies $X_{d-1}$ to this block. Its first copy uses $X_{d-1} X_{d-1}=M M$.

**Two-call lemma.** For every allowed z the result of (1) has standard weight at least d, and at least $d+6$ when $z\ge8$.

At $d=2$ the weight is at least B. Induct on d. Since $z\ge4$, the right side contains at least two calls at height $d-1$ from B. As $B\ge8$, the induction hypothesis gives weight at least $(d-1)+6$. This already exceeds d. For $z\ge8$ at least two more calls remain, giving the stronger estimate. The weight stays standard because we started the right side at B.

Here is the payoff. Suppose a trajectory $X_d^{[k]}M$ has made at least two calls and is at positive height $j<d$ with weight w. Then $w\ge d$ by the lemma and monotonicity. The next step is
$$
X_j^{[w]} X_{d-1}.
$$
Until the height falls below j each call strictly lowers it. The first call acts on a single copy and uses the same cancellation as above. Once below j the height stays below j. There are enough calls even from $d-1$, so **the next height is strictly below j**. The second height was at most $d-2$ by (1). Thus a numeral has been reached by call d. It may of course leave the numerical state on the very next call.

This argument concerns the weights on the actual trajectory. It would be invalid to treat an arbitrary integer congruent to four as larger than the height.

## Short cycles and a bounded number of appends

The following two assertions are proved together in order of increasing height. A return means that a numeral has become a numeral again. We list the heights after each call, through a first return. The returned numeral always has standard index.

1. Appending M repeatedly to $X_h$ gives a numeral after at most five appends, and after at most four if $n=4$. Further appends preserve numericality.
2. On any standard numeral the positive rows have the following cycles.

| Row d | Heights through the return |
|---|---|
| 1 | 0 |
| 2 | 1, 0 |
| $d\ge3$, $d\equiv0\pmod3$ | $d-1,1,0$ |
| $d\ge4$, $d\equiv1\pmod3$ | $d-1,0$ |
| $d\ge5$, $d\equiv2\pmod3$ | $d-1,d-2,1,0$ |

We need two supplements for calls starting at M.

* At positive multiples of three the return still takes three calls. The middle height can be $d-2$ instead of one when $n\equiv2\pmod4$.
* At $d\ge5$ of residue two the same four-call rule holds from M. At residue one no short transient is assumed from M. By the two-call lemma and descent, after any $k\ge d$ calls from M the height is either zero or $d-1$. Indeed a standard numeral has already been reached and thereafter the two-cycle applies. At one the result is numerical directly.

### First prove the append bound at h

At heights zero and one the first append gives $C_B$. At height two the second append gives $X_1^{[n]}M$, a numeral. For $h\ge3$, two appends give
$$
X_h M M=X_{h-1}^{[n]}M.
$$
This has height $i<h-1$ and standard weight $w\ge h-1$ by the two-call lemma. If positive, supplying one further M gives $X_i^{[w]} M$. Use the assertions at smaller heights.

* At $i\equiv1\pmod3$ the descent supplement applies since $w\ge i$. The result is numerical or at a multiple of three.
* At $i\equiv0\pmod3$ the three-cycle gives height $i-1$ because $w\equiv1\pmod3$.
* At $i\equiv2\pmod3$ the four-cycle, or the two-cycle at two, gives a numeral because $4\mid w$.

All new weights remain standard. Hence at most three further appends after the initial two suffice. At $n=4$ the input M itself is standard, so residue one immediately gives a numeral by its two-cycle, reducing the bound to four total. In particular **n appends always suffice**, including on the smallest base in this argument.

### Then prove the cycles at d

Rows one and two follow from the numerical action and (1). For higher rows write z for the starting index. Both standard z and $z=n$ are even. Whenever a state at height one of standard weight q is reached, the next call at height d gives $X_1^{[q]}X_{d-1}$. These are q appends of M, enough by the lower-height append bound.

We will use a second shortcut. On a state $(d-2,q)$ at $d\ge4$, one call gives
$$
\begin{aligned}
X_d (d-2,q)
&=X_{d-2}^{[q]} X_{d-1}\\
&=X_{d-2}^{[q-1]}(X_1^{[n]})\\
&=X_{d-2}^{[q-2]}\big(X_1^{[n]} X_{d-3}\big).
\end{aligned}
$$
The second line uses $X_{d-2} X_{d-1}=M X_1$. The expression in parentheses on the last line is a standard numeral by the lower-height append bound. Here $X_1^{[n]}$ without an argument denotes the composition block.

* **Multiple of three.** By (1), at $d=3$ an odd number of calls of row two gives height one. At larger d, row $d-1$ has period four on $C_B$. A standard z leaves three calls modulo four, hence height one. Starting at M may instead leave one call, giving height $d-2$. In that case the second shortcut leaves $q-2$ even calls of row $d-2$, of residue one modulo three, from a standard numeral. This gives height zero as required. The height-one case uses the first shortcut.
* **One modulo three.** For standard z, $3\mid z-1$. Equation (1) and the preceding three-cycle give the two-call return. This also establishes the descent supplement at d. If n itself is standard, the two-cycle applies from the start.
* **Two modulo three.** Row $d-1$ has period two on $C_B$. Equation (1) leaves height $d-2$ with standard weight q. The second shortcut leaves $q-2\equiv2\pmod3$ calls of row $d-2$ on a standard numeral. Its three-cycle gives height one, then the first shortcut gives zero.

This closes the induction. In particular the troublesome transient in row $3j+1$ can have unknown length and shape. We only need the length bound when the **previous computation** has supplied a sufficiently large count.

## Back to the two sources

Let $L a=a R M$. J uses n calls of L from M. For S set $A_0=M$, $A_{i+1}=A_i M R$ and $W_i=A_i M$. Then $W_0=C_B$, $W_{i+1}=L W_i$ and $S M=A_n=W_{n-1} R$ for $n>0$. Thus the second orbit is seeded by B. If $W_n$ is a positive block then $A_n$ cannot be a numeral. Indeed a positive numeral on M gives another numeral, and $C_0 M$ gives the identity, whose bound variable has no operands.

Start at $C_p$ where $p=n$ or p is standard. The first two calls give $X_p$ and $(p-1,n)$. The third, just before appending M, gives
$$
X_{p-1}^{[n-2]} C_B,
$$
since $X_{p-1} R=X_{p-1}$ and $X_{p-1} X_{p-1}=C_B$.

* If $n\equiv1\pmod3$, then $p-1$ is a multiple of three. Two calls remain modulo three, giving height one. The final M yields a standard numeral.
* If $n\equiv2\pmod3$, then $p-1$ is a multiple of three for standard p and is one modulo three at $p=n$. The count $n-2$ is divisible by six, so both cycles give a numeral. The final M again yields a standard numeral.

Both orbits therefore repeat the same three phases. Since $3\nmid n$, the states $J M$ and $W_n$ finish in positive blocks and neither source scores.

**The last open class.** Write $n=12r+8=3(4r+2)+2$. Each orbit completes $4r+2$ triples and then takes two more steps. Let $p_J$ and $p_S$ be the two numerical indices just after those triples. Then
$$
J M=(p_J-1,n),\qquad W_{n-1}=X_{p_S},\qquad S M=X_{p_S}R=X_{p_S}.
$$
Both source outputs have exactly one initial lambda. Even at $n=8$ this calculation goes through two complete triples, so a proof confined to the initial heights would already be inadequate.

The other possible finish is worth checking directly. If $n\equiv1\pmod3$, $W_{n-1}=C_p$ so $A_n=C_p R$. This has **two** initial lambdas. Its normal form looks like $\lambda t b.b\,u$, with $u$ obtained by wrapping t in $p-1$ copies of the operation $v\mapsto\lambda c.c\,v$. The head b is the inner variable, while a positive Church numeral would use the outer one. Zero has no application at all. This is the distinction checked in `wrappedMiss`.

## The remaining inputs

For positive multiples of six the [three-step return](274-tiny.md#three-outer-steps-pay-for-a-fresh-diagonal) works for both seeds. J finishes on a numeral. The shifted orbit also finishes on a numeral, but $A_n$ itself is the positive block $(p-2,q)$ before the last M, as in [note 277](277-champion.md#multiples-of-six).

For odd $n\ge3$, [the odd-pair calculation](277-champion.md#odd-n) has a particularly simple interpretation. From an odd seed $p\ge n$ the first two L steps give height $p-1$. Each further step removes two levels, since two calls of any positive row preserve odd numerical states. So the first return takes exactly $(p+3)/2$ steps. With $p=n^n$ the shifted orbit cannot return in time. With $p=n$ the second excursion has $(n-3)/2$ steps available and its new seed is at least n. For $n\ge5$ this is enough to start the excursion and too little to finish it. At three, J gives $(X_2 C_{27})M=X_1^{[27]}M$, a numeral. At zero both give $C_0$. At one J gives $R C_1$ and S gives R, neither numerical. At two J gives $(1,2)$ and S gives $X_4$, both positive blocks.

Full normalization of J is proved in [note 276](276-reversal.md#totality-and-the-cost-of-a-return). The same block argument normalizes the shifted orbit. To see it for S itself, applying a numerical state $C_p$ to R gives the composition power of R, which normalizes under a fresh binder by iterating the wrapper $u\mapsto\lambda b.b\,u$. A positive block of height i on R uses $X_i R=X_i$ on its first call and ordinary block descent thereafter. This establishes the promised domains with no divergence assumptions.

## Exact depth for every cutoff from six onward

Let $G_0(x)=x^2$, $G_{i+1}(x)=G_i^{[x]}(2)$ and $\Delta(x)=G_x(x)$, as in [note 276](276-reversal.md). With $k=\lfloor N/6\rfloor$ we have

$$
\Delta^{[2k-1]}(N)<R_J(N)<\Delta^{[2k]}(N)
\qquad (N\ge6).
$$

The [lower bound](../formal/period/Reversal.lean) at $6k$ already allows for starting at $6k+5$. For the upper bound the exact domain gives $R_J(N)=R_J(6k)$, and note 276 bounds this by $\Delta^{[2k]}(6k)$ strictly. Monotonicity gives both inequalities at N. This removes the eventual qualification in [note 277](277-champion.md). It also shows that **every** positive multiple of six sets a record. The previous interval lies below the new lower bound, and the exceptional hit at three is below $\Delta(6)$ by note 276.

## How to check the scope

The [replay script](../formal/period/replay.sh) builds in a temporary directory, examines the axioms of the main theorems and replays the modules with `leanchecker`. Use Lean 4.37.1 and a checkout containing the pinned `lean43` commit. From Lambweh run

~~~sh
git fetch origin lean43
bash formal/period/replay.sh
~~~

| Lean file | Main result |
|---|---|
| [Reversal](../formal/period/Reversal.lean) | `input` checks J's 32 bits and `witness` gives the large numerical outputs. |
| [WeightDefs](../formal/period/WeightDefs.lean) and [Credit](../formal/period/Credit.lean) | `pairEq` proves (1). `act` and `two` give the weight bound at every height. |
| [ReturnCycles](../formal/period/ReturnCycles.lean) and [Strip](../formal/period/Strip.lean) | `cycleStep`, `five` and `allHeights` prove the required returns and append bounds simultaneously. |
| [LastSwap](../formal/period/LastSwap.lean) | `swapBits` checks S. `evenMiss` covers the even bases above and `lastResidue` specializes to eight modulo twelve. |
| [OddOrbit](../formal/period/OddOrbit.lean) and [MultipleSix](../formal/period/MultipleSix.lean) | Odd inputs, multiples of six and the small cases. |
| [Domains](../formal/period/Domains.lean) | `Period.Credit.domains` proves both exact domains and normalization. `Period.Credit.beatsSwap` gives the exact cutoff for strict victory over S. |

The formal argument uses slightly weaker intermediate bounds. It counts a positive height as one extra unit of weight, so a call increases this adjusted weight by at least one. A positive operand gains at least two in ordinary weight. The lower bound d after two calls suffices because the append argument needs the descent supplement only for counts strictly greater than the intervening height. `Strong` uses a fixed floor of eight and residue four. The initial weight n is allowed separately, including four.

For the comparison against the other programs use a trusted [Church Growth checkout at `71aad073`][cg] alongside Lambweh. Run the following with assertions enabled.

~~~sh
python3 tiny274.py ../church-growth
python3 champion277.py ../church-growth
~~~

These check the supplementary comparisons in [274](274-tiny.md) and [277](277-champion.md). To regenerate the 30–32 bit tables from the pinned ledger, run `python3 screen33.py 30 31 32` and `python3 partial33.py 30 31 32` in that checkout first. The replay matched the archived screening, counts and proof rows. Of 978,447 sources of exactly 32 bits, 3,673 reached the second pass. Its split was 3,544 earlier bounds, 25 domain arguments, 98 restricted word proofs, four direct calculations and the two programs above. The three older moving-height checks in `champion277.py` remain reproducible. The new domain theorem needs none of them.

The census and the upper growth estimate are mathematical arguments supported by executable checks. The Lean results for J and S are independent of all census files.

[cg]: https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1
[six]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/204-reset.md
