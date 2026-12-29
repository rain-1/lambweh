# Six bits buy another level of iteration

*Lambweh note 210 · [Checker](../runtime_iter49.py) · [Exact results](../results/runtime49/iterate.csv) · [The 49-bit panel](207-archive.md) · [A second size calculus](210b-readback.md)*

Start with the power law in [note 113](113-right-application.md). Every time we wrap its operator in $\lambda x.x\,\square$ we add six bits. The new operator **iterates the entire previous index function**. At 49 bits one of the resulting terms calls an exponential 65,534 times. Another term consumes a large index and produces just twelve bits.

These are results for full β-normalization without η. Size counts all bits of the unshared BLC output. On the [rankings](../results/rankings/remaining49.csv) rows still full-unknown after removing the [67 literal cases](../results/archive47/literal49.csv), the checker gets 20 out of 2,011. Six of these also had unknown weak-head status. Row numbers below count this filtered panel from one.

## The index theorem

Fix $r\ge1$ and write $u^{[k]}v$ for $k$ applications of $u$ starting at $v$. Define

$$
 D=\lambda x y.y^{[r]}(x\,y),\qquad
 T_j=D^{[j]}D,\qquad
 A_0=D,\qquad A_{i+1}=\lambda x.x\,A_i.
$$

For positive $j$ the normal form of $T_j$ is
$\lambda x.x^{[rj]}(\lambda y.y^{[r]}(x\,y))$, costing $11+4r+4rj$ bits. Indeed for any $w$ and $y$,

$$
 (D^{[j]}w)\,y=_\beta y^{[rj]}(w\,y)
$$

by induction on $j$. For $j>0$ the left term before application exposes a binder itself, so opening it with a fresh variable computes the displayed form without η.

Define $g_0(j)=rj+1$ and $g_{i+1}(j)=g_i^{[rj]}(1)$. Then

$$
 \boxed{T_j\,A_i=_\beta T_{g_i(j)}\quad(j\ge1).}
$$

For $i=0$, the preceding identity gives $D^{[rj]}(D\,D)$. For the step, first observe $A_i\,A_i=_\beta T_1$ by induction, since $A_{i+1}\,A_{i+1}$ reduces to $A_{i+1}\,A_i$ and then $A_i\,A_i$.

Now $T_j A_{i+1}$ is $D A_{i+1}$ followed by $rj$ operands $A_i$. There is at least one. Its first application gives

$$
 D\,A_{i+1}\,A_i=_\beta A_i^{[r]}(A_{i+1}\,A_i)=_\beta A_i^{[r]}T_1.
$$

For $i=0$ this is $T_{r+1}=T_{g_0(1)}$. For $i>0$ it appends $r$ operands $A_{i-1}$ to $T_1$, giving $T_{g_i(1)}$ by the already proved lower layer. Each of the remaining $rj-1$ operands $A_i$ applies $g_i$ once. This proves the index theorem by strong induction on $i$.

Thus for $k\ge2$ copies in a left-associated spine,

$$
 (\lambda u.\underbrace{u\,u\ldots u}_{k})A_i
 =_\beta T_{g_i^{[k-2]}(1)}
$$

at input cost $4k+13+4r+6i$. This gives a uniform proof of full normalization for arbitrary finite parameters. There is no assumption of a small reduction sequence.

## The largest of the twenty

~~~text
749  0100010101101010100001100001100000011001100111010
~~~

Here $(r,i,k)=(2,2,4)$. Put $q(x)=2^{2x+1}-1$. Iterating $g_0(x)=2x+1$ gives $g_1=q$, so $g_2(1)=q(q(1))=q(7)=32767$. The exact output length is

$$
 19+8g_2(32767)=19+8q^{[65534]}(1).
$$

For comparison set $E(x)=2^x$ and $H_j=E^{[j]}(1)$. We have $E(x)<q(x)$ on positive integers and $q(x)<E^{[2]}(x)$ for $x\ge3$. The first call gives $7<H_3$. Thus the index lies between $H_{65534}$ and $H_{131069}$. One further exponential pays for the length. Even this upper bound lies below the 46-bit nested square, hence below Melo at 49 by [note 206](206-benchmark49.md).

The other rows have lengths below $H_{31}$. Every explicit integer index in the ledger is below $10^{15}<H_5$. At $r=2$ the other symbolic indices are bounded by $g_2(7)=q^{[14]}(1)<H_{29}$, since $q^{[2]}(1)=32767$. At $r=3$ we have $g_1(x)=(3^{3x+1}-1)/2$, so both symbolic indices are at most $g_2(1)=g_1(g_1(40))<H_{10}$. Indeed $40<H_4$ and $g_1(x)<E^{[3]}(x)$ for $x\ge2$ by $6x+2\le E^{[2]}(x)$. These margins include the cost of the unused binders.

Rows 681 and 1975 each apply $T_{32767}$ to $I=\lambda z.z$. All the outer iterations vanish, leaving $D I=_\beta\lambda y.y(y\,y)$, exactly 12 bits. Even the weak-head question for both had been open in the snapshot.

## Replay and scope

The evaluator recognizes $D$ by a closed syntax subtree and tries each positive $r$ found. Every such source in this panel succeeds. Other sources receive no verdict. It uses ordinary closures for general abstractions and specializes three simple cases to identity, constant, or appending a list of operands. A binder is discarded only if the corresponding de Bruijn variable is absent. A tower stores $D^{[j]}w$ with positive $j$, merging adjacent powers by addition. Its application either uses the index theorem or computes $w\,y$ followed by $rj$ actions of $y$. Identity, constants and $D$ itself can perform arbitrary positive powers in one operation. All other powers consume the finite search budget.

Every successful transition preserves β-convertibility by the preceding laws and substitution. Only $T_j$ and $D I$ under zero or more unused binders are accepted. Their displayed normal forms therefore prove full normalization by confluence. Arithmetic keeps an exact symbolic expression alongside a value capped at $10^{15}+1$. Capping commutes with positive sums, products and the increasing $g_i$ that exceed their input. The evaluator never uses a saturated value as a loop count. Budget exhaustion or an unsupported final value is inconclusive.

Run from the repository root.

~~~sh
python3 -BO runtime_iter49.py --check
python3 -BO runtime_iter49.py
~~~

The first command compares the regenerated CSV to the ledger. It also checks the index law on small instances using the [independent closure evaluator](../formal/square/independent.py), runs all twenty surrounding contexts with $D_1$ substituted for the seed, and evaluates row 1405 directly at its actual index 1791. The second prints the ledger. Its index expressions use the row's $r$, with an empty index for $D I$. Each unused binder adds two bits. Work counts evaluator operations. A jump can represent many β-contractions. Level and jumps give the highest index law used and the number of such uses. This is a handwritten family proof with computational replay, and the comparison covers only these twenty sources.
