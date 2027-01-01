# 312. The last diagonal bounds the full answer

[Paper](../output/pdf/thirty.pdf) · [Lean theorem](../formal/thirty/Sandwich.lean) · [Records](../formal/thirty/Records.lean) · [Replay](../formal/thirty/replay.txt) · [Source archive](../output/pdf/thirty-source.zip)

## The theorem

Supply a free Church numeral $C_n=\lambda f z.f^{[n]}(z)$ to the closed program

~~~text
P = (λx.x (x x)) (λt a.t a t)
010001100110100000010111010110
~~~

Use full normal-order β reduction under lambdas without η. Write $s(n)$ for the unshared BLC bit length of the result. Each application and binder costs two bits. A variable of one-based binder distance $i$ costs $i+1$. Put $F_0(x)=x+1$, $F_{r+1}(x)=F_r^{[x]}(x)$ and $A(x)=F_x(x)$, with brackets denoting iteration.

Every input normalizes. For each even $n=2h\ge2$ the answer has exactly one leading lambda. For all $0\le v\le4n$ the same answer satisfies

$$
6 A^{[h-1]}(v)+6\le s(n)<A^{[h]}(n+5)<A^{[h+1]}(n)<A^{[h+2]}(n).
$$

The last expression was the previous eventual upper bound. The shifted upper estimate includes zero, since $P C_0$ reduces to the identity and $4<5$. The old unshifted bound fails there, since $A^{[2]}(0)=2$.

For $N\ge4$, let $n=2\lfloor N/2\rfloor$. Then $s(n)>6s(j)$ for **every** $j\le N$ other than $n$. In particular the running record is exactly $s(n)$.

## Why depth and count must be separated

Write $B=\lambda t a.t a t$, $L=B B$ and $X_i=B^{[i]}(C_u)$ at a fixed base $u$. Contraction gives $L y\to^* y B y$ and $X_{i+1}b\to^*X_i b X_i$. In particular, for positive indices,

$$
L(L C_u)\to^* X_u X_1\cdots X_u,\qquad
P C_n\to^*(L^{[n]} C_n)X_1\cdots X_{n-1}.
$$

In the second formula all trailing operators keep base $n$. A state $(i,a)$ represents $\lambda z.X_i^{[a]}(z)$, also allowing $X_i$ itself at $a=1$. At tag zero this reduces to $C_{u^a}$. For a single $X_0$ the action on $(j,b)$ multiplies $b$ by $u$. A positive $X_i$ on $(j,b)$ runs $bu$ copies of $X_j$ on $X_0$ and supplies $X_1,\ldots,X_{i-1}$ in order.

At even base $u\ge2$ every new count is even. Let $D_i(j)$ be the tag after a positive even number of copies of $X_i$. It is $j$ at zero, zero at one, $i-1$ at positive multiples of four, and one at indices congruent to two modulo four. At all remaining indices it is two for positive even $j$ and zero otherwise. The single-copy tags satisfy $d_0(j)=j$, $d_1(j)=D_j(0)$ and $d_{i+1}(j)=D_{d_i(j)}(i)$ for $i\ge1$. Substitution gives $d_i^{[2]}=D_i$, $D_i^{[2]}=D_i$ and $d_i(j)<\max(i,j)$ for positive $i$.

Induct on the maximum tag $m$. For a positive operator and a right tag below $m$, each inner operation uses lower tags. Hence repetitions of $X_m$ on a lower tag are available. When the right tag is $m$, the initial loop starts at zero and uses exactly such repetitions. Every subsequent operand again uses lower tags. This proves termination and justifies the tag equations.

In the two-call expression, after operand $k\ge2$ the tag is $0,1,2,k$ respectively when $u-k$ is $0,1,2,3$ modulo four. Check $k=2$ directly, then apply $D$ at each step. The final zero gives a numeral $C_z$ with even $z=g(u)=u^b\ge u$. In the final list after the last pair, $C_z X_1$ represents $(1,z)$. At $n=2$ this is the answer state. Otherwise $C_z X_1 X_2$ has tag zero, and the same phase rule now uses $2-k$ in place of $u-k$. The final tag is positive. The huge $z$ is only a count in this list. All its tags are bounded by $n$.

## Upper estimates

**Applying a power.** Suppose $x\ge9$ bounds the base, the tag bound $m$, and both positive counts. Applying $(i,a)$ to $(j,b)$ with $i,j\le m$ yields count at most $F_{m+3}^{[8]}(x)$. The same argument applies at odd bases on odd right counts.

