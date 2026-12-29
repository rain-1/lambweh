# A million exponentiations short

*Lambweh note 203 · [Lean theorem](../formal/square/Comparison.lean) · [Replay](../formal/square/replay.sh) · [Discovery](202-nested-square.md)*

Take the **entire output length** of the five-copy program in the 48-bit row of the [Busy Beaver Wiki](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions). Replace that integer $x$ by $2^x$ a million times in succession. **A closed 46-bit term still has a larger normal form.**

Lean checks this comparison starting from the programs below. Both have full β-normal forms. The score counts bits in the unshared BLC encoding, with no η-contraction. It counts neither β-steps nor nodes in a shared graph.

## The two inputs

Let $C_n=\lambda f z.f^{[n]}z$ be a Church numeral, with brackets denoting iteration and zero iterations the identity. Define

$$
D=C_2,\qquad L=\lambda x.x\,D\,x,\qquad S=\lambda x.x\,L\,x.
$$

Application associates to the left. The two sources are

    P = (λu.u u) S
    0100011010000101100001011000000111001110101010

    Q = (λu.u u u u u) L
    010001010101101010101000010110000001110011101010

The first is the nested square from [note 202](202-nested-square.md). The second is the specific wiki candidate $(\lambda 11111)(\lambda 1(\lambda\lambda 2(21))1)$, in one-based de Bruijn notation. We compare to its **exact** score, even if the table's numerical lower bound is loose or the table changes later.

Write $N(t)$ for the score and $E(x)=2^x$. Here is what [Comparison.lean](../formal/square/Comparison.lean) checks.

| Theorem in `Square` | Conclusion |
|---|---|
| `comparison` | The two literal encodings, closure, input lengths, existence of normal forms, their exact scores and $E^{[k_3-4]}(N(Q))<N(P)$ |
| `million` | For any two normal reducts of the inputs, $E^{[1\,000\,000]}(N(Q))<N(P)$ |
| `same_length` | $P$ beats the wiki's explicit 46-bit term $\lambda w.((\lambda u.u\,u\,u\,u)\,L)$ |
| `padded` | $\lambda w.P$ has exactly 48 bits, scores $N(P)+2$ and beats $Q$ by the same tower bound |

The two other encodings are, respectively,

    0001000101011010101000010110000001110011101010
    000100011010000101100001011000000111001110101010

The new scores give **lower bounds at exact sizes 46 and 48**. The comparison does not imply $N(P)>BB\lambda(48)$, which would contradict padding. We beat the explicit 46-bit witness. Whether its replacement also beats $2+BB\lambda(44)$ depends on what the open 44-bit case does. The [ranking among classified normalizers](197-audit.md) is a separate, computer-assisted argument. Its [19 unresolved 46-bit inputs](196-frontier46.md) play no part here. We make no priority claim.

## Why reusing a smaller term changes the arithmetic

A Church numeral can be applied to two different kinds of object. On a positive numeral it acts by exponentiation, $C_a C_b =_\beta C_{b^a}$ for $a,b>0$. On a block $B_A(i)=C_i A$, it acts by multiplication,

$$
C_j B_A(i) =_\beta B_A(ij).
$$

For the second law, reduce under the remaining binder. Each of the $j$ calls to the block contributes $i$ applications of $A$ to its operand. The resulting body is $A^{[ij]}z$. This uses only β-reduction. The [numeral lemmas](../formal/square/Numerals.lean) and [block lemmas](../formal/square/Blocks.lean) prove the two laws separately.

The reusable step is [`Square.update`](../formal/square/Programs.lean). Suppose $A C_n$ reduces to $C_{u(n)}$ for every positive $n$, with $u(n)>0$. Then

$$
L B_A(i) \to B_A(i)\,D\,B_A(i)
   =_\beta C_{u^{[i]}(2)} B_A(i)
   =_\beta B_A\!\left(i\,u^{[i]}(2)\right).
$$

One occurrence of the block computes a number. The other occurrence survives, so that number counts repetitions of the **original block**. We use exactly the same theorem with two different choices of $A$.

| $A$ | Action on numerals $u(n)$ | Action of $L$ on the index of a block of $A$ |
|---|---|---|
| $L$ | $f(n)=n^{2^n}$ | $g(i)=i f^{[i]}(2)$ |
| $S$ | $R(n)=f^{[n]}(n)$ | $h(i)=i R^{[i]}(2)$ |

Indeed $L C_n$ yields $C_n D C_n$, hence $C_{2^n} C_n$. And $S C_n$ yields $C_n L C_n$, which iterates $L$ exactly $n$ times **starting at the numeral $n$ itself**.

## Where the iteration counts come from

