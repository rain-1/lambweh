# 276. Three applications per diagonal

**Update.** [Note 278](278-champion.md) proves the exact numerical domain in Lean. Combined with the bounds below it gives the precise depth at every cutoff from six onward.

Here is the 32-bit program from [the minimum argument](274-tiny.md).

~~~text
R b c = c b
J m   = m (λa.a R m) m
00010110000101100000011011011010
~~~

Count only the closed program. Use full β-normalization without η on $C_n=\lambda f x.f^{[n]}x$. A literal numeral contributes its index, with brackets denoting iteration. Let $R_J(N)$ be the largest such index through N, initially $-1$. Use [the same scale as the Lean proof](275-hierarchy.md),

$$
G_0(x)=x^2,\qquad G_{i+1}(x)=G_i^{[x]}(2),\qquad \Delta(x)=G_x(x).
$$

**J normalizes for every n.** For $N\ge6$ its record satisfies

$$
\boxed{\quad\Delta^{[2\lfloor N/6\rfloor-1]}(N)
< R_J(N) < \Delta^{[\lfloor N/3\rfloor]}(N).\quad}
$$

In particular, at $n=6k$ the output itself falls strictly between the $(2k-1)$st and $2k$th iterates. Its diagonal depth is **exactly $2k-1$**. The record measured from N has that same depth through $N=6k+2$. For the next three cutoffs there is an uncertainty of at most one call. In all cases the depth divided by N tends to $1/3$. Compare the [33-bit program](275-hierarchy.md), where the corresponding limit is 1.

The proof has two parts. On one progression the complete return map can be written down. For the upper bound we need control of every other input too. The useful fact is that **after the expensive first part of a return, the rest of that return uses cheaper rows**.

## Totality and the cost of a return

Fix $n\ge2$ and write $M=C_n$, $B=n^n$, $X_0=M$, $X_{i+1}=R X_i$ and $L a=a R M$. A state of height zero and weight w denotes $C_w$. At height i positive it denotes the composition power $X_i^{[w]}$ with its argument still to come. A single copy is equivalent to its one-fold block since $X_i$ reduces to an abstraction. These states normalize. Under a binder a positive block just appends w copies of the normalizable payload $X_{i-1}$ to the bound variable. It has only one initial lambda, so it earns no numerical score.

Here are the transitions, including the case of one copy.

* $L C_p=X_p$ and $L X_p=X_p M$, since $X_i R=R X_{i-1}=X_i$ for $i>0$.
* For $w\ge2$, applying L to a block of height i gives $(X_i^{[w-2]}C_B)\,M$. Indeed the first call on R returns $X_i$ and the second gives $X_i X_i=M M=C_B$ by pairwise cancellation.

A single $X_i$ with $i>0$ acting on a state of smaller height gives height below i. Acting on any state of height j it gives height strictly below $\max(i,j)$. Here is the full induction. On $C_w$ it appends $X_{i-1}$, giving weight $n^w$ at height zero if $i=1$, and weight w at height $i-1$ otherwise. On a positive block of height j it gives

$$
X_j^{[w-1]}(X_j X_{i-1}).
$$

The inner term cancels down to height $d=\max(i-1-j,j-i,0)$ and has weight B if zero and n otherwise. At maximum h, first take $i=h$ and $j<h$. Then $j,d<h$ and the whole remaining iteration stays below h by induction. Now take $j=h$ and $i\le h$. Then $d<h$ and the remaining iteration uses the just-proved case. In these calculations starting with weight at least n preserves that bound. The same applies to supplying M to a state, by iterating the single action or using numeral arithmetic.

It follows that each iterate of L is a state. After a numeral $C_p$ the next two states are $X_p$ and the block $(p-1,n)$, with $p\ge n$. Each subsequent L on a positive block of weight at least n either returns a numeral or lowers the height. This proves totality, including unfinished returns at the last iteration. At zero the result is $C_0$ and at one it is $R C_1$, up to β. The latter is a one-binder normal form after normalization.

## Paying for arbitrary heights

For the estimates fix $n\ge4$. Every $G_i$ is increasing on integers at least two, at least squaring, and strictly increasing in i there. See [Growth](../formal/period/Growth.lean) and [Bounds](../formal/period/Bounds.lean). Also
$$
G_1(y)=2^{2^y},\qquad B^2\le G_1(n),\qquad n^w\le G_1(w)\quad(w\ge n).
$$
For the middle bound use $2n\log_2 n\le2^n$ at four and then double the right side at each increment. In particular n calls to any $G_j$ with $j\ge1$ from two cover $B^2$, since the last call starts at least at $n+1$.

**Single action lemma.** Let $X_i$ act on a state $(j,w)$ with $w\ge n$, producing weight v. Then

$$
Bv\ \le\
\begin{cases}
G_i(Bw)&i>j,\\
G_{j+1}(Bw)&1\le i\le j.
\end{cases}
$$

Use the same two-stage induction as for heights. A numeral operand is immediate, using $B n^w\le G_1(Bw)$. For $i>j>0$, start the cancellation formula at weight n or B. If $d<j$ all remaining calls are on lower operands and cost at most $G_j$ each in the padded coordinate $Bw$. If $d\ge j$ the maximum is initially at most $i-2$, and stays so. Thus in either case each call costs at most $G_{i-1}$. From two, n calls cover the initial padded weight and $w-1$ further calls suffice. This fits in $Bw$ calls. For $i\le j$ the cancelled state is below j. Now use $G_j$ for each step, by the first part at j. This gives the second line. There is no assumption that the height is bounded by the current weight.

