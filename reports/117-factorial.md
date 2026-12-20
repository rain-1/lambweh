# A factorial clock in 46 bits

*Lambweh note 117 · Row 71 of the [46-bit input panel](../results/stacks/remaining46.csv)*

Count saturated head instructions in this lifted presentation, nearest operand first.

    source = (λx.x x) F
    F x   = x (H x)
    H x y = y (K y) (C x)
    C x z = x z (K z)
    K x y = x

Put $V_m=C^m F$, meaning $m$ nested wrappers. A checkpoint is the call $F V_m$ with arbitrary trailing arguments. The first is $F F$ one instruction from the source. The program diverges at call-by-name weak head. [Note 115](115-forwarding.md) proves the skip law. Here we count the time between the specific checkpoints constructed by that proof.

**Theorem.** For $m\ge1$ the advance from level $m-1$ to level $m$ takes

$$ g_m=(2m+1)\lfloor e\,m!\rfloor+2m+11 $$

lifted instructions. The first six gaps are $19,40,129,604,3607,25464$.

## Proof

Fix $v=V_m$. To reduce $v(K^j v)$ back to $v$ for $1\le j\le m+1$, first execute $m$ instructions for $C$, one for $F$, and $j$ for $K$. This leaves $v$ applied to $m+1-j$ copies of $K^{j+1}v$. Eliminate each from the front using the same procedure. Thus

$$ T_j=m+1+j+(m+1-j)T_{j+1}. $$

At $j=m+1$ the recursive term is zero. The procedure always finishes. With $k=m+1-j$, divide by $k!$ and telescope to obtain

$$
T_1=m!\sum_{k=0}^m\frac{2m+2-k}{k!}
=(2m+1)m!\sum_{k=0}^m\frac1{k!}+1.
$$

The omitted tail of the exponential series after multiplication by $m!$ is positive and strictly smaller than $\sum_{j\ge1}(m+1)^{-j}=1/m\le1$. Hence the integer multiplying $2m+1$ is $\lfloor e\,m!\rfloor$.

To check the overhead put $x=V_{m-1}$, $v=C x$. From $F x$ reach $F(H x)$ in $m$ instructions. Then the following list gives each successive head and enough operands to see the next step. Old tails are suppressed. Write $a=H x$, $b=H a$ and $w=C a$.

    F a
    a b
    b (K b) v
    K b (K (K b)) w v
    b w v
    w (K w) w v
    a (K w) (K (K w)) w v
    K w (K (K w)) v (K (K w)) w v
    w v ...
    a v (K v) ...
    v (K v) v ...

This costs ten instructions. Now spend $T_1$ returning to $v$ and a further $m$ instructions on $v v$ to reach $F v$ with the rest of the stack intact. Thus $g_m=T_1+2m+10$ as claimed. Each advance is positive, finite and repeatable at the head, independently establishing divergence.

## Check and scope

Run `python3 -m unittest test_tower_induction.Towers.test_skips_and_parity` to check six consecutive advances by stepping the lifted program directly. The checkpoint times starting from the BLC input are $1,20,60,189,793,4400,29864$. The proof counts this specific instruction set. A rule for an abstraction with a capture is counted once, and no subcall is memoized. These numbers do not give ordinary source β-costs or normal-form sizes.
