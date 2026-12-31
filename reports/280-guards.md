# 280. Two exposed copies force an endless return

**103 more closed programs have no full β-normal form.** For 31 of these, call by name never even reaches a lambda. The other 72 expose one and then fail under full normalization. The [ledger](../results/guards280.csv) gives every BLC string and the [prover](../guard280.py) replays the finite parts of the argument.

The [Church Growth argument](https://github.com/rain-1/church-growth/blob/95e02a19f3485f1f8fa4e208ff9e6db8e3e297dd/reports/633-fixed.md) followed a forced application into a family of powers that renews itself. The [countdown](https://github.com/rain-1/church-growth/blob/95e02a19f3485f1f8fa4e208ff9e6db8e3e297dd/reports/635-square.md) showed why identifying every large exponent could give a wrong answer. Here **no** member of the [5,255-source archive](../results/paper270/holdouts.csv) even contains a literal Church numeral of index two or more, as expected from [note 269](269-literals.md). What transfers is the idea of proving a return to a whole family while allowing the intervening computation to change. In this application we can prove exactly which distinctions in multiplicity matter. The second ingredient is the [composition word](262-words.md) from the closed-term project.

## One example of each outcome

Use left-associative application, β alone, weak head by call by name and full normal order including under binders. Write $[a\,b\,c]$ for $\lambda t.a(b(c\,t))$. The 48-bit row numbers are those of the archive.

~~~text
375   010001011010001000011001100000011100111100111010
      (λf.f f I) H      I = λt.t
      H x = x (x B(x))     B(x) y t = y (x (y t))

656   010001100110100001100000011100111100111100111010
      (λf.f (f f)) H
      H x = x B(x)         B(x) y t = y (x (x (y t)))
~~~

In each calculation let $A=B(H)$ and $C=B(A)$, with H local to the row. For 375,

$$
H\,H\,I\to H(H\,A)\,I,\qquad
H\,A\to A(A\,C)\to^* [C\,H\,C\,H\,C\,H\,C].
$$

Indeed $A\,C\to [C\,H\,C]$ and $A\,v\to [v\,H\,v]$. The call to H now has three exposed H letters in its argument and **one spare operand**, I. It never reaches a lambda.

For 656 the first step yields $H(H\,H)$. Here $H\,H\to H\,A\to A\,C\to [C\,H\,H\,C]$. Two exposed letters already prevent full normalization. This time there is no spare operand. The original source reaches a lambda after seven call-by-name contractions. The distinction between these conclusions drives the second half of the proof.

## A word machine with one distinguished letter

Fix $s\ge1$ and any finite string P on x,y containing both and ending in y. Write $P(a,b)t$ for the nested application to t, reading P from outermost to innermost and replacing x by a and y by b. Define

$$
 B(a)=\lambda y\,t.P(a,y)t,\qquad H=\lambda x.x^{[s]}B(x).
$$

Superscript brackets mean iteration. A word consists of H letters and letters $B(u)$ with u itself a word of finite construction. The empty word denotes I and a singleton denotes its letter. Concatenation means composition. Evaluating $w\,v$ starts with register v and scans the letters of w from right to left. The two β identities are

$$
 B(u)\,v\to \lambda t.P(u,v)t\to^* [P(u,v)],
 \qquad H\,v\to v^{[s]}B(v).
$$

The first rule concatenates copies of the words u and v in the specified order. It may delete empty identity blocks. This flattening contracts applications of composite lambdas under the binder. For a surviving singleton $a=\lambda r.M$, the expression $\lambda t.a\,t$ reduces by β to a renaming of a, so no η law is needed. The second rule starts another scan, with register initially the single letter $B(v)$.

Let $k(w)$ count top-level H letters only. Say w is trapped if either

* $k(w)\ge2$, or
* $k(w)=1$ and some letter $B(u)$ **after** the H has $k(u)>0$.

**Theorem.** For every trapped w, $H\,w$ has no full normal form.

Expand $H\,w$ and focus on the innermost copy $w\,B(w)$. Scan its suffix of B letters up to the rightmost H. The resulting register z still ends in $B(w)$, because P ends in y. If z contains an H, it is trapped. This always happens in the second case above since every B letter inserts its payload and preserves the previous register. We have reached a new $H\,z$.

Otherwise z consists entirely of B letters and $k(w)\ge2$. Expand $H\,z$. Scanning z on $B(z)$ starts by processing its last letter $B(w)$, which inserts at least two H letters. The rest of z, any further copies of z and any B letters until the next H of w preserve them. Thus this earlier H also receives a trapped argument.

Both routes spend at least the first contraction and expose another instance in finitely many steps. Repeating gives an infinite β reduction. Every binder in this word language uses its argument. By [nonerasure](34-nonerasing.md#the-permission-to-look-anywhere), weak and strong normalization coincide there. This also proves failure inside arbitrary nonerasing contexts. In brief, a strongly normalizing head contractum has a strongly normalizing expansion when the variable occurs. Each internal step before the head contraction induces at least one step after it, including steps in the argument. Induct on the maximum length from the contractum, then backwards along the finite normal-order evaluation of a putative normalizing term.

## When must the head evaluator follow the return?

Track a pair $(d,g)$ for each word w. If $w\,v$ is supplied with $b\ge d$ additional operands, exposing a lambda requires exposing v with at least $b+g$ operands. Those operands may be new expressions. Only their number matters.

* For H use $(0,1)$, since $H\,v\to v(v^{[s-1]}B(v))$. For I use $(0,0)$.
* If P begins in y use $(1,0)$ for every $B(u)$. Indeed $B(u)\,v\,a\to^* v(\cdots a)$.
* Alternatively take $s=1$ and P equal to xy or xyy. Then use $(1+d(u),g(u))$ for $B(u)$. With $j=1$ or 2 respectively, $B(u)\,v\,a\to^* u(v^{[j]}a)$. The $b-1$ remaining operands pay for u. This forces $v^{[j]}a$ with at least $b-1+g(u)$ operands, hence v with at least $b+g(u)$.

For concatenation $L R$ set $g=g(L)+g(R)$ and $d=\max(d(L),d(R)-g(L))$. This follows by applying the demand rule first to L and then to R. All numbers are lower bounds on available operands or sufficient thresholds.

We use the cost of reaching a lambda by call by name. A finite cost cannot increase under compatible β reduction. Use one parallel β step, allowing simultaneous contractions inside the body and operand of a contracted redex. Parallel reduction is compatible with substitution by induction on its derivation. Induct on the original finite cost. A lambda stays a lambda. Otherwise match the first head step or skip it if already contracted. In either case the resulting expression is a parallel reduct of the original first head successor by substitution compatibility, so induction applies. Iterate for any finite reduction. Demanding a prefix also cannot increase cost. Hence after the first forced contraction of $H\,w$, passing to a demanded call yields **strictly** smaller finite cost.

**If P starts in y**, one spare operand for $H\,w$ suffices for weak-head divergence on every trapped w. Every word has threshold at most one. Every pending scan preserves at least that one operand. Both returns in the preceding theorem are therefore demanded with the same guarantee. A finite cost would descend forever.

**For xy or xyy with $s=1$**, the sufficient number of spare operands is $d(w)$. The key is to pay for each newly stored payload. Here are the details.

For a block S consisting entirely of B letters with $d(S)\le c$, its scan on a register v returns a word r with

$$
 d(r)\le\max(0,c-1,d(v)-g(S)).
$$

For one letter $B(u)$ the word is $u\,v^j$ in composition notation, so its threshold is at most $\max(d(u),d(v)-g(u))$ and $d(u)\le c-1$. For a concatenation apply the bound to the right block with c increased by the gain of the left block, then apply it to the left block. This proves the estimate including the empty block.

Write $w=L\,H\,S$ at its last H, and suppose $b\ge d(w)$. That H has at least $b'=b+g(L)$ spare operands. Since $d(S)\le b'+1$, scanning S on $B(w)$ gives

$$
 d(z)\le\max(b',1+b-g(S))\le b'.
$$

Indeed either L contains another H or S contains a payload with an H, so $g(L)+g(S)\ge1$. This pays for the first return.

In the second route z consists of B letters and ends in $B(w)$, giving $g(z)\ge g(w)\ge2$. Here $b'\ge1$ because L contains another H. The scan of z on $B(z)$ gives threshold at most $\max(0,b'-1,1+d(z)-g(z))\le b'-1$. Write $L=L'\,H\,T$ at its last H and $b''=b+g(L')$. Now $b'-1=b''+g(T)$, and $d(T)\le b''+1$. The same scan bound through T gives threshold at most $b''$, precisely what the earlier H can afford. All scans are demanded by the pair rules. Again an assumed finite head cost strictly descends.

## Discovery and checks

The [replay](../guard280.py) tries every matching H in the source and after up to eight closed head contractions. Up to four additional passes contract redexes outside lambdas while preserving the chosen H. These reductions can erase terms, so the proofs concern the resulting term. Confluence for full normalization and the head-cost lemma transfer the conclusions back.

For full failure the prover strips initial lambdas, checks **all** remaining binders for nonerasure and tries both orders of visiting application children. It represents other lambdas by closures until applied, stops on free variables and accepts only a trap in the pure word alphabet. For head failure it leaves the initial lambdas in place and requires enough operands throughout. In particular before seeking a trap in an inner copy of $v^{[s]}B(v)$ it checks the threshold of the **outermost** v. Crediting its gain too early would misclassify rows 48.966, 48.1112 and 50.2692, which expose lambdas in 11, 9 and 11 steps. The [tests](../test_guard280.py) include these controls.

| Bits | Open before | Literal H in source | Reach λ, no full form | No weak head | Open after |
|---|---:|---:|---:|---:|---:|
| 44–47 | 10 | 0 | 0 | 0 | 10 |
| 48 | 888 | 47 | 26 | 4 | 858 |
| 49 | 489 | 7 | 0 | 0 | 489 |
| 50 | 3,868 | 120 | 46 | 27 | 3,795 |
| Total | 5,255 | 174 | 72 | 31 | 5,152 |

All 103 witnesses enter at the two-copy condition. The one-copy condition closes the induction. Thirty of the 50-bit successes are padded 48-bit copies, giving **73 unpadded decisions**. Of the remaining programs, 3,083 already expose a lambda and 2,069 still have open head status. These counts update the [paper archive](../results/paper270/sizes.csv) at revision ff068f9 without changing that snapshot. There is no change to the champions.

Run from the root with Python 3.

~~~sh
python3 -B guard280.py
python3 -B -m unittest -v test_guard280
~~~

The first command compares the regenerated ledger and [remaining holdouts](../results/remaining280.csv) byte for byte. Add **--write** to regenerate both files. The work column counts internal search charges on the successful traversal. A single charge can cover several β steps. The default [interpreter](../blc.py) confirms all 72 positive weak heads. Of the other 31 it stops at its size limit on 22 and its step limit on nine. No limit is used as evidence of divergence. The checks include direct substitutions for both equations over patterns of lengths two through five. The inductions are handwritten and the bounded discovery procedure is incomplete.
