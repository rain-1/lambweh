# Powers hiding in the operands

*Lambweh note 208 · [Program](../runtime_probe49.py) · [Ledger](../results/runtime49/probe.csv) · [Archive baseline](207-archive.md)*

Start with the 2,011 unresolved 49-bit sources left by note 207. None contains a literal Church numeral of index two or more. During a bounded search **seven** reveal such a numeral. Allowing the function being iterated to be a variable already in scope, or the two parameters to be reversed, expands the list to **53**.

The most useful discoveries came from watching powers of a variable. Two programs making strings of 32 and 16 calls admit a common normalization proof. Two others making strings of eight calls suggested a recursive divergence test that applies far beyond the examples.

Here and throughout use full β-normalization without η, with the **unshared** BLC normal form as the score. A positive index $i$ costs $i+1$ bits. Application and abstraction cost two each. A full divergence says nothing by itself about weak head. Row numbers count data rows of [the original rankings CSV](../results/rankings/remaining49.csv) from one before filtering. The ledger contains each exact input.

## What the probe sees

As in [Church Growth 397](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/397-runtime.md), start a normal-order machine on the complete source. Use a fresh rigid name every time a lambda with no argument is opened. At a rigid head, visit its operands as separate normalization goals. In the first 4,096 machine transitions inspect each active lambda and also every suspended operand whose code is a compound term. The latter can reveal a power before its first use, or even when it would never be used.

Each separate probe has 256 transitions to recognize a β-normal form

$$
 \lambda z_1\ldots z_b.\ u^{[n]}v,\qquad
 b\le 8,\quad u\ne v,\quad n\ge2.
$$

Here $u,v$ are variables and brackets mean iteration. Open the binders, then require exactly one operand at each occurrence of the same head u, ending in v with no operands. Number the new binders from the outside and print 0 for an earlier rigid name. A ledger entry uses the format $\text{site}/b/u/v/n/\text{first transition}/\text{probe cost}$, counting the first main transition as zero. A match proves that this isolated closure has the indicated form. Even an exact hit gives no verdict on the whole program.

## A stack that certifies full divergence

Rows 454 and 493 have the shape $\lambda a.(\lambda u.u\,u)F$ with

$$
 F x=x B_x,\qquad
 B_x y = y\,a\,(x(\lambda z.y(y z)))\quad\text{or}\quad
 B_x y = a\,y\,(x(\lambda z.y(y z))).
$$

Call an expression an actor if it can be proved to fail when applied to an actor. This looks circular. The trick is to use the proposed behavior as an **assumption on variables**, and then to give a proof that any such failure entails an actual infinite β-path.

Suppose x and y are actors. The expression $\lambda z.y(y z)$ is an actor, since assuming z is an actor gives the failing subexpression $y z$. Consequently $B_x$ is an actor by the occurrence of x applied to this newly certified actor. This establishes that F itself is an actor and $F F$ fails. Both placements of a work equally well.

### An algorithm for arbitrary stack patterns

Fix a nonempty binary word p. Marking a variable means assuming that on an argument stack beginning with p it fails, where 1 requires a marked argument and 0 accepts any argument. The preceding example uses $p=1$. The more interesting pattern $p=11$ needs two cooperating operands.

Compute $D(t,\Gamma,s)$ recursively, with $\Gamma$ giving the marks of variables and s the stack of marks, nearest operand first.

* A variable succeeds precisely when marked and s covers p, meaning it is long enough and has 1 at all positions where p has 1.
* For $\lambda x.u$, consume the first mark of s and give it to x. If s is empty, x is unmarked and the stack stays empty. Recurse on u.
* For $f\,v$, succeed immediately if $D(v,\Gamma,[])$ holds. Otherwise compute the bit $a=D(v,\Gamma,p)$ and test $D(f,\Gamma,a::s)$.

All recursive calls inspect strictly smaller syntax. Accept a full-divergence proof only for a **relevant** term with $D(t,\varnothing,[])$, using no assumptions about free variables. Relevance means every lambda in the tested core uses its parameter.

**Soundness.** Increasing marks in the environment or stack, or extending the stack at its far end, preserves success by structural induction. In the lambda case the first added argument replaces a previously unmarked variable by a possibly marked one.

Now substitute v for x in a successful test. If x was marked, require $D(v,\Gamma,p)$. If unmarked, v is arbitrary. The result still succeeds. In the variable case a required stack covers p, so monotonicity suffices. For application use induction on the operand tests first. The computed bit can only increase, unless the operand itself has already succeeded on the empty stack. The lambda case uses fresh variables and weakening.

