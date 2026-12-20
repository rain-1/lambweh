# A 45-bit program with a 53-digit output size

*Lambweh note 122 · Row 8 of the [45-bit input file](../results/arguments/remaining45.csv)*

**The term has a full β-normal form.** Its unshared syntax tree has

    951854000723426657953914705550466964230 nodes

and its BLC encoding occupies

    18331020384079670248402935914632398705719086831056733 bits.

Here a node is one variable occurrence, application or lambda. BLC uses two bits per application and binder, and $i+2$ bits for a zero-based de Bruijn index $i$. We do not use η. There is no claim of maximality.

## The payoff from moving a calculation

The input `010001101000010110000000011001111001111011010` is $(\lambda x.xx)F$ with

    F x     = x G x
    G x y z = z (x (x y)).

The [general prover](../return_bounds.py) hoists $x(x y)$ out of the last binder. The closure waiting for $z$ stores just one computed value. The exact evaluator now finishes with **286 entries including the neutral, and 4,481 distinct application pairs**. It evaluates both children, interns partial closures and quotes all arguments of a neutral, as in [note 100](100-call-table.md). Only a finite completed derivation proves normalization. That success prompted the following independent count.

## A machine on words

Write $C(t)=\lambda z.z\,t$ and $U(t)=G t$. Every value we need can be represented as a word of these unary constructors ending in $G$ or a neutral spine $N$. Put $P=G G$. The equations are

    G · y       = U(y)
    C(x) · y    = y · x
    U(x) · y    = C(x · (x · y))
    N · y       = a neutral with y quoted as its last argument.

The dot asks for the result of an application. Every line follows by β-reduction. The particular input reaches a short word. With $T=G P$, we have

$$
 F F\to^*F G F\to^*G G G F\to^*F T
 \to^*T G T\to^*T(P(P G))\to^*C(P^4 G).
$$

Since $P y\to^* C(U(U(y)))$, the initial word is $C(CUU)^4 G$, read outside in. The empty constructor string denotes $G$ unless it ends with an explicit $N$.

There are two mutually recursive operations. Apply words with the four equations above. Quote $G$ literally and a neutral by its stored size. Quote $C(x)$ by introducing a binder whose body is the fresh variable applied to the quotation of $x$. Quote $U(x)$ by supplying a fresh variable and quoting the result under the new binder. In a finite derivation, induction on the calls proves that every application result represents a reduct and every quotation counts a normal form. No blanket termination conjecture about all words is needed.

## Why forgetting the indices almost works

The same word can occur with a different neutral payload each time. Memoizing its size alone would be incorrect. The payload may also move under many binders. Instead treat the two possible neutral leaves of a pair of words as slots $A,B$. The word returned by application depends only on the constructor strings. Its neutral payload, if present, has a six-integer summary $(c,d,l,r,p,q)$.

For payload $A$ write $n_A$ for its node count, $s_A$ for its BLC size, and $f_A$ for the number of free occurrences relative to its insertion point. Then the result has

$$
\begin{aligned}
 n &= c+l n_A+r n_B,\\
 s &= d+l s_A+r s_B+p f_A+q f_B,\\
 f &= l f_A+r f_B .
\end{aligned}
$$

The last two coefficients total how far the copies of each slot have been moved. A binder increases the de Bruijn index of each free occurrence by one and costs precisely one extra bit per such occurrence. Internal bound occurrences are unchanged.

Composition is substitution of these three equations. For example, if the left and right input summaries have respective left-slot coefficients $(l_1,p_1)$ and $(l_2,p_2)$, the new left multiplicity is $l l_1+r l_2$ and the new lift total is $l p_1+r p_2+p l_1+q l_2$. This is `Weight.fill` in the [independent implementation](../swap_size.py).

A neutral application adds one node and two bits to its two children. Quoting $C(x)$ adds three nodes and six bits, and shifts the free occurrences of $x$ once. For $U(x)$ temporarily put the fresh variable in slot $B$. After quoting the body its $r$ copies contribute $r$ nodes and $2r+q$ bits. Bind them, add one node and two bits for the lambda, and increase the left slot's lift coefficient by $l$. The right slot disappears. This proves the summary law including binders.

## Reproduction

    python3 swap_size.py
    python3 -m unittest test_return_bounds.ReturnTests.test_size

| $n$ in $C(P^n G)$ | Nodes | Bits |
|---:|---:|---:|
| 0 | 13 | 31 |
| 1 | 92 | 373 |
| 2 | 45,746 | 206,633 |
| 3 | 1,537,803,031,088 | 60,816,528,901,177 |
| 4 | 39 digits | 53 digits |

The five calculations together use 4,000 word application entries and 176 quotation entries. A separate normal-order traversal with no result caching checks all occurrences for $n=0,1,2$. The last two rows rely on symbolic counting. The source-to-word reduction is a mathematical argument and the general evaluator checks existence independently of the size program.
