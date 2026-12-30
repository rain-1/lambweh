# 274. The first unbounded sequence of Ackermann calls costs 32 bits

Consider the following small program. It contains a single reversal and no explicit arithmetic.

~~~text
R = λb c.c b
J = λm.m (λa.a R m) m
00010110000101100000011011011010
~~~

Count the closed source only. Apply it to $C_n=\lambda f x.f^{[n]}x$, normalize in full normal order without η, and record the greatest literal Church index seen through input N, initially $-1$. Write $R_J(N)$ for this record. A divergent input or a normal form of the wrong shape leaves the record unchanged.

Let $F_0(x)=x+1$, $F_{j+1}(x)=F_j^{[x]}(x)$, $A(x)=F_x(x)$. Consider the test

$$\forall k\in\mathbb N,\quad R_J(N)>A^{[k]}(N)\quad\text{for all sufficiently large }N.$$

**J passes. No shorter program passes**, using the archived Church Growth census and the supplementary comparison below. This tests a precise form of repeated feedback. Every fixed sequence of primitive recursive calculations and calls to A has a bound by a fixed iterate of A, by induction on composition using the maximum argument as input bound. In particular a single row chosen by a primitive recursive address, even one gigantic in n, is insufficient. Conversely fixed iterations of A are examples of such sequences.

The [Lean proof](../formal/period/Reversal.lean) checks J's actual BLC and proves the growth lower bound for every positive multiple of six, including the margin for the five following cutoffs. The [comparison of scales](275-hierarchy.md) explains why that theorem with $\Delta$ suffices for the test with A. [The matching upper bound](276-reversal.md) also proves totality.

The first jump past primitive recursion alone was already possible at [29 bits][29]. We obtain the stronger property here on inputs divisible by six. We make no minimality claim for universal compilers, for programs required to return a numeral on every input, or for closed terms scored by binary length of the normal form.

## One reversal builds a hierarchy

Fix $n\ge6$ divisible by six, $M=C_n$, $B=n^n$, $X_0=M$, $X_{d+1}=R X_d$. Thus $X_{d+1}y=y X_d$. In this section positive numerical indices z lie in $6\mathbb N_{>0}$.

Two elementary facts will do much of the work.

* $X_j X_j=C_B$ for every j. Cancel one reversal on each side by two β steps with the definitions unfolded, then use $M M=C_B$.
* Any power of $X_j$ for $j>0$, supplied M repeatedly, reaches a numeral after at most j arguments. This is the [block descent lemma][51]. For clarity, blocks are numerals or nonempty composition powers of a single positive-depth $X_i$. A numeral on the left preserves operand depth. A positive-depth operator lowers the maximum depth strictly. Indeed $X_d y = y X_{d-1}$ reduces the maximum when y has smaller depth. Iterate this argument for a power. If y has depth d, then $X_i y=y X_{i-1}$ for $1\le i\le d$ uses the preceding case, and any remaining copies act at smaller maximum or on a smaller operand. These inductions preserve positive multiples of six for numeral indices. Further supplies of M send an index x to $n^x$.

Consequently
$$X_d^2 C_z=X_{d-1}^{[z-1]} C_B\qquad (d\ge2),$$
where powers on operators mean composition. Set $e(x)=n^x$, $S_2(z)=e^{[z-1]}(B)$, so $X_2^2 C_z=C_{S_2(z)}$.

**Three-step return.** For $d\ge3$ define $P_d,H_d$ by
$$X_d^2 C_z=X_1^{[P_d(z)]},\qquad X_d^3 C_z=C_{H_d(z)}.$$
Their exact recurrence is
$$
P_3(z)=S_2^{[(z-2)/2]}(B),\qquad
P_{d+1}(z)=P_d\big(H_d^{[(z-3)/3]}(B)\big).
$$
For $H_d(z)$ start at $X_{d-1}$ and supply M exactly $P_d(z)$ times.