Suppose a successful test with no variable marks and an empty stack had a strongly normalizing term. Minimize its maximum β-length, then its tree size. Strip the application spine. Any empty-stack success in an operand gives a smaller counterexample. Otherwise a variable head is impossible. A lambda with no operands gives a smaller counterexample in its body. A lambda applied to an operand consumes exactly the mark justified by that operand, so substitution proves success after the head contraction with the remaining stack unchanged. The maximum length strictly fell. This contradicts minimality. By [the non-erasing lemma](34-nonerasing.md) a relevant term with a full β-normal form would have been strongly normalizing.

This shares the strictness principle of [Church Growth 410](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/410-tables.md). Here a function is queried on the actual pending arguments and one additional recursively specified stack. The proof permits free unmarked variables, and does not require assigning a complete application table.

A path before the test uses p for opening an exposed binder, h for a head contraction, s for one bottom-up β pass as in [refine.py](../refine.py), and a dash for the unchanged source. These operations preserve the question of existence of a full normal form, by confluence for the β steps. The search tries at most five operations, discards cores over 180 nodes and tries the guards in the order $1,01,11,111$.

The four guards receive respectively **103, 2, 35 and 1** proofs in this search order. Of those 141 successes, 95 use only opening outer binders or the source unchanged. The other 46 use at least one contraction. This is coverage on this panel, with no claim that these are new decisions after merging other methods.

## Two more full normal forms from one word calculus

Write $D=C_2=\lambda f x.f(f x)$ and let

$$
 A x y=x(\lambda z.y(y z)),\qquad F x=x A x,\qquad G x=x(x A)x .
$$

Row 299 encloses $(\lambda u.u(u\,u))F$ in an unused outer binder. Row 400 encloses $(\lambda u.u\,u)G$ similarly. They expose $\lambda y.r^{[32]}y$ and $\lambda y.r^{[16]}y$ in the probe, respectively, with r a rigid name. Neither needs a literal D. Both normalize. They also have independent evidence in [the transfer ledger](../results/runtime49/transfer.csv).

A word denotes composition, leftmost letter outermost. Write $[w]$ for its term. A single letter denotes itself. Longer words take one fresh argument and apply all their letters from right to left. By direct β-conversion

$$
 A[w]=[wD],\qquad D[w]=[ww].
$$

For example $D A=[AA]$, then $A A A=[AAD]$. Call a word pure if it uses only A and D. A pure word acting on **any** word returns a word, by successively appending D or duplicating. Hence F and G both send pure words to pure words, since each application in their defining equations then has a pure operator.

For row 299,

$$
 F F=(F A) F=[AAD]F=[FFDD]=X,\qquad
 F X=(X A)X=F(F([AAAA]))X .
$$

The final operator is pure. For row 400,

$$
 G A=[ADD]A=[AAAAD],\qquad G G=G(G A)G .
$$

The operator $G(G A)$ is again pure. So **both sources reduce to words over A, D, F and G**.

### Why every word in these four letters normalizes

Let N denote any β-normal neutral, meaning a variable head, no initial lambdas and already normal arguments. Near the end of normalization a different class becomes useful. An R word consists of N and D letters with **an N first**. Each N can be different.

Every R word is normalizable. On a fresh variable, read its letters from the right. Each block of j letters D turns a neutral u into a composition of $2^j$ copies of u. Its normal form for $j>0$ is $\lambda z.u^{[2^j]}z$. The next N consumes this answer as a new argument and gives a neutral again. For a word of length at least two put back the fresh binder. A single N is already done.

An R word applied to another R word, or to A, also gives a normalizable **neutral**. The rightmost D block first duplicates the supplied word by composition. Repeating an R word gives an R word, so the preceding argument handles it. Repeating A a positive m times also normalizes. On a fresh variable r this gives $[rD^m]$ by appending, an R word. A singleton A is itself normal. Now the first N from the right can absorb the normalized argument and the previous readout continues.

Finally act on a fresh variable by any of the four-letter words. Starting from a single N, A appends D and D duplicates. For an R word w, $F[w]=([w]A)[w]$ becomes a neutral, and $G[w]=([w]\,([w]A))[w]$ does too. This preserves the R class throughout. Put back the initial binder for a composite word. Each of the four singleton operators separately normalizes by inspection. At no point do we use η in scoring.

### Bounding both answers

Use the [rows of note 206](206-benchmark49.md), so $G_1(s)=2^{2^s}$ and $G_{i+1}(s)=G_i^{[s]}(2)$, with $G_0(s)=s^2$. Distinguish the rows by their subscripts from the program G above.

For $s\ge16$, a pure word of length at most s acting on a word of length at most s leaves at most $s2^s<G_1(s)$ letters. Starting at 16, the opening for 299 requires two such actions per F on a pure input and one final action. Row 400 needs three for G and one more. Thus the resulting length $L$ is at most $G_1^{[5]}(16)<G_2(16)$.

