# An iterator that pays for its own next level

*Lambweh note 213e · [The 46-bit frontier](196-frontier46.md) · [Earlier panel](../results/reconcile46/full46.csv)*

**Specialist 21, broad row 68, reaches a lambda but has no full β-normal form.** Use call by name for weak head, full β-reduction without η for normalization. Its outstanding call leads to infinitely many calls with increasing indices. The height of an enclosing iteration controls whether each level has enough arguments to expose the next.

~~~text
0100011010000101100000110011000000111100110110
(λu.u u) (λx.x (λa b.a) (x (λa b.x (b a))))
~~~

Define $K=\lambda a b.a$, $C(t)=\lambda z.t$ and $B(t)=\lambda a b.t(b a)$ with fresh binders. Let

$$
 H=\lambda x.x K (x B(x)),\qquad T_0=H,\qquad
 T_{i+1}=B(T_i),\qquad M_i(t)=T_i\,t.
$$

Exponents on $M_i$ and H denote iteration as context constructors, so $M_0=H$ in this convention. The source reduces to $H H$, then to $H K (H T_1)$, then to $C(H T_1)$ because $H K\to^*K$. Thus it is enough to prove $H T_1$ has no weak head.

## The local arithmetic

All arrows below allow finite β-reductions, including in arguments. Write $a b c$ for $(a b)c$. In particular $T_{i+1} a b\to T_i(b a)$.

For $n\ge1$,

$$
 H T_n\to T_n K (T_n T_{n+1})\to
 M_{n-1}(T_n T_{n+1} K)\to M_{n-1}^2(C(T_{n+1})).
$$

Likewise $M_n(a)M_n(a)\to M_{n-1}^2(a a)$ by two uses of the same rule.

**A pair for the price of one.** For $i\ge0$ set $t=M_{i+2}(a)$ and $y=t B(t)$. Then

$$
 H t\to t K y\to M_i(y(K a))
 \to M_i(M_i((K a)(B(t)a)))\to M_i^2(a).
$$

This makes an even-indexed wrapper especially convenient to remove. For $r\ge1$ and $h\ge r$,

$$
 H^h(M_{2r}(a))\to H^{h+1}(a).
$$

For $r=1$ the pair is two copies of H. Otherwise the highest wrapper consumes one H and produces two copies at index $2r-2$. The remaining $h-1$ copies of H suffice to remove the first by induction. That returns an extra H and permits removing the second by the same induction.

**The exceptional index one.** Put $v=M_1(a)$ and $u=M_1(v)$. As $H(K v)\to v v$ we have

$$
 H u\to H(K v)(u B(u))\to v v (u B(u))
 \to \big(H^2(a a)\big)\,(u B(u)).
$$

One extra operand survives. We leave it in place. The proof always follows the operator of an application.

## The two transitions