Set $k_2=16$ and $k_{r+1}=g^{[k_r-1]}(16)$. The product $L L$ reduces to $B_L(16)$ since $L D$ gives $C_{16}$. Appending one more $L$ to $B_L(j)$ gives $L^{[j]} L$. The innermost step uses up one call to form $L L$, leaving exactly $j-1$ updates by $g$. Thus three copies give $B_L(k_3)$, and $Q$ with its five copies gives $B_L(k_5)$.

The square instead begins

$$
 P\to S S\to S L S\to L L L S
 =_\beta B_L(k_3) S =_\beta L^{[k_3]} S.
$$

Now $B_S(1)$ reduces to $S$ by contracting under a binder. So all $k_3$ calls update a block of **$S$**, beginning at index one. We obtain $B_S(e)$ with $e=h^{[k_3]}(1)$. The intermediate equations use common reducts. Confluence and irreducibility of the final trees turn these equations into directed reductions from the two sources. [Blocks.lean](../formal/square/Blocks.lean) also proves uniqueness of normal reducts.

For $A=D$ or $L$, a block of $\lambda x.x\,A\,x$ with index $j$ gives $\lambda z.t_j$, where

$$
t_0=z,\qquad t_{i+1}=t_i\,A\,t_i.
$$

The head remains a variable. Both copies stay at the same binder depth. The body sizes satisfy $b_0=2$ and $b_{i+1}=2b_i+|A|+4$. [Trees.lean](../formal/square/Trees.lean) proves reduction, normality and the resulting length $(|A|+6)2^j-(|A|+2)$ including the outer binder. Since $|D|=16$ and $|L|=26$,

$$
\boxed{N(Q)=22\cdot 2^{k_5}-18,\qquad N(P)=32\cdot 2^e-28.}
$$

## The first five updates do almost all the comparison work

Put $a_i=h^{[i]}(1)$. [Arithmetic.lean](../formal/square/Arithmetic.lean) shows that the first four values $a_1,a_2,a_3,a_4$ respectively exceed $16,k_3,k_4,k_5$.

1. For $x\ge16=f(2)$ we have $R(x)\ge f^{[x+1]}(2)>g(x)$. To see the strict step, put $y=f^{[x]}(2)>x$. Then $f(y)\ge y^2>xy$.
2. Start with $R(2)>16$. Monotonicity of $g$ and the previous inequality give $R^{[i+1]}(2)>g^{[i]}(16)$ by induction. Hence $h(y)>g^{[x-1]}(16)$ whenever $y\ge x\ge1$. Apply this first to $x=y=1$, then to $x=16,k_3,k_4$ with $y$ the preceding $a_i$.
3. For $x\ge22$, $g^{[x-2]}(16)\ge16+x-2\ge x$. One more step gives at least $g(x)\ge22\cdot2^x$, since $f$ at least doubles arguments from two onwards. Taking $x=k_5\ge22$ gives $a_5>22\cdot2^{k_5}>N(Q)$.

Now there are still $k_3-5$ updates left. For $y\ge2$, each application of $f$ adds at least one, so $R(y)\ge2y$. Consequently $h(x)\ge 2\cdot2^x$ for $x\ge1$. Each remaining update buys at least one more power of two, and the final output formula buys another. [Tower.lean](../formal/square/Tower.lean) proves

$$
E^{[k_3-4]}(N(Q))<N(P).
$$

Even the **first** of the fifteen steps defining $k_3$ gives $g(16)\ge16\cdot2^{16}=1\,048\,576$. This proves the million-step version with room to spare. The same-length comparison follows since $k_5>k_4$ and the increase from $22\cdot2^{k_4}$ to $22\cdot2^{k_5}$ exceeds the two bits of padding.

## Independent checks and replay

From a normal Git clone with Lean 4.37.1 on the path, run

    bash formal/square/replay.sh
    python3 -BO formal/square/independent.py

For a single-branch clone, first run `git fetch origin lean43` if the pinned commit is missing. The [replay script](../formal/square/replay.sh) extracts the [pinned BLC definitions and reduction theory](https://github.com/rain-1/lambweh/tree/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC), builds in a fresh directory, checks the axiom lists and runs `leanchecker` on all eleven project modules. All four theorems report only `propext`, `Classical.choice` and `Quot.sound`. No native evaluation axiom, census oracle or admitted lemma enters them. [`encoded_size`](../formal/square/Comparison.lean) also checks for every term that the size function agrees with the length of [the actual encoder](../formal/census/Scan.lean).

The [separate Python check](../formal/square/independent.py) uses one-based indices, closures and readback under binders, with no Lambweh imports. It decodes the four sources, checks the launch steps and small instances of the two arithmetic laws, normalizes miniature versions with $C_1$ in place of $D$, and reconstructs the actual full normal form of $L L$. That intermediate output has **1,441,774 bits**, exactly $22\cdot2^{16}-18$. These are finite cross-checks. The universal reasoning and the enormous comparison are in Lean.