Measure R by length plus the node counts of its N letters. For measure at most s, readout on a fresh variable and restoration of the binder cost at most $(4s+10)2^s$ nodes. Each neutral payload and each new application or binder is duplicated at most once per D to its left. For R applied to A or to another R of measure at most s, the initial repetition gives a word of measure at most $s2^s+2$ after rewriting a repeated A on its fresh variable. This is below $G_1(s)$. Its readout, including the possible extra binder, fits below $G_1^{[2]}(s)$. The rest of the original R processes one normalized payload, increasing size by at most another factor $(4s+10)2^s$. Allow $G_1^{[3]}(s)$ for the resulting neutral with its letter.

At most three such actions suffice per letter in the four-letter readout. The final binder, the unused binder and quadratic bit cost all fit with slack below $G_1^{[9L+6]}(16)$. This is below $G_2(10L+20)<G_4(16)$ since $L<G_2(16)$ and every row dominates squaring. For Melo, $A(x)=2^{G_x(2)}$ in the notation of 206. Already $G_5(2)=G_4(G_4(2))>G_4(16)$, and $A(2)>5$, so the second call in Melo's computation wins.

## An exact size where the numeral was hidden

The seven hits with $(b,u,v)=(2,1,2)$ are the cases covered in Church Growth [392](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/392-latent.md), [404](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/404-runtime-hits.md) and [407](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/407-relay.md). Rows 393, 1042, 1499, 1613 and 2053 have no full normal form. Rows 393 and 2053 also have the new stack checks. Row 2364 has 150,994,954 output bits by case E in 392. Here is a refinement for **193**, row 2 in 404.

Set $I=\lambda z.z$ and $H x=x I(\lambda y.x(\lambda z.y(y z)))$. Row 193 is the following term.

~~~text
0001000101101010000101100010000111000011100111010
λ_.(λu.u u u) H
~~~

Write $C_n=\lambda f x.f^{[n]}x$. As in 404, $H I=D$ and $H C_n=C_{2n}$ for positive n. Thus

$$
 H H H=H(D(H(D H)))=H P,\qquad
 P=[(H H D)^8]
$$

where the bracketed expression is a word, so the two H letters there mean composition. Indeed $H(D H)$ gives $C_4[H H D]$, since $(D H)I=C_4$. Squaring makes eight blocks. A block acts on positive numeral indices by $n\mapsto 4n^2$. It sends I to $C_4$. Consequently $P I=C_q$ for $q=4^{255}=2^{510}$ and the remaining task is to read back $q$ copies of the word $P\circ D$.

For a neutral x define

$$
 E_k(x)=\lambda v.x^{[k]}v,\qquad
 K_k(x)=x^{[k]}I\ (\lambda y.x^{[k]}(\lambda z.y(y z))).
$$

Both $H(E_k(x))=K_k(x)$ and $H x=K_1(x)$ follow by β. The rightmost D of the first block and the extra D make $E_4(x)$. The first two H letters give $K_4$ then $K_1$. Each of the next seven blocks gives $K_2$ then $K_1$. Each result is neutral.

Track the bit length s of x and the count c of free references to the original variable. The second group of k copies in $K_k$ moves under one more binder, costing an extra $kc$ bits. I costs four bits and $\lambda z.y(y z)$ costs fourteen. The exact update is

$$
 (s,c)\mapsto(2ks+kc+4k+22,\ 2kc).
$$

The sixteen calls above compose to $(Ms+8Mc+B,Mc)$, where $M=2^{25}$ and $B=239674502$. Start with $(2,1)$, repeat q times and restore the two outside binders. The exact score is

$$
 \boxed{4+(2+8q)M^q+B\frac{M^q-1}{M-1}} .
$$

This is below $2^{26q}<2\uparrow\uparrow6$, already beaten by Melo's first call. The term's $M^q$ occurrences of the starting variable also explain why representing a normal form by a composition word can be much more economical than printing it.

## Scope and replay

On this panel the stack proofs, the two word proofs and the seven previous runtime proofs give **144 full divergences and four full normalizers** after deduplication, leaving 1,863 unknown to this pass. Other searches overlap. Neither absence of a match nor timing out is evidence of divergence or a score bound.

~~~sh
python3 -BO runtime_probe49.py > /tmp/probe.csv
cmp /tmp/probe.csv results/runtime49/probe.csv
~~~

The script runs the machine and the proof rule, matches the seven prior sources and the F and G source templates, and checks the affine arithmetic with explicit small BLC trees. The unbounded inductions, prior proofs and size comparisons remain mathematical arguments.