## One excursion costs less than one diagonal

Start at $C_p$, $p\ge n$, and stop at the next numeral within the available n steps. We show its index is strictly below $\Delta(p)$. The return takes at least three steps. At the third step we must compute
$$
(X_{p-1}^{[n-2]} C_B)\,M.
$$

Put $t=G_{p-1}^{[n-1]}(2)$. One $G_{p-1}$ call from two covers $B^2$, since $G_{p-2}(2)\ge p+2$ and $G_{p-1}(2)=G_{p-2}(G_{p-2}(2))$. Each of the $n-2$ subsequent single actions has a lower operand. Hence **before supplying M** we have height at most $p-2$ and padded weight at most t.

One more $G_{p-1}$ call is available. It gives **t** calls to $G_{p-2}$ from two. Write $K=G_{p-2}$. Spend n calls reaching $B^2$. If the state is numerical, its weight w might exceed $B^2$. Spend at most $\lfloor t/B\rfloor$ further K calls to reach w, since $w\le t/B$ and each call increases the argument. One more K call then covers $B n^w$ because $2w\log_2 n\le2^w$ for $w\ge n\ge4$. For a positive block its weight is at most $t/B$, so supplying M takes at most $t/B$ calls of K, by the single action lemma starting from M. Any positive height left is now at most $p-3$.

All subsequent L steps up to the return cost at most **two** K calls each. Indeed, if the running bound u covers $B^2$ and $Bw$, computing $X_i^{[w-2]}C_B$ for $i\le p-3$ takes at most $n+w-2\le u$ calls of $G_{p-3}$ from two. One K call pays. With the new bound the same argument pays for supplying M, using the new number of copies from M or simply exponentiating if numerical. The height bound persists. In total we used at most
$$
n+1+t/B+2n<t
$$
calls, since $t\ge B^2$ and $B=n^n$. Thus the index is below $G_{p-1}(t)=G_{p-1}^{[n]}(2)\le G_p(p)$, as claimed.

There are at most $\lfloor n/3\rfloor$ complete returns. Monotonicity now gives the record upper bound for inputs from four to N. At two we finish on a positive block. At three the third step gives $(X_2 C_{27})C_3=X_1^{[27]}C_3$, a numeral. Its index is $e^{[27]}(3)$ for $e(x)=3^x$, below $G_3(6)\le\Delta(6)$ since $G_1(x)\ge3^x$ for $x\ge3$ and $G_2(2)>30$.

## On multiples of six the upper bound is sharp

Now $6\mid n$ and $n\ge6$. All indices below are positive multiples of six. Use the exact [three-step return](274-tiny.md#one-reversal-builds-a-hierarchy). At each $d\ge3$, $X_d^2 C_z$ is a power of $X_1$ of multiplicity $P_d(z)$, and $X_d^3 C_z=C_{H_d(z)}$. We will use
$$
H_d(z)\ge P_d(z)\ge z,\qquad
P_3(z)=S_2^{[(z-2)/2]}(B),\quad
P_{d+1}(z)=P_d\big(H_d^{[(z-3)/3]}(B)\big)
$$
where $S_2(z)$ iterates $x\mapsto n^x$ exactly $z-1$ times from B.

**One level per increase of d.** For $z=6u$,
$$H_d(z)\ge 6 G_{d-1}(u).$$
Indeed $S_2(x)\ge G_1(x)$ since $B\ge 2^2$ and $n^y\ge y^2$ at every later argument. Also $S_2(x)\ge6x$ for $x\ge6$. At depth three we have $3u-1\ge u+1$ calls, enough for $G_2(u)$ and the factor six. At the successor, $2u-1\ge u$ calls of $H_d$ from $B\ge12$ suffice to simulate u calls of $G_{d-1}$ from two, maintaining that factor. The last $P_d$ preserves the bound.

For $p\ge n$, the exact return $L^3 C_p=C_{T(p)}$ now gives
$$
T(p)=H_{p-2}^{[q/3]}(n)>q,\qquad
q=H_{p-1}^{[(n-3)/3]}(B)\ge6G_{p-2}(2).
$$
The strict inequality follows from doubling at each call as in the return proof. Now $G_{p-2}(2)=G_{p-3}(G_{p-3}(2))$ and $G_{p-3}(2)\ge p+1$. Thus
$$
\Delta(p-3)<T(p)-3,\qquad T(p)<\Delta(p).
$$

Take $n=6\lfloor N/6\rfloor$. The first return already has $T(n)-3>N$ by the factor six and $N\le n+5$. Each of the remaining $n/3-1$ returns pays for a whole diagonal from the shifted index. All these calculations close on multiples of six. The output itself proves the lower bound on the record.

## What to check

[Reversal.lean](../formal/period/Reversal.lean) checks the lower bound directly from the 32-bit source. The theorem `many` proves the two-step block and three-step numeral assertions by strong induction on height. The readout supplies M twice, reaching $X_{d-2}^{[n]}M$, and invokes a lower-height return theorem before the remaining exponentiations. The theorem `loop` proves the three outer steps, and `witness` gives the normal form and the strict lower bound from $n+5$ on every positive multiple of six. Run `bash formal/period/replay.sh`. The all-input upper bound and totality outside that progression are hand proofs. The [supplementary replay](../tiny274.py) checks J's encoding against the census. To check the first two steps by substitution, use $C_p R M=R^{[p]} M$ and $(R X_{p-1}) R M=R X_{p-1} M=M X_{p-1}$. No computation of an actual giant output is required. The bounds leave open the precise record depth in the other three residue classes.
