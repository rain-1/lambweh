# Three residues feed an infinite chain of hidden calls

*Lambweh note 212d · [Probe](208-runtime49.md) · [Earlier panel](../results/runtime49/ledger.csv)*

Filtered row **1833**, original row 2195, **reaches a lambda but has no full β-normal form**. Use call by name for weak head, full β-reduction without η for normalization, and left association throughout.

~~~text
0100011010000110010110000010000001111001100110110
(λu.u u) (λx.x (x (λa b.b) (λa b.x (b (b a)))))
~~~

The probe saw the reversed two $\lambda a b.b(b a)$. Here it occurs inside a higher-order family. Define

$$
 Z=\lambda a b.b,\qquad I=\lambda a.a,\qquad
 B(x)=\lambda a b.x(b(b a)),\qquad
 F=\lambda x.x(x Z B(x)),\qquad W=B(F).
$$

In particular $Z x\to I$, $F I\to^*I$ and $F Z\to^*I$. One step gives $F F$, then $F W$. For the rest of the argument write arrows for finite β-reductions. We will prove $F W\to W(W d)$ for some d without weak head. This suffices. For arbitrary d, $W d$ exposes a lambda, and with a fresh variable r,

$$
 W d r\to F(r(r d))\to r(r d)\big(r(r d)Z B(r(r d))\big).
$$

The direct argument $r d$ requires d to normalize. Apply this twice. Confluence and standardization transfer both claims back to the source.

## The period-three calculation

Build an auxiliary sequence of operators from

$$
 P_0=B(W) Z,\qquad
 K_i=B(P_i)c_i,\qquad P_{i+1}=B(P_i)K_i.
$$

Let $R=W Z,\ S=W I,\ T=W R$. Use the repeating seeds $c_0,c_1,c_2,\ldots=I,Z,R,I,Z,R,\ldots$. The key identity is

$$
 P_i Z\ \longrightarrow\ W c_i.
$$

Thus these operators **manufacture their next seed**. To verify it, put $M=\{R,S,T\}$. Every $m\in M$ sends each of $I,Z,R,S,T$ to I, and $F m\to I$. These small reductions, checked below, give the following table.

| $i\bmod 3$ | $P_i I$ | $P_i Z$ and $P_i m$ for $m\in M$ |
|---:|---|---|
| 0 | R | S |
| 1 | T | R |
| 2 | S | T |

For row zero use $P_0 a\to W(a(a Z))$. Also $P_1 I\to T$ directly. Once the row for i is known, $K_i$ sends each of the five small inputs into M, since $K_i a\to P_i(a(a c_i))$. Then $m K_i\to I$ by expanding $m=W b$ and using $F(K_i(K_i b))\to I$. Hence $P_{i+1} a\to P_i I$ for $a=Z$ or $a\in M$.

For $i\ge2$,

$$
 P_i I\to P_{i-1} K_{i-1}\to
 P_{i-2}\big(K_{i-1}(K_{i-1}K_{i-2})\big).
$$

The inner $K_{i-1}K_{i-2}$ gives an element of M because it reduces to $P_{i-1}(K_{i-2}(K_{i-2} c_{i-1}))$. Thus the outer argument of $P_{i-2}$ also belongs to M after reduction, and the answer equals the entry for $P_{i-2} Z$. This proves the cycle.

## How to get from one suspended call to the next

Here is a reusable calculation about the shape of the argument. Use d for an arbitrary closed expression and write $\delta$ for d with any number of extra operands. Let A stand for any $W\delta$, allowing different operands at each occurrence. Statements such as $A I\to\delta$ mean that the displayed input reduces to **some** term of that class, leaving d untouched.

We have $F\delta\to\delta$, $A\delta\to\delta$, $A I\to\delta$, and $A Z\to I$. Less obviously,

$$
 F A\to\delta.
$$

Indeed $F A\to A B(A)\to F x$ with $x=B(A)(B(A)\delta)$. Now $x Z\to A I\to\delta$, so $F x\to x\delta\to A\delta\to\delta$.

Consider a chain $Q_0,Q_1,\ldots$ starting at W or $B(W)Z$, with
$$
 L_i=B(Q_i)s_i,\qquad Q_{i+1}=B(Q_i)L_i.
$$

For every i, $Q_i\delta\to A$. This follows immediately at the two bases and then by $Q_{i+1}\delta\to Q_i(\delta(\delta L_i))$. Consequently $L_i\delta\to A$ as well.

Suppose $s_i$ is one of $I,Z,R,P_0,W P_0$. Then $A(A s_i)\to\delta$. Here are the details.

* For I and Z use the preceding identities. For $R=W Z$ and $W P_0$, the seed sends $\delta$ to $\delta$, so already $A s_i\to F(s_i(s_i\delta))\to\delta$.
* For $P_0$, $P_0\delta\to A$ and $P_0 A\to W(A(A Z))\to A$. Hence $A P_0\to F A\to\delta$.

It follows that $L_i A\to A$, then $A L_i\to F(L_i(L_i\delta))\to F A\to\delta$ and $A(A L_i)\to\delta$. All these identities work for arbitrary d. They also work with $\delta$ itself as a seed.

## Why this proves nontermination

Suppose now that $Q_n Z\to W s_n$ at every index. Then

$$
 F Q_n\to Q_n\big(Q_n Z B(Q_n)\big)\to Q_n(F Q_{n+1}),
$$