Indeed at depth three pair off all but the last of the $z-1$ copies of $X_2$. At higher depth group all but the last two copies into triples. The third step gives $X_1^{[P_d(z)]} X_{d-1}$, the stated sequence of supplies. To check that this reaches a numeral, induct simultaneously on d with
$$P_d(z)\ge 2z+2d,\qquad H_d(z)\ge P_d(z).$$
The base estimate follows from $B\ge6^6$ and $S_2(x)\ge 6x$. In the update each H adds at least six, so the new argument to P is at least $B+2(z-3)$. In the readout at least $P_d(z)-d+1$ exponentiations remain after descent, and $e(x)\ge 2x$ for positive x. In particular $6\cdot 2^{P_d(z)-d+1}\ge P_d(z)$ since $P_d(z)\ge 2d$. All indices remain multiples of six.

For $z\ge24$ put $x=\lfloor z/12\rfloor$. Then
$$H_d(z)\ge12 F_{d-3}(x).$$
This holds at depth three by the preceding estimate. Of the $(z-3)/3$ calls of $H_d$ in the next P, spend at most x getting the argument up to $12x$, since each at least doubles its input. At least x more calls remain for the successor rule.

## Three outer steps pay for a fresh diagonal

Write $L a=a R M$. Starting with a multiple $p\ge n$ of six, the first two outputs are
$$L C_p=X_p,\qquad L^2 C_p=X_{p-1}^{[n]}.$$
In the third output, supply R first. Since $X_i R=R X_{i-1}=X_i$ for $i>0$, the second copy gives $C_B$. This leaves $n-2$ copies, one more than a multiple of three. Hence
$$
q=H_{p-1}^{[(n-3)/3]}(B),\qquad
L^3 C_p=X_{p-2}^{[q]} M=C_{T(p)},\qquad
T(p)=H_{p-2}^{[q/3]}(n).
$$
The next group starts at depth **T(p)**. This is the feedback.

For $n\ge12$, $T(p)>q\ge12 F_{p-4}(2)$. The first inequality uses doubling for $q/3$ calls. Now $F_{j}(2)\ge j+3$ by induction, so $F_{p-4}(2)\ge A(p-5)$. Therefore $T(p)-5>A(p-5)$. The index of $J M$ is $T^{[n/3]}(n)$. For any N take $n=6\lfloor N/6\rfloor$. The first group takes the shifted index past N for N large, and there are unboundedly many groups left. This proves the running-record claim.

## Excluding every shorter source

This part is an executable census argument with mathematical lemmas, without Lean verification. Through 29 bits [the budget][29] and [exchange][280] put every record eventually below $A^{[2]}(N+1)$, hence $A^{[3]}(N)$. Use the [30 and 31 bit comparison][283] together with [the domain supplement][284]. The first pass has primitive recursive bounds or the strict bound $A^{[2]}$. Among the 975 and 1,559 residual rows, the constant and exclusion tests suffice directly. The rows rejected only by divergence have primitive recursively bounded records by the domain supplement. This leaves 17 and 46 word proofs, respectively, whose earlier bounds allowed too much growth.

[The supplementary checker](../tiny274.py) replays the simplified representatives with three restrictions on [the word calculus][285]. Use only marked words and shells. Disable applying an abstract word to a map suspension. The only allowed loop invariant is arbitrary word W. In particular a loop result cannot be assumed to provide a fresh numerical clock N.

| Bits | Marked | Shell | Separate argument |
|---:|---:|---:|---:|
| 30 | 7 | 9 | 1 |
| 31 | 16 | 27 | 3 |

**Why the restriction works.** In this calculus every N tag comes from the original input, arithmetic between N tags, or forwarding an existing tag. A W tag cannot be refined to N. Thus counts on explicit suspended powers are primitive recursively bounded, including products of counts. This follows by induction on the finite derivation, with the loop variable tagged W in the step. The two optional unrollings are fixed expressions. Applying a word to a word never increases the maximum letter height. Only constructing new letters can increase it, by one above the maximum of captured heights. Consequently the entire derivation has a primitive recursive bound h(n) on height. Add one for constructors, add costs for composition of calculations, and multiply the step increment by the count bound for a loop. A word's own numerical slots can still be arbitrarily large.

