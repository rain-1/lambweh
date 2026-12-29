# An argument may arrive with more arguments

*Lambweh note 246 · [Symbolic checker](../relay246.py) · [Sources](../results/round219/hits247.csv)*

**Rows 392 and 393 both reach a lambda and both lack a full β-normal form.** Use β without η. Write $K(x)=λz.x$ with a fresh binder. Both sources are $(λu.u\,u)F$ with $F x=x\,G(x)$. The difference is in the two-argument layer.

    392    G(a) b c = a (b (a K(c) b))
    393    G(a) b c = a (b (b (a K(c))))

Normalization of u v need not imply normalization of u. Instead we keep the operands existentially quantified.

## A calculus of obligations

Use open terms with rigid free names. For a normalizable expression e let N(e) count syntax nodes in its full normal form. Write e **requires** q if for every finite list S of terms, whenever e S normalizes, there is some finite list R such that q R normalizes and

$$
 N(q\,R)<N(e\,S).
$$

Lists are applied as separate trailing operands. The weak version allows equality. Lists can be empty, and R may depend on S. Either version composes with the other, with strictness if either link is strict. An exact β-reduction preserves the normal form in every application context.

* T consists of terms t such that if t is given any list of operands, the resulting expression requires each of those operands. A variable qualifies because every operand occurs as a proper subtree. T is closed under application to arbitrary terms.
* A consists of operators a such that for every x, a x belongs to T and requires F x. An applied A therefore behaves like a T with one additional obligation.

These are definitions in terms of normal forms. They make no assumption that a member normalizes. We use the same definitions in contexts extended by fresh names, so all universal statements about operands allow such names.

## How to check a table entry

For each candidate e, test e x with x opaque. The goal is membership in T and a strict requirement for F x. Perform head steps, stopping at one of the following.

1. At a T head, each explicit operand is strictly required. At an A head with at least one operand, use F applied to its first operand and all remaining operands instead. Either case already gives T. Search these children for a weak path to the target.
2. On a weak path the target itself with any extra operands suffices. For F x it also suffices that the first operand head-reduces exactly to x. Otherwise descend again through known T or A heads.
3. At a lambda open it on a new **arbitrary** operand y. For a weak requirement, check the body for the same weak requirement. For the simultaneous T and strict goal, check that the body is T and strictly requires both y and the goal.

The third rule handles a nonempty suffix by consuming its first operand. With no suffix, use a fresh rigid variable for y. Opening an actual lambda removes one node from its normal form, so the estimate remains valid. The check for y is needed because the first operand is itself covered by the definition of T. The checker uses fresh negative integers for arbitrary operands. It cannot treat them as T or inspect their syntax.

There is a useful distinction here. A child y with a trailing operand w witnesses a weak path to y, even when w might erase a subexpression of y. The required normal form is that of y w. This is precisely where a stronger demand for y alone would fail in 392.

## The synthesized table

Put $D(a)=G(G(a))$. The checker tries to prove $D(a)b∈A$ for each of four input pairs. For both rows it obtains

| a | b in T | b in A |
|---|---|---|
| F | A | A |
| any A | A | A |

Here is a derivation explaining the successful searches. In both programs $F K(x)→x$. For $a=F$ or $a∈A$, and arbitrary x, $a K(x)$ weakly requires x. For an A this follows by requiring $F K(x)$. Also $a r$ belongs to T and requires each operand of r whenever r is a T applied to those operands. For F use $F r→r G(r)$. For an A use the requirement for F r.

For clarity write $C=G(a)$. Prove $D(a)b\,x∈T$ requiring F x. In 392 this term reduces to C s with $s=b(C K(x)b)$. In 393 use $s=b(b(C K(x)))$. In both cases s belongs to T and requires F x.

* In 392, $C K(x)b→a x$. For b in T we require this term directly, which either is F x or requires it. For b in A we require $F(C K(x)b)$, which exposes $a x$ with a suffix.
* In 393 let $q=C K(x)$. Then $q→K(a x)$. For b in T we require q via the two calls. Whatever the suffix of q, its normal form must contain the result of a x on some suffix, possibly empty. For b in A first require $F(b q)$, which exposes b q with a suffix. This requires F q, reducing to a x.

Finally C s on an arbitrary y reduces to a r, where r is $s(a K(y)s)$ in 392 and $s(s(a K(y)))$ in 393. Thus a r is in T, requires F x through s and requires y through $a K(y)$. The lambda rule proves the desired result for C s. In the case $a=F$, $a x$ and F x above are identical, so a weak path suffices there. Strictness has already been supplied by b.

## Bootstrapping and renewal

The source reaches $G(F)D(F)$. On a fresh rigid z its body reduces in 392 to $F(D(F)(z D(F)))$ and in 393 to $F(D(F)(D(F) z))$. The table makes each expression F applied to an A. No arbitrary argument was supplied to reach these initial bodies.

Now suppose $F a$ has a normal form on **some** suffix with $a∈A$. It reduces to $a G(a)$ on that suffix, strictly requiring $F G(a)$ on some suffix. This last call exposes $G(a)D(a)$, a lambda. Let z be its first supplied operand, or a fresh name if the suffix is empty. The resulting body is

    392    a (D(a) (a K(z) D(a)))
    393    a (D(a) (D(a) (a K(z))))

The argument of a belongs to A in both lines, because $a K(z)$ belongs to T even for arbitrary z. Hence we strictly require another F applied to an A, contradicting minimality of the original normal-form size. If there was no operand, opening the lambda only decreased that size further.

## Reproduction and limits

Run `python3 -B relay246.py`. The question, the two types and the double layer are supplied. The program extracts G, computes the successful entries by symbolic reduction, and checks the initial and recurring calls with the inferred table. It treats the initial fresh name as T and the recurring argument as opaque. Neither rule was inferred by sampling concrete numerals. Rows 391 and 394 do not pass this test. [394 has a separate proof](246b-product.md). The calculus has a handwritten soundness argument. The bounded search is incomplete.

## The tail is arbitrary

The larger panels suggest a stronger theorem. There are **14** hits across four widths, with seven distinct F operators. The two 48-bit hits replace the innermost application to b in 392 by application to I, or omit it entirely. At 49 and 50 bits we also see arguments K(c), K(I) and K(b).

In fact fix any positive m and any finite list W of terms built in the scope of a,b,c, even terms with their own redexes. Then the same theorem holds for

$$
 G(a)b c = a\left(b^{[m]}(a\,K(c)\,W(a,b,c))\right).
$$

Here W denotes separate operands, possibly none. The outer application of a still takes exactly one argument. To see the generalization, $C K(x)$ reduces to $K(a x)$ regardless of W since the first K(x) discards everything inside it. Thus $C K(x)$ with any suffix weakly requires a x. The term $s=b^{[m]}(C K(x)\,W)$ is T and requires F x. Indeed for any t, b t belongs to T and requires t weakly or strictly, since an A requires F t which itself exposes t with a suffix. The final body now uses $r=s^{[m]}(a K(y)\,W')$, which retains the demands for both F x and y. This proves all four entries.

For the initial call the argument of F becomes $D(F)^{[m]}(z\,W)$ with z rigid. Iterating the table gives A. In the recurring call the argument of a is $D(a)^{[m]}(a K(z)\,W')$ and again has type A. Capture-free substitutions in W merely change operands already covered by the quantifiers. Thus the proof handles every such finite list. The checker now recognizes the displayed syntax directly, with no bound on m or list length in the theorem. It also retains the original bounded table search and runs it separately on 392 and 393. The initial transfer counts were obtained with the symbolic search alone.