because $W s_n B(Q_n)\to F(B(Q_n)(B(Q_n)s_n))$. Put $t=F Q_{n+1}$. In $Q_n t$ replace t successively by $t(t L_j)$ for $j=n-1,\ldots,0$, using the rule for $Q_{j+1}$. The resulting $Q_0 t$ is $W t$ at the W base and reduces to $W(t(t Z))$ at the other base. Denote the final argument of W by $d_n$. We have shown

$$
 F Q_n\to W d_n.
$$

For the auxiliary sequence $Q_n=P_n$, **no $d_n$ has weak head**. To see it, expand the occurrences of $F Q_{n+1}$ in $d_n$ to $W d_{n+1}$. Take $d=d_{n+1}$ in the preceding calculation. The first replacement $A(A L_{n-1})$ reduces to $\delta$. When $n=0$, use $A(A Z)$ instead. Every remaining replacement just adds operands to the right of a $\delta$. The result therefore has $d_{n+1}$ in operator position.

For precision, suppose $d_n$ had finite call-by-name cost to its first lambda. β-reductions anywhere cannot increase that cost, by the residual argument in [note 212a](212a-reverse.md). After expanding the suspended calls, the first $A(A L_{n-1})$ or $A(A Z)$ lies on the operator spine. Its reduction starts with a forced head contraction of W, so the resulting cost is strictly smaller. A successful application requires its operator to reach weak head. Thus $d_{n+1}$ has strictly smaller cost, impossible by infinite descent.

## The second chain reaches the source

Write D for an arbitrary closed expression already known to have no weak head. Appending arguments preserves this property. We can now use $F P_0\to W D$ by what we just proved. Start a **new** chain with $Q_0=W$. Its seeds have the following form.

$$
 s_0=Z,\quad s_1=I,\quad s_2=P_0,\quad s_3=W P_0,\quad
 s_i\in D\quad(i\ge4).
$$

Here the D entries are existential. Choose each one from the reduction $Q_i Z\to W s_i$ itself. The check below establishes these reductions through index six by expanding F and B and using $F P_0\to W D$. The symbol D in this check may represent distinct terms, since the only operation on D is to append an operand and obtain another D.

To continue indefinitely, use the calculation above with $\delta$ now ranging over all D and A over all $W D$. For $j\ge1$ we have $Q_j A\to A$ by $Q_{j-1}(A(A L_{j-1}))\to A$. Also $L_j A\to A$ for every j. For $i\ge7$,

$$
 Q_i Z\to Q_{i-1} I\to Q_{i-2} L_{i-2}
 \to Q_{i-3}\big(L_{i-2}(L_{i-2}L_{i-3})\big).
$$

Inside this expression $L_{i-2}L_{i-3}\to Q_{i-2}(L_{i-3}(L_{i-3}s_{i-2}))\to A$, because $s_{i-2}$ belongs to D. The remaining two applications again give A. This supplies the next seed.

Run the descent proof on this second chain. At $n>0$ the first replacement again gives $d_{n+1}$ in operator position, **or** reaches a term with an already divergent operator if the exceptional D seed is used. Formally take $\delta$ to be the union of D with the terms headed syntactically by $d_{n+1}$, closed under adding operands. All the displayed rules still apply. Thus if $d_n$ had finite cost, $d_{n+1}$ would have smaller finite cost. This rules out every positive n. At zero the W base has $d_0=F Q_1\to W d_1$, which reaches a lambda. Here an extra argument is essential.

In fact $F W\to W d_0$. Under a fresh variable r the readout forces full normalization of $d_0$, as observed at the beginning. But $d_0\to W d_1$ forces full normalization of $d_1$ in exactly the same way, contradicting its weak-head divergence. This proves the claimed full divergence of the original closed term.

## Finite checks

The Python check below uses unbounded mathematical induction only in the accompanying argument. Run from the repository root with assertions enabled. Each successful operation constructs a β-reduct. B represents a two-argument template, K represents that template after supplying one argument, and the optional bridge rule is enabled only for the second chain. The proof uses no η conversions and does not infer a verdict from an incomplete search.

~~~python
from functools import cache
from blc import encode

Z, I, F, D = "ZIFD"
def B(x):return ("B",x)
def K(x,t):return ("K",x,t)
W=B(F)
p0=K(W,Z)
R,S,T=K(F,Z),K(F,I),K(F,K(F,Z))

def lamB(x):return (( (x,(0,(0,1))), ),)
f=((0,((0,((0,),)),lamB(2))),)
assert encode((((0,0),),f))=="0100011010000110010110000010000001111001100110110"

@cache
def ap(a,b,bridge=False):
    def act(a,b):return ap(a,b,bridge)
    if a==Z:return I
    if a==I:return b
    if a==F:
        if bridge and b==p0:return K(F,D)
        return act(b,act(act(b,Z),B(b)))
    if a==D:return D
    if a[0]=="B":return K(a[1],b)
    _,x,t=a
    return act(x,act(b,act(b,t)))

for c in [R,S,T]:
    assert ap(F,c)==I
    for v in [Z,I,R,S,T]:
        assert ap(c,v)==I
assert ap(p0,I)==R and ap(p0,Z)==S
assert ap(K(p0,K(p0,I)),I)==T
y=W
for s in (Z,I,p0,K(F,p0),D,D,D):
    assert ap(y,Z,True)==K(F,s)
    y=K(y,K(y,s))
print("Source, constants and bridge checked.")
~~~