Use exactly the threshold height $h=\lfloor n/2\rfloor+1$ for each $n\ge1$. With this choice the call $H^h(T_n)$ can turn into $H^{h'}(T_{n+1})$ followed by zero or one extra operand. We will discard excess height by selecting a necessary subcomputation **between** transitions. In particular we never move a trailing operand past an H.

| n | New height $h'$ | Extra operands |
|---|---:|---:|
| $2k+1$ | $h+1$ | 0 |
| $2k+2$ | $h+k$ | 1 |

**Odd n.** The opening formula consumes one H and supplies two wrappers at index $2k$ around $C(T_{n+1})$. Removing both gives height $h+1$, also true for $k=0$ since $M_0=H$. We have $H(C(t))\to t t$. Thus the remaining expression is $H^h(M_{2k+2}(T_{n+1}))$. Removing this even wrapper returns height $h+1$.

**Even n.** Start with height $h-1$ around two wrappers at index $2k+1$. Apply the pair rule to the outermost wrapper k times. Since $h=k+2$ this leaves height $h-1-k=1$ around $M_1^2(a)$, where

$$
 a=M_3(M_5(\cdots M_{2k+1}(C(T_{n+1}))\cdots)).
$$

For $k=0$, a is just $C(T_{n+1})$. The exceptional rule gives one extra operand and leaves height $h-k=2$ around $a a$ in operator position. This is the reason to use the threshold height. There are no surrounding H's left to interfere with the extra operand. To expand $a a$ apply the self-application equation to the wrappers successively from the outside. This gives pairs at indices $2,4,\ldots,2k$ around $C(T_{n+1}) C(T_{n+1})\to T_{n+1}$. Each pair costs a minimum reserve of its half-index and returns two extra H's. At pair j the available height is $h-k+2(j-1)\ge j$. The final height is $h-k+2k=h+k$.

## Why the transitions force divergence

A finite call-by-name cost to the first lambda cannot increase under arbitrary β-reductions. The residual proof is in [note 212a](212a-reverse.md). In addition, the very first contraction of the innermost $H T_n$ **strictly** lowers that cost whenever $H^h(T_n)$ reaches weak head. Indeed each enclosing $H y$ contracts to $y K(y B(y))$ and so demands y next in operator position. Project these $h-1$ outer steps onto the expression with the inner redex already contracted. The outer steps are unchanged. Where the original trace now contracts $H T_n$ at the head, the projected trace has already done so. All additional copies in the pending arguments have also been contracted, which cannot increase the remaining cost. This proves strictness.

For odd n the resulting height $h'=k+2$ is the next threshold. For even n the resulting height $h'=2k+2$ is at least the next threshold $k+2$. A successful application requires its operator to reach weak head. Also a successful $H y$ requires y to reach weak head at strictly smaller cost, since its first step makes y the operator. So we may first select the operator before any extra operand, then descend through each excess H until the next threshold is reached.

If there were a successful threshold call, choose one of minimum cost. The next threshold call has strictly smaller cost, a contradiction. This proves the assertion for the entire family at or above threshold by the same descent through any initial excess H's. The starting call has $(n,h)=(1,1)$. The proof makes no claim for smaller heights.

## Reproducible checks

Run from the repository root with Python assertions enabled. These de Bruijn checks split the reductions at the points where they move inside an argument. They test the exact input and samples of the equations. The unbounded conclusion uses the induction above.

~~~python
from blc import encode
from refine import beta, lift
from induction import apply, split

K=((1,),)
def C(t):return (lift(t,1),)
def B(t):return (((lift(t,2),(0,1)),),)
H=(((0,K),(0,B(0))),)
source=(((0,0),),H)
assert encode(source)=="0100011010000101100000110011000000111100110110"
T=[H]
for i in range(13):
    T.append(B(T[-1]))
def M(i,x):return (T[i],x)
def head(t):
    f,args=split(t)
    return apply(beta(f[0],args[0]),args[1:])
def path(t,u):
    for k in range(20):
        if t==u:return
        t=head(t)
    raise ValueError("missed target")
path(source,C(M(0,T[1])))
path(M(0,C(0)),(0,(C(0),B(C(0)))))
path((C(0),B(C(0))),0)
for i in range(1,12):
    path(M(0,T[i]), M(i-1,((T[i],T[i+1]),K)))
    path(((T[i],T[i+1]),K),M(i-1,(K,T[i+1])))
    path((K,T[i+1]),C(T[i+1]))
    path((M(i,0),M(i,0)),M(i-1,(M(i,0),0)))
    path((M(i,0),0),M(i-1,(0,0)))
for i in range(11):
    t=M(i+2,0)
    y=(t,B(t))
    path(M(0,t),M(i,(y,(K,0))))
    path((y,(K,0)),M(i,((K,0),(B(t),0))))
    path(((K,0),(B(t),0)),0)
v=M(1,0)
u=M(1,v)
path(M(0,u),((v,((K,v),B((K,v)))),(u,B(u))))
path(((K,v),B((K,v))),v)
# Compose the local equations at the exact threshold. Indices run
# outside-in. A zero is an H, and the final argument starts as C(T[n+1]).
for n in range(1,12):
    h=n//2+1
    w=[0]*(h-1)+[n-1,n-1]
    def peel():
        while True:
            i=next((j for j,v in enumerate(w) if v),len(w))
            if i==len(w) or w[i]==1:return
            assert i>0
            w[i-1:i+1]=[w[i]-2]*2
    peel()
    if n%2:
        assert w==[0]*(h+1)
        w[-1]=n+1                 # H(C(t)) becomes t t
        expected=h+1
    else:
        assert w[:3]==[0,1,1]     # extra operand outside all wrappers
        assert w[3:]==list(range(3,n,2))
        w=[0,0]+[v-1 for v in w[3:] for _ in range(2)]
        expected=h+(n-2)//2
    peel()
    assert w==[0]*expected and expected>=(n+1)//2+1
print("Source, index changes, extra operand and threshold transitions checked.")
~~~