By [the data operation estimate][285] a single application at this height fits below $F_{c(h(n)+2)^2}$ for fixed c. The fixed derivation including its loops and readout adds a fixed number of successor steps, by the scan argument there, enlarging the initial row to cover all primitive recursive count bounds. Shells already use primitive recursive operations. The resulting row index is primitive recursively bounded, hence eventually less than $A(n)$. So $A^{[2]}(n)$ suffices, also after taking running maxima on a tail.

### Three short exceptions

Write $D a=a a$ and reuse M and R, now for arbitrary $n\ge 9$.

* $M R M D=X_n D=D X_{n-1}=C_B$.
* $M(\lambda a.a R a) M$ returns a numeral after every two steps. Starting from $C_p$, the first step builds the depth-p reversal tower with base $C_p$. The second applies that tower to R and itself, giving $C_{p^p}$. Odd steps have a single binder with variable head. The pair update is primitive recursive.
* $(\lambda f.f f)F$ with $F a b=a b a a$ gives $(F^{[n]}M) M F$. Put $U_i=F^{[i]} M$. For $i\ge1$, $U_i h=h^{[n]}M$ followed by one copy of $U_0$ and two copies each of $U_1,\ldots,U_{i-1}$ in order. It is numerical whenever h preserves numerals of index at least two. Indeed a numeral supplied twice with any such preserving map remains numerical, by iteration from that map **provided its self-application is numerical**. For $U_j$ this follows simultaneously, since the same expansion works with $h=U_j$ once preservation is known. Thus $U_n M$ is numerical. Applied to F it gives a composition power of F, with normal form beginning $\lambda a b.a b a a$ followed inside by further operands. It cannot be numerical.

### The 30-bit exception and two paths through a table

Let $F a b=a b a$, $G x=x F x$. The source $(\lambda f.f(f f))F$ gives $M G M$ followed by $T_1,\ldots,T_{n-1}$ in order, where $T_i=F^{[i]} M$. More generally start at any $C_p$, $p\ge 9$, so
$$T_i h=h^{[p]} C_p\, T_1\cdots T_{i-1}\qquad(i\ge1).$$
Write 0 for a numeral and j for a composition power of $T_j$ of exponent at least two. Positive labels have a single binder with neutral body. When p is even all numerical indices and powers encountered below are even, and likewise for odd p with odd indices and powers. This follows from numeral exponentiation and multiplication of composition counts. Single copies are written explicitly. The index and exponent parity assertion concerns the results of whole applications in the table. These can always be computed by unrolling the displayed identity on one letter at a time, combining a numeral with a block by exponentiation or by multiplying a composition count. For this template the maximum depth drops when applying two positive letters. In the expansion $h^{[p]}C_p$ the starting argument is at depth zero, and every trailing argument has smaller depth than the original operator. Induct on the maximum depth, first treating positive operators of maximal depth on smaller operands, then smaller operators on maximal operands, as in the block descent lemma.

Follow two paths through this expansion. Path A starts with label 1 at $T_2 h$, as happens when $T_1 h$ is numerical. Path B starts with label 0 at $T_2 h$. At column i the entry is the label of $T_i h$.

| i | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A even |1|0|3|2|1|0|7|2|1|
| B even |0|2|1|0|5|2|1|0|9|
| A odd |1|0|3|2|1|0|7|0|9|
| B odd |0|2|1|0|5|0|7|0|9|

