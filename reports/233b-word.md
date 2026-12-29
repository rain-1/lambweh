# A higher-order word hiding behind two doublings

*Lambweh note 233b · [Automatic classifier](../word233.py) · [47-bit panel](../results/round219/remaining47.csv)*

**Row 172 has a full β-normal form.** Use ordinary β without η. Write juxtaposition for left-associated application with fresh binders.

    01000101101010000101100000011100001110011101010
    (λu.u u u) F
    F = λa.a H a
    H = λb c.b (λd.c (c d))

Write $D(x)=λz.x(x z)$ and $E(x)=λz.x D(z)$. Thus $H x→E(x)$. The opening is short.

    F F F → F H F F → H H H F F → H D(H) F F
          → D(H) D(F) F → H (H D(F)) F
          → H D(F) D(F) → D(F) D(D(F)) → F (F D(D(F))).

## Letters that preserve normalization

A word is a finite composition of D, E and letters $R_r(x)=r x$ for rigid free names r. The empty word acts as the identity. A neutral normal form is a variable followed by normal arguments.

For every word W and any term n with a neutral normal form:

1. W(n) has a normal form.
2. Applied to $D^{[m]}(b)$ for any m at least zero and any b with a neutral normal form, W(n) has a neutral normal form.

A small observation is useful. If t applied to a fresh name normalizes then t normalizes. Indeed head evaluation must expose a lambda or a variable head. The variable case retains all existing arguments. In the lambda case the resulting body is simply opened with the fresh name, so one may rebind it. This uses no η-contraction.

For neutral b, $D^{[m]}(b)$ normalizes by applying it to a fresh name. The result reduces to $2^m$ iterations of b on that name, a neutral after normalizing the copies of b. This proves both properties for the empty word. Now induct on word length. With inner result v, the letter D applies v twice. The first call gives a neutral answer by property 2, which qualifies as the second input with m equal to zero. The letter E calls v with m increased by one. In both cases the fresh-name observation supplies property 1. The letter $R_r$ gives a neutral head directly, with normalizable operands by property 1 and the observation about powers of D.

## Two semantic types

Let U contain operators u with a single word W such that $u x$ reduces to W(x) for a fresh name x, with x absent from the letters. This equation survives arbitrary capture-free substitution for x. All terms here may be open. In particular every rigid name r belongs to U via its letter $R_r$. Each U term normalizes by the preceding lemma and the fresh-name observation.

All letters preserve U. Given u with word W:

    D(u) x → W(W(x))
    E(u) x → W(D(x))
    Rᵣ(u) x = r u x

The last line requires care. Enlarge the rigid letters to $R_n(x)=n x$ for any n with a neutral normal form. Both normalization properties above still hold verbatim. Now $r u$ has a neutral normal form because u normalizes, so the last line uses its own rigid letter. This also proves preservation for every enlarged letter. There is no circular definition here. Neutral normalizability is an independent property of syntax. Consequently U applied to U gives U.

Define V by $v u∈U$ for every $u∈U$. We have $U⊆V$, and every V term normalizes by applying it to a fresh variable. Each letter preserves V as well. Doubling a map U to U preserves that property. E precomposes with D on U. For $R_n(v)$ use that v normalizes and hence $n v$ has a neutral normal form. Thus U applied to V gives V.

Finally $H∈U$ by E. For either type X equal to U or V, if $a∈X$ then $a H∈U$, so $F a→(a H)a∈X$. In particular $F∈V$. Hence $D(D(F))∈V$, and applying F twice preserves V, proving the result.

## Check

Run `python3 -B word233.py`. It checks the identities on open syntax, the reduction from the original bits and the type calculation. It infers U for a rigid variable or H, V for F, and propagates the rules above through syntax. It also tries up to 31 head contractions or openings of leading lambdas. The soundness proof is handwritten. The type alone gives no numerical bound on the number of unshared output bits.

## Size audit

**The output is smaller than the 47-bit champion.** Use the [rows of note 206](206-benchmark49.md). Thus $B_1(m)=2^{2^{m^2}}$ and $B_{i+1}(m)=B_i^{[m^2]}(2)$. We give a deliberately loose bound in unshared syntax. Say an operator in U has budget m, at least 16, if its witnessing word has length at most m and every neutral letter carries a normal payload of at most m tree nodes.

Such an operator normalizes to at most $B_1(m)-2m$ nodes. Here is a detailed estimate. Substitute a fresh name x into its word and use the fresh-name observation. Recovering an operator from its answer on a fresh variable costs at most one extra binder. Put $A=2^{4m}$. For a suffix of length l, bound both the normal size of its action on x and the size of that result applied to $D^{[k]}(b)$ for neutral b and $k+l≤m$. In the second estimate divide by $|b|+1$, with sizes measured after normalization. A common bound is

$$
 A^{2^{l+1}-1}.
$$

At zero use $|D^{[k]}(b)|≤2^k(|b|+3)+2$ by opening one binder. With previous bound c, a doubling calls the preceding action twice, giving at most $c(c+1)$ after division. E only increases k by one. For a rigid letter, append the preceding normalized value and the doubled input to the neutral payload. The resulting ratio is at most $m+c+2^{m+2}+5$. Recovering an unapplied answer costs at most twice the ratio bound plus one, by taking a fresh variable for b and k zero. All fit under $A c^2$. The claimed budget follows by $4m(2^{m+1}-1) < 2^{m^2-1}$.

One letter applied to a U value costs at most $B_1(m)$ in the new word budget. D duplicates the word, E appends one D, and a rigid letter makes one new rigid letter carrying the normalized application. Therefore applying a whole word of budget m to a U input of that budget costs at most $B_1^{[m]}(m)≤B_2(m)$, counting m preliminary calls from two to reach m. Applying F to a U value costs at most two $B_2$ calls, first for $u H$ and then for $(u H)u$.

Write $g=D(D(F))$. On U it makes four F calls. Thus $g H$ has word length at most $s=B_2^{[8]}(16)$. Its word contains only D and E because H starts with E and F preserves this restriction on U. Therefore $F g$ reduces to a D,E word of length at most s acting on g. A length-l word of D,E acting on a map, when applied to an input, makes at most $2^l$ calls to the map and at most $2^l-1$ extra doublings of inputs, by the two defining equations. Each extra doubling of a U input costs at most one $B_2$ call. So $F g$ on U costs at most $9·2^s$ calls to $B_2$.

Put $t=B_3^{[2]}(16)$. Since $B_3(16)>9·2^s+16$, the operator $(F g)H$ has a D,E word of length below t. The program thus acts on a fresh variable by a length-at-most-t word on the map $F g$, starting with a U value of budget 16. The number of $B_2$ calls is at most

$$
 2^t(9·2^s+1) < B_3(t).
$$

With preliminary calls from two to reach 16 and two more calls for final normalization and encoding, this fits below $B_3^{[2]}(t)=B_3^{[4]}(16)$. Indeed one final call covers the U normal form plus a binder and another covers the quadratic conversion from tree nodes to BLC bits. This is below $B_4^{[2]}(2)$ because $B_4(2)>16$. Note 206 puts that bound strictly below the 47-bit winner. No exact output size is asserted.