Indeed $F_2(x)=x2^x\ge40x^2$. Products take one call of rank at least two, and $bu^a\le F_3(x)$ by repeated multiplication. This handles operator zero. For positive operators let $p=F_{m+2}$ and $q=F_{m+3}$. Two calls of $q$ give $x+q(x)\ge40x^2$ iterations of $p$. When $j<m$, the original $a$ copies together need at most $x(1+8m)$ calls of $p$ by induction, including each product and at most $m$ lower operations per copy. Thus two calls of $q$ suffice. When $j=m$, allow one $q$ for $bu$, two for the initial loop on zero at the enlarged bound, two for the remaining lower operands and two for the remaining copies on a lower argument. This fits eight. The count of the whole operator power enters the initial bound only once.

**Reading a positive tag.** Now let $p=F_{m+3}$ and $q=F_{m+4}$ for any $m\ge0$. For a neutral normal $t$ under one binder, with $x\ge9$ bounding its size and $u$, the neutral result of $X_k t X_k$ has length at most $p^{[k+1]}(x)$. At zero the size is at most $(x+2)u+5u+6\le40x^2$. At the next tag apply the induction hypothesis to $t$ and separately to a fresh variable to normalize the stored $X_{k+1}$. With $y=p^{[k+1]}(x)$ the combined length is at most $2y+4\le p(y)$. Thus for $1\le i\le x$ and $2\le b\le x$, the entire state $(i,b)$ costs at most $ib+2$ iterations of $p$ including its outer binder. Two calls of $q$ suffice.

**Combining the estimates.** At the current even base $n\le u$, choose $x\ge u+5$, $m=x-5$, $p=F_{m+3}$, $q=F_{x-1}$ and $y=x+2\ge9$. Rows are strictly increasing on positive arguments by induction. From $x+2<2x\le q(x)$ and unit growth at each remaining iteration,

$$
q^{[k]}(x+2)+(x-k-1)<A(x)\qquad(k+1\le x).
$$

The $u$ state applications of a pair and the power $z=u^b$ use at most $8u+1$ calls of $p$, hence $z\le q^{[2]}(y)$. The inequality with $k=2$ gives $z+5\le A(x)$. If another pair remains, replace $(u,x)$ by $(z,A(x))$.

For the last pair keep the same $m$. Starting at $q^{[2]}(y)$, the final list needs at most $8(n-1)$ calls of $p$, hence two more of $q$. Reading the positive tag takes at most two further calls of $q$. The inequality with $k=6$ proves $s(n)\le q^{[6]}(y)<A(x)$. Start at $x=n+5$ and induct over the $h$ pairs. Finally $n+5<n2^n\le A(n)$ for $n\ge2$.

## Lower bound and records

A single call multiplies the count by at least $u$, by the same induction on tags. A positive tag gives at least $2bu$ from the initial loop. For $i\ge6$ the even table gives a $k$ between $i-5$ and $i-2$ with $d_k(j)=0$. Use residue three modulo four for odd or zero $j$, and residue one for positive even $j$, replacing one itself by two. This yields count at least $F_r(t)$ for $i\ge5r+1$ and $t\le\max(u,b)$. At rank zero use $2bu$. For the step the intermediate zero tag at $k$ has count $a\ge2bu$. The next two operands start $u^a\ge2t$ copies of $X_k$ on $X_{k+1}$. Spend $t$ reaching count at least $t$, then $t$ applying the inductive estimate.

The first count of a pair is at least $2u$, and at least $A(t)$ when $5t+1\le u$. The final count $b$ is at least twice the first, hence at least eight. Since $u^b\ge6b+6$, the first pair gives at least $24n+6$, and subsequent pairs carry $6t+6$ to at least $6A(t)+6$. The final list preserves the lower bound. Each positive-tag application to a fresh neutral adds at least one bit. This proves the claimed lower bound through $v=4n$, strengthening [note 310](310-thirty.md).

For even $t\ge2$, use $v=t+5$ in the lower bound at $t+2$. Then $6s(t)<s(t+2)$. For odd $5\le j\le n+1$, [the odd proof](311-odd.md) gives $s(j)<A(j+5)$, while $j+5\le4n$. The comparison even holds through odd $j\le4n-5$. Inputs zero and one give lengths four and seventeen. At three the odd calculation ends at tag two. Its $96$ calls of $F_6$ starting at $10$ fit in two calls of $F_7$. Two more cover readout, so $s(3)\le F_7^{[4]}(10)<A(8)$ by the preceding inequality at $x=8$. Apply the lower bound at $v=8$ to cover all three small cases.

## Verification and limits

Run `bash formal/thirty/replay.sh` at the repository root with Lean 4.37.1. The script builds all 21 modules from source, checks the axiom lists and replays the modules with `leanchecker`. [Unique](../formal/thirty/Unique.lean) proves that a directed reduction to a full normal form gives the same answer as normal order. [Sandwich](../formal/thirty/Sandwich.lean) uses this to combine the bounds. [Records](../formal/thirty/Records.lean) proves the exact winning input.

These are uniform theorems about full output size for one program. They give no bound on the time needed by a particular implementation, no claim of strong normalization, and no optimality claim over all 30-bit programs.
