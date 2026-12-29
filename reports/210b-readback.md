# Counting a neutral twice

*Lambweh note 210b · [Replay](../runtime_readback49.py) · [39 inputs and prices](../results/runtime49/readback.csv) · [Earlier weighting method](188-weighted.md)*

A normalizer can forget the contents of a rigid variable spine once its operands normalize. Computing its **size** seems to require all that information again. Two linear coefficients suffice for each occurrence of such a spine in a closure. The second coefficient pays for de Bruijn indices when passing under binders.

Use full β-normalization without η and count bits of the unshared BLC output. The sample consists of 39 sources from the [2,011-row panel](210-iterate49.md) identified as normalizing by Limb's BDem method. The input list comes from that search. The price computation reads only the terms. The new method gives **20 independent exact prices**, and the older weighted evaluator adds one. Six prices obtained by both agree. For 18 terms these computations give no exact price.

## A tiny circuit for a very long answer

The largest of these 21 results is row 179.

~~~text
0001000101101010000101100010000111000011100111010
λv.(λu.u u u) (λx.x I (λy.x (λz.y (y z))))
~~~

Here $I=\lambda z.z$. There is an almost-formed Church two inside. Its two binders are separated by an application of $x$. Even the leading binder unused in the computation adds two bits to the measured result.

Writing $N$ for the answer in bits, a circuit of 3,024 integer constants, additions and multiplications gives its exact value. In particular

$$
 8.379\cdot10^{154} < \log_2 N < 8.382\cdot10^{154}.
$$

Row 179 is also original row 193 in [note 208](208-runtime49.md), which derives a closed formula by a different argument. The checker compares that formula with the circuit modulo $10^{40}$, $1{,}000{,}000{,}007$, $1{,}000{,}000{,}009$ and $2^{127}-1$. The last forty digits of the output length are `0796093880372949871580787827588224066698`. These comparisons test consistency. The two derivations provide the mathematical justification.

Five results use arithmetic circuits. The abbreviated intervals below follow by rounding outwards from the integer columns in the ledger. The remaining sixteen prices are in decimal, each less than $2^{5000}$. Row 583 has just 19 bits.

| Panel row | Lower bound on $\log_2 N$ | Upper bound on $\log_2 N$ | Circuit nodes |
|---:|---:|---:|---:|
| 179 | $8.379\cdot10^{154}$ | $8.382\cdot10^{154}$ | 3,024 |
| 289 | $2.872\cdot10^{82}$ | $2.873\cdot10^{82}$ | 15,998 |
| 800 | $7.575\cdot10^{17}$ | $7.581\cdot10^{17}$ | 25,403 |
| 1866 | 25,490,510 | 25,676,269 | 23,973 |
| 836 | 39,376 | 39,389 | 31 |

Set $H_0=1$, $H_{i+1}=2^{H_i}$. Already $H_5=2^{65536}$ exceeds every displayed logarithm. So each of these 21 outputs is below $H_6$, far below the [nested square and Melo](206-benchmark49.md). This comparison alone says nothing about the ordering of the other 18.

## A size calculus for closures

A **shape** is either a neutral slot or a lambda body with the shapes of its captured environment entries. Ignore dead entries. Different occurrences of the very same shape may carry different data. A slot stands for an arbitrary β-normal term headed by a free variable. Its data are

* $s$, its unshared BLC length in the current context,
* $m$, the count of free variable occurrences in it, relative to its own internal binders.

Passing it intact under a fresh binder changes the pair to $(s+m,m)$. Each free occurrence increases its index by one. Bound occurrences keep their indices.

Evaluate an expression eagerly to a shape. A lambda captures its environment. A closure call evaluates its body in the extended environment. A neutral call produces another neutral slot. In this last case, the operand has to normalize when the result is actually demanded. Quoting a closure means calling it with a fresh neutral argument, then quoting the body. These operations are partial. The implementation uses bounded search and caches.

**Claim.** Every successful quotation of a shape yields a constant $c$ and one pair $(a_i,b_i)$ for each occurrence of a neutral slot in its environment tree. After filling those slots with arbitrary data as above the normal form has size and free count

$$
 s'=c+\sum_i(a_i s_i+b_i m_i),\qquad
 m'=\sum_i a_i m_i .
$$

This also gives the law for a demanded neutral slot of an intermediate result. To prove it, propagate a demand $p s'+q m'$ back toward the input. The constant becomes $p c$, and the weights for each input become

$$
 (p a_i,\ p b_i+q a_i).
$$

The formula composes and can be added over multiple uses of an input. In the program, a weight tree follows the shape's environment slots and has a pair at each demanded neutral leaf. Entirely unused subtrees have weight zero.

1. Quoting a neutral slot returns zero constant and weight $(1,0)$. A variable routes its weight to the indicated environment entry. A lambda routes demands on its captured data back to the corresponding entries. Neither operation changes those data.
2. For application of a lambda closure, route demands through the body to the captured environment and the added argument. For an application expression, route those two sets of demands through the operator and operand expressions respectively, then add. This is β-substitution with multiplicity.
3. For application of a neutral $f$ to $x$, the result is a neutral with data $(2+s_f+s'_x,m_f+m'_x)$ where primes refer to quotation of $x$. Thus a demand $(p,q)$ keeps the same pair on $f$, adds $p(2+c_x)$ to the cost, and scales the weights of the quotation of $x$ by the displayed rule. If there is no demand the computation can skip that operand's quotation.
4. To quote a lambda, open it with a fresh neutral and route the body's quotation back through the call. The fresh argument has data $(2,1)$. Its weights $(a,b)$ therefore add $2a+b$ to the cost. The binder itself adds two. Each remaining pair $(u,v)$ becomes $(u,v+u)$ by the fresh-binder shift. The fresh argument contributes nothing to the outer free count.

These cases prove the claim by induction over the completed computations. In particular, neutral heads remain rigid in every context where their data are reused. The algorithm opens a binder with a rigid variable only when quoting that abstraction. When a lambda is actually applied, its body sees the real operand shape instead. A call whose result has a single demanded slot may be cached at unit weight and rescaled for any subsequent demand there. This is the same linear substitution law.

At the root of a closed input every weight has been discharged. The resulting constant gives the exact answer. For a large answer keep a directed acyclic graph of the arithmetic instead of expanding the integers. Bounds $2^l\le x<2^h$ compose by adding endpoint exponents for products, and by taking the larger lower exponent and one above the larger upper exponent for sums. Zero factors and summands are simplified first.

## Reproduction

~~~sh
python3 -BO runtime_readback49.py --check
python3 -BO runtime_readback49.py --circuit 179 > expression.json
tail -n +2 results/runtime49/readback.csv | cut -d, -f1 > sources.txt
python3 -BO runtime_readback49.py --inputs sources.txt
~~~

The check compares all recorded prices, compares the new evaluator against direct shared substitution on closed terms through 16 bits, and reruns the six overlapping prices with the earlier method. The circuit command emits a JSON array with output last. Each entry is an integer or a triple of an operation and two earlier zero-based node numbers. The final command searches afresh, including the unpriced sources. The panel was selected for positive normalization evidence. The price coverage here is specific to these inputs and budgets.
