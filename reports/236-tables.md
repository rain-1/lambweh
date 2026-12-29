# When an operator needs a table of answers

*Lambweh note 236 · [Layer checker](../layers236.py) · [Sources](../results/round219/hits237.csv) · [Companion proof](236a-lists.md)*

**Rows 359, 360, 429, 430, 459, 488 and 489 never return a first lambda.** Each source is $(λu.u\,u)F$. We use call by name without η. Write $K(x)=λz.x$, $I=λz.z$, $R(x)=λz.x\,K(z)$ and $P(x)=λz.z\,K(x)$ with fresh binders. Superscripts count iteration. In each row $F x=x\,G(x)$ followed by the extra operand in column two, if any.

| Row | Extra | $G(A)b$ | $L(x)z$ |
|---:|:---:|---|---|
|359|x|$A(A\,L(b))$|$x\,K^2(z)$|
|360|I|$A(A(A\,K^2(b)))$| — |
|429| — |$A\,L(b)\,A$|$x\,D(z)$ where $D(z)=K(λt.t\,z)$|
|430| — |$A\,L(b)\,K(b)$|$x\,(x\,K(z))$|
|459| — |$A\,L(b)$|$x\,(x\,K(z))\,K(z)$|
|488| — |$A(A\,L(b))$|$x\,P(z)$|
|489| — |$A(A\,L(b))$|$x\,R(z)$|