Here are details proving the extrapolation. To advance column i apply the displayed power to $T_i$. A zero simply gives label i. The initial two transitions can be checked directly. $T_2$ takes a numeral to a power of $T_1$ and keeps that label on all subsequent applications. Thus $T_1 T_2$ has label 1, and applying $T_1$ again gives 0. This establishes column three. Also $T_2$ on $T_3$ gives 1 because $T_3$ preserves numerals. This gives column four. For even p, odd letters as h take path A and even letters path B. Indeed the odd columns map a numeral to 0 or 2, returning to 0 after two calls. The even columns map a numeral to an odd label and all subsequent calls on that trajectory give the same label. The resulting odd letter on $T_1$ gives 0 after two calls, including the case $T_5$ which first gives 2. Thus the paths apply also for powers of these arguments. This is a simultaneous induction. Establish each new column from earlier ones, then verify its trajectory from a numeral for deciding the path of that new letter. In particular $T_1$ acting twice on an even letter reaches 0. From column three onward the pairs repeat
$$(0,2),\ (i-1,1),\ (2,0),\ (1,i-1)$$
using the current column number i at each entry. In the second pair the long odd letter sends the even operand to 2 and fixes that label. In the fourth pair the long odd letter has the $(2,0)$ action. It sends the even operand to 0 and alternates 0 and 2, so the result after an even power is 2. Hence the next pair is again $(0,2)$. This proves the cycle.

For odd p, $T_5^{[p]} C_p$ ends at 2. This takes the A path from column two because a power of $T_2$ on $T_1$ gives 1. Thus the same entries through six apply. At column seven the alternating power in path B ends at 0, as does the power of $T_1$ in path A. Thereafter the odd columns give 0 on both paths and every even column gives its preceding index on both. Indeed the new odd letter preserves numerals, and its power on the next even letter gives 0. This verifies the paths inductively as above.

Now $G C_p=T_p$ and $G^2 C_p=T_p T_1\cdots T_p$. For even p, $T_p T_1$ has label 1 if $p=2\bmod4$, and $p-1$ otherwise. On $T_2$ these give respectively 0 and 2. Thus the remaining suffix follows A or B from column three through $p+1$, ending at 0 in either case. Consequently $G^{[n]}M$ is an even numeral for even n, and the final suffix follows A through column n, a positive label.

For odd n, $T_n T_1=0$ in label notation. Hence $T_n F=T_n T_1\cdots T_{n-1}$ follows B through n and is numerical. Any positive power of $T_n$ on F is therefore numerical too, since $T_n$ preserves numerals. Applying that numeral to the original power of $T_n$ only changes the multiplicity. After the first G all later G steps thus keep the same letter $T_n$. The final suffix uses only letters through height n. The same data estimate as above applies. Each G step uses one expansion of $T_n F$ with n ordinary applications, a scan of the current power for the remaining copies and ordinary multiplication. The outer loop has n steps. This puts the result below $A^{[2]}$ eventually and finishes the comparison.

## Replay and limitations

Run the [archived census instructions][283] for 30 and 31 bits or take its saved comparison files. From this repository use a trusted checkout of Church Growth at revision 71aad073bea231318a762cd1f49e459f40803ba1.

~~~sh
python3 tiny274.py ../church-growth
~~~

The script checks the new split, the four source matches and the encoding of J. It also unfolds the single-suffix table independently through column 48 for both parities, verifying a period dividing two before skipping any long orbit. The exclusion of shorter programs is a mathematical argument using executable checks. The [strict version](275-hierarchy.md) uses a separate upper bound.

For the replay we ran the following in a fresh copy of the pinned Church Growth sources with their 32-bit archive.

~~~sh
python3 screen33.py 30 31
python3 partial33.py 30 31
~~~

Both stages reproduced all six archived CSV files byte for byte, covering 293,840 and 522,913 sources respectively. The other bit lengths use the earlier results cited here.

[29]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/276-budget.md
[51]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/51-depth.md
[280]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/280-exchange.md
[283]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/283-minimum.md
[284]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/284-small.md
[285]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/285-word-budget.md
