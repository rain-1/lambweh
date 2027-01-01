# 308. Extending the self-delimiting lambda Busy Beaver

[OEIS A361211](https://oeis.org/A361211) · [Tromp, sections 13–16](https://www.mdpi.com/1099-4300/28/5/494) · [Reference generator](https://github.com/tromp/AIT/blob/master/BB/BBU.lhs) · [Enumerator](../prefix308.cpp) · [Residual checker](../check308.py)

**Computer-assisted result.** The census reproduces the 32 published terms of A361211 and extends the sequence through 38. At 35 bits the best output has **3,638 bits**. A 34-bit lambda term consumes one further data bit. Even the best 33-bit closed term with a two-bit wrapper gives only 1,812. The sequence counts exact lengths, including the data.

[Proposed b-file](../results/prefix308/b361211.txt) · [Six new lines in decimal](../results/prefix308/extension.txt)

## Definition and witnesses

Encode variables with one-based index i as i ones followed by zero, lambdas by 00 and applications by 01, followed by their children in order. Apply the decoded term P to the list of remaining bits. Use full normal-order β reduction under lambdas, count the unshared BLC bits of the normal form and use no η rule. A string scores only if it normalizes and **every proper prefix** fails to normalize. The empty maximum is zero.

Write $D(\epsilon)=\Omega$, where $\Omega=(\lambda x.x x)(\lambda x.x x)$. For a bit b let $D(bw)=\lambda h.h\,B_b\,D(w)$, with $B_0=\lambda a b.a$ and $B_1=\lambda a b.b$. The input $D(w)$ is passed even when w is empty. The plus sign in the listings separates the program and data. It has no cost.

| n | Scoring closed-code strings | Maximum | One maximizing string |
|---:|---:|---:|---|
| 33 | 1,006,413 | 267 | `000100011010000001110011100110110+` |
| 34 | 1,879,103 | 298 | `0000010001101000011001100111000110+` |
| 35 | 3,406,735 | 3,638 | `0100010110101000000111001100110110+0` |
| 36 | 6,378,802 | 327,686 | `000100010110011010100000011100111010+` |
| 37 | 11,647,513 | 38,127,987,424,941 | `0001000101101010000001110011100111010+` |
| 38 | 21,752,139 | $5\cdot 2^{256}+6$ | `00010001101000011001100000011100111010+` |

The counts are for closed source prefixes, as in the reference generator. The proof below also covers the possible effect of out-of-scope indices on the new maxima. The previous values through 32 match the published list. For comparison see [A333479](https://oeis.org/A333479), which scores the closed term itself. Prefixing a closed term with 00 makes it ignore the input, hence $a(n+2)\ge\mathrm{BB}_\lambda(n)$.

### Why the 35th bit matters

In ordinary syntax the 34-bit code is

~~~text
F = λf x.f (x (x f))
P = (λu.u u u) F
~~~

With the extra zero it receives $\lambda h.h\,B_0\,\Omega$. Two different algorithms, explicit substitution and a closure machine, give a normal form of 3,638 bits in 1,199 normal-order β contractions for the decoded application. The result begins with two lambdas and a variable applied to four arguments. [Direct replay](../witness308.py) also feeds all 35 bits to [the literal 232-bit interpreter](https://gist.github.com/tromp/86b3184f852f65bfb814e3ab0987d861). This gives the identical normal form in 21,288 contractions including parsing.

To see why the code alone fails, put $A=F(F F)$, $v=s(s A)$ and $w=v(v(F F))$. Direct head reduction gives

$$
P s\to^* F A s\to^* A v\to^* (F F)w\to^*F(w(w F)).
$$

Under the next binder the head demands w, which demands v, which demands s. With $s=\Omega$ there is no full normal form. All shorter prefixes truncate the decoder.

**A hand calculation of 3,638.** Take $s=D(0)$ and write $K=B_0$, so $s z=z K\Omega$. Now $A K\to^* F(K(F F))$, hence $A K\Omega\to^* F F$. Thus $v\to^* A K\Omega K\Omega\to^* F F K\Omega\to^* K F$ and $w\to^*F$. The result is $F A$.

Write $T(t,z)=t(t z)$ and $L(c)=\lambda x y.c\,(y(y c))$, where c uses x under those two binders. Let B and A in the following formulas denote the full normal forms of $F F$ and $F(F F)$. Direct substitution gives

$$
B=L(T(x,F)),\qquad A=L(T(T(x,B),F)),\qquad
\operatorname{nf}(F A)=L(T(T(T(x,A),B),F)).
$$

Here x costs three and y costs two. Thus $|T(t,z)|=2|t|+4+|z|$ and $|L(c)|=2|c|+14$. The closed blocks F, B and A cost 20, 74 and 398 bits. In the last expression the three T sizes from inside out are 408, 894 and 1,812. The final length is $2\cdot1812+14=3638$. These expressions are redex-free since x heads the nested applications. The witness script compares the entire predicted tree against the interpreter's actual normal form.

## The prefix census

Run the following from the repository root with GNU C++17 and Python 3.11 or later, assertions enabled.

~~~sh
python3 -B witness308.py
bash replay308.sh 38 > pass.txt
python3 -B check308.py < pass.txt > check.txt
diff -u results/prefix308/pass38.txt pass.txt
diff -u results/prefix308/check38.txt check.txt
~~~

[First-pass transcript](../results/prefix308/pass38.txt) · [Final transcript](../results/prefix308/check38.txt)

The first pass transferred 2,076 unresolved roots. The second pass classified 14,465 applications as divergent and 27 as normalizing, including the descendants it had to visit. No cases remained open.

### 1. Covering the strings

For a fixed code length n and d available binders, emit the variable of cost n when $2\le n\le d+1$, every abstraction with body length $n-2$ at depth $d+1$, and every ordered application split of $n-2$ at depth d. At zero depth neither child can be shorter than four bits. Unique parsing and induction on n give one visit per closed code. An independent size recurrence in [blc.py](../blc.py) checks each count.

A complete term encoding is prefix-free. The parser needs every bit before passing control to its continuation. This follows by inspection of [Tromp's continuation decoder, Theorem 2](https://tromp.github.io/cl/LC.pdf), which reads the terminating zero of an index, calls back after parsing a lambda body, and calls back after both children of an application. A truncated parse forces the missing stream; it cannot reach the continuation.

Start each code at the empty data suffix. Mark the unprovided end by a special closed atom. It means Ω at the current length and an unknown finite list ending in Ω at a longer length. Normalize without looking inside that atom.

* A full normal form free of the marker is a hit. It is unchanged by any extension, so longer strings already have a successful proper prefix.
* When the marker is needed as an operator, Ω fails. Revisit **both** one-bit extensions if there is space. Even if there are many copies of the marker the same bit must supply all of them. The program rebuilds the input from the entire new prefix.
* When a marker is required as a whole subresult with no pending arguments, every extension fails. A finite list ending at Ω itself has no full normal form, as each cell exposes its tail under a rigid variable.
* Divergence independent of the marker also excludes all descendants. A resource limit instead sends the whole unresolved subtree to the second pass.

The first-pass ordinary lines give n, closed codes, hits, discarded subtrees, demanded ends, unresolved subtrees, best length so far and witness. Each row partitions the new closed codes plus twice the preceding row's demanded ends. Lines with a question mark record code length, code, data length and data as an integer, preserving leading zeros via the length. No comparison depends on the order in which the codes are visited.

### 2. Justifying the reductions and divergence tests

The explicit evaluator shares immutable nodes during capture-avoiding substitution. Its free-index bound records the minimum number of surrounding binders required, so it can bypass subtrees unaffected by a substitution or lift. A rigid variable costs its zero-based index plus two. It requires the full normal form of every argument. Each application and each unapplied lambda adds two. This recursively charges each copy.

Here are the three finite divergence tests, adapted from [the closed-term census](11-census.md). None treats an unprovided bit as a productive term.

* In a productive template a local variable is allowed, an application requires both children to be productive, and an abstraction requires that its body start with a productive pair applied to one another, possibly with further arguments. Free variables and the marker fail. Productive substitution preserves the test by structural induction. A head application of two productive terms therefore always has another such application at the head after its next contraction. It cannot reach a weak head.
* Record the lambda and next operand before each head contraction. A repeated pair before any older suffix argument has been consumed repeats the computation independently of the suffix. This would give a strictly smaller finite weak-head cost for that same pair. The stack test removes a record if the height before a contraction ever drops below its recorded height. Comparisons are structural.
* If exactly the same full normalization request occurs as a proper child of itself, its finite normal form would have to contain itself as a proper subtree. The intervening readback nodes are lambdas or applications with a rigid head. Equal loose indices in different scopes still have identical behavior as inert variables.

On a retry, internal β contractions also simplify the pending expressions. Confluence preserves full normal forms. For the pair test, internal contractions cannot increase a finite head cost. For a parallel β step, induct on the number of head steps to a lambda or rigid head. A head contraction retained in the parallel step gives a head successor related to the old successor by parallel substitution. A head contraction included in the parallel step saves that step. The base case preserves a lambda or rigid head. Iterating proves the assertion for a finite sweep. When the sweep acts separately on pending arguments the suffix still plays no role in the pair proof. All the steps commute with filling the closed marker. A reached marker with arguments excludes the current input by standardization, even after internal simplifications.

### 3. Discharging residuals

The second pass starts again from each unresolved root, with the **literal** Ω in the input. After a negative decision it considers both children, down to the requested length. It stops descending on a numerical size result. A failure to classify aborts certification.

[normal_size.py](../normal_size.py) uses a separate environment machine. It names opened variables by levels, memoizes weak heads and full readbacks separately, and adds a shared answer's size at each occurrence. Small winning lengths are also checked by its substitution evaluator. For large numeral outputs, [check308.py](../check308.py) takes explicit closed head steps and evaluates positive numeral trees by $C_p C_q=_\beta C_{q^p}$. This follows by composing q-fold iteration p times. A final $C_k$ costs $5k+6$. For example, both $C_2(C_2 C_2) C_2$ and $C_2 C_2 C_2 C_2$ give $C_{65536}$. The divergence shortcut uses $A=\lambda f x.f f(x x)$. For every X, $A A X\to^*A A(X X)$ by two forced steps, with arbitrary later arguments.

The remaining negative decisions use [nf_flow.py](../nf_flow.py). It builds finite overestimates of the lambda closures and normalizable neutrals available at evaluation sites, and of the sites that can have full normal forms. A site consists of a code location, abstract environment and bounded call history. Each lambda contributes a closure. A variable can return everything stored at its binding address. At an application, a possible lambda requires the operand's results at the parameter address and the body's results at the application. A normalizable neutral operator requires a normalizable operand to produce a normalizable neutral. At full readback a lambda must allow its body with a fresh neutral. These implications are checked on the actual finite sets before accepting absence of the root. Simultaneous induction on finite evaluation and readback derivations shows that all real successes must be included. Merging addresses only adds possibilities. The argument and implementation details are in [note 11](11-census.md#following-just-the-neutral-arguments-that-matter).

### 4. Extra terminal cases

For arithmetic the checker also allows closed β contractions outside binders to expose a pure numeral tree. A positive numeral applied to Ω has no full normal form since under its remaining lambda the head demands Ω. With two unused initial binders the input erases one and the other adds two bits to the closed body's normal form.

The [weight argument of note 1](01-five-divergers.md) handles four difficult 37-bit codes and a 38-bit relative. Give variables weight zero, a lambda one plus its body's weight and an application the maximum of zero and its two child weights minus one. Check that every path from the body of a binder to its bound occurrence has more applications than lambdas. In a closed head redex this guarantees that each substituted copy of the operand contributes at most its old weight minus one. The zero floors in the maxima are unchanged. The other paths retain their bounds, and all binding paths inside a closed operand persist. Thus the closed head weight never increases and the path condition persists. At weight zero a lambda is impossible, so the head reduction continues forever regardless of the data.

The final two data-dependent cases require the [composition argument in note 309](309-data.md). The checker recognizes the exact two inputs, constructs the words and verifies the finite hypotheses. The induction is handwritten.

## What if the interpreter sees a free index?

The reference generator uses closed terms. The literal universal machine in [Tromp, §4.1](https://tromp.github.io/cl/LC.pdf) supplies the empty environment Ω. An out-of-scope index then denotes an unsolvable projection of Ω. An unused one can be discarded. Here is why these extra encodings cannot improve the new records.

Represent each such occurrence by a closed placeholder of cost two, the cheapest possible variable. Its interpretation has no weak head. Call a change an improvement if it preserves every existing full normal form in every closing context. β conversion is an improvement by confluence. Replacing a placeholder by any term in scope is also one, since a successful normal-order calculation never demands it, and every copy is erased. This argument also allows replacing a whole term with an unsolvable head. Improvements compose and can be made in subexpressions.

**Lemma.** A tree with placeholders either has an unsolvable head or admits an improvement to a closed term of no greater cost.

Induct on the cost. A leading lambda allows replacement of all placeholders by the nearest bound variable. A placeholder head is unsolvable. Otherwise the spine is $(\lambda x.P) A B_1\cdots B_k$. Apply the induction hypothesis to A.

* If A improves to a closed term, move all trailing B arguments inside the outer lambda, leaving A outside. Before replacing placeholders this regrouping is β-equivalent because x is fresh for the B arguments. Every placeholder in the enlarged body can now be replaced by its nearest bound variable at cost two. The applications cost exactly as much as before.
* If A has unsolvable head, contract the first redex using a placeholder for A. This is safe because no normalizing context could demand an occurrence of A. Each occurrence of x previously cost at least two, hence substitution does not increase the body cost. The removed binder and application strictly reduce total cost. Apply induction again.

For any successful raw input, keep its data suffix and improve the decoded head to closed syntax. Some shorter data prefix might now succeed. Take the shortest successful prefix. Its answer is the same, since the finite normal form obtained with Ω at the end persists under every extension. Thus each raw score at length n is bounded by the largest closed-code score **through** n. At every new index claimed here the closed-code maximum is a new record, so this is also an exact-length upper bound. This last step would need extra work at a downward jump.

## Limitations

This is a computer-assisted argument with an explicit finite case split. It has no Lean certificate and makes no claim to historical priority. The maxima concern full unshared normal-form lengths, not numeral indices or evaluation times. No OEIS entry has been edited.