Write $s↝t$ if s β-reduces to t followed by any number of extra operands. A strict operator A has $A x↝x$ for a fresh variable. Thus $A t↝t$ for any t. Use this rule in operator position only. By [the residual argument](212a-reverse.md#why-this-grammar-proves-divergence) these transitions cannot increase a finite cost to a lambda. Each infinite path below forces infinitely many head contractions, ruling out finite cost. Exact arrows allow β inside subterms.

## A binary table shared by 429 and 488

Probe with $W=D$ in 429 and $W=K$ in 488. Store a nonempty list E of length c with the following meaning for A.

* For $0≤m<c$, $A(W^m x)↝F(L^{E[m]}x)$, indexing from zero.
* For $m≥c$ the result reduces **exactly** to $λt.t\,(W^{m-c}x)$ in 429, or $W^{m-c}x$ in 488.

Start with $E_F=[0]$. Stepping from A to G(A) changes the table to

$$
 [E[0]+1]\mathbin{+\!\!+} E[1:]\mathbin{+\!\!+} E.
$$

Indeed $L(W^m x)→W^m x$ for positive m. The first copy of A therefore has the indicated first half. At overflow, the continuation in 429 applies the waiting A to the remainder. In 488 the outer A does this directly. In the first half of 488 one must also justify discarding that outer call. A is strict by its first table entry since F applied to any iterate of L on x demands x. Each L consumes one argument and supplies one to the next layer.

The table for $L(G(A))$ drops the first entry from this doubled table. In 429 this follows immediately by adding D to the probe. In 488 use $L(P(x))→K(x)$, giving $L(G(A))x→A(A\,K(x))$. Thus the shift works even at zero.

Now $F A→ A\,G(A)↝F(L^{E[0]}G(A))$. Starting with F, tables stay binary. If the leading digit is one the temporary two is precisely the digit dropped. The list never empties. The first tables, read as strings, are

    0 → 10 → 010 → 110010 → 10010110010

This supplies infinitely many forced F steps. No periodicity of the lists is needed.

## Finite loops over growing capacities, 430 and 459

Represent operators by words starting at F, outermost letter on the right. Capacity c means $A(K^m x)→K^{m-c}x$ for every $m≥c$. The empty word has capacity one. Appending G adds one, appending L gives $2c-1$ in 430 or $2c$ in 459, and appending R subtracts one. Only positive capacities occur on the checked paths.

For L distribute $m+1$ wrappers over the two nested calls of A. In 459 the extra operand consumes one more. R adds one wrapper to its input. For G use
$L(K^m x)→K^m x$ in 430 for $m≥1$, and $L(K x)→R(x)$, $L(K^m x)→K^{m-1}x$ for $m≥2$ in 459. This proves cancellation at and above threshold by structural induction.

**Capacity proves strictness for free.** For closed A, if $A(K^c x)→x$ with x fresh, normal order must reach that variable. Follow head reduction with a fresh y in place of the probe up to its first use as operator. Such a use is necessary to expose x. The identical prefix on $A y$ exposes y with exactly c arguments, since fewer leave a lambda and more leave a variable with arguments. This also handles capacity zero.

Track a demanded call $P(K^m B)$ with $m<c(P)$, starting at $(F,0,F)$. Below c denotes the capacity of A. Each line gives a new triple by a prefix reduction.

| P | Condition | New triple |
|---|---|---|
| F | m=0 | $(B,0,G(B))$ |
| R(A) | all | $(A,m+1,B)$ |
| G(A) | m=0 | $(A,0,L(B))$ |
| G(A), 430 | $0<m<c$ | $(A,m,B)$ |
| G(A), 430 | $m=c$ | $(B,m+1,B)$ |
| G(A), 459 | m=1 | $(A,0,R(B))$ |
| G(A), 459 | m>1 | $(A,m-1,B)$ |
| L(A) | $m+1<2c$ | $(A,(m+1)\bmod c,B)$ |
| L(A), 459 | $m+1=2c$ | $(B,2c,B)$ |

For L, cancel the inner A if possible. Otherwise discard the strict outer call. If both cancel, the last operand in 459 is still present. The G lines follow from the same probe identities as the capacity calculation. Each step opens the head operator. The checker verifies positive capacities along both paths and finds identical triples at steps 26 and 35 for 430, and 152 and 176 for 459, counting from zero. Hence the paths repeat forever.

## When the words grow forever, 359 and 489

Use the same capacity lemma. In 359 start at capacity two and in 489 at one. G doubles capacity as $L(K^m x)→K^m x$ for positive m. In 359 applying L subtracts two. In 489 applying L preserves capacity since $R(K^m x)→K^m x$ for positive m, and applying R subtracts one. Only form words with positive intermediate capacities.

One round begins at F A, so the first demand is $A\,G(A)$. Set B to G(A) and m to zero. Strip the outer letters of A, maintaining a demand for the remaining operator on $K^m B$, with m below its capacity.

* At G with inner capacity c, if m is zero, replace B by L(B) and discard the strict outer call. Otherwise cancel the inner copy if $m≥c$, subtracting c, and discard the outer call instead if $m<c$.
* In 359 at L, add two to m. In 489 at L, replace B by R(B) when m is zero and leave it alone otherwise. At R add one to m.

Each rule preserves the strict inequality on the remaining input. At the end m must be zero, by evenness in 359 or by capacity one in 489. Thus we demand F B, the next round.

Why are all newly constructed words legal? At round n starting at zero there are n G letters. Hence at most n new L letters are added. In 359 if $c_n≥2n+2$ then $c_{n+1}≥2c_n-2n≥2(n+1)+2$. In 489 there are at most $n(n-1)/2$ old L letters, hence at most this many new R letters. So $c_n≥1+n(n+1)/2$ propagates by $c_{n+1}≥2c_n-n(n-1)/2$. Both bounds start true and cover the worst intermediate loss after the initial doubling. Each round forces an F step.

## A third copy, 360

Here F has capacity two and G replaces c by $3c-2$ by passing the probe through three copies. All capacities are even. Starting from F A demand $A\,G(A)$. Strip each G by changing m to $(m+2)\bmod c$. Indeed $m+2<3c$, so cancel up to two inner copies and discard any strict outer calls. The final even m below two is zero. This returns to F G(A) with one more layer forever.

## Replay and limits

Run `python3 -B layers236.py`. It constructs each seed from open equations, checks the two finite cycles, tests finite initial segments of the table and word recurrences, and matches demanded copies in the source panel. The unbounded inductions are handwritten. The matcher also accepts arbitrary trailing arguments or a discovery beneath a lambda, in the latter case concluding only failure of full normalization. It does not infer a general capacity formula from finitely many observations.
