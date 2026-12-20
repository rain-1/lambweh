# An exponential stack inside an open program

*Lambweh note 129 · Row 33 of the [46-bit input](../results/arguments/remaining46.csv)*

**Full normalization remains open.** The source `0100011010000101100000000111100111110011101010` reaches a lambda. Here is a proved family of exact head reductions inside its body. The family explains how a term can appear to pass its arguments straight through while creating exponentially much extra work.

Use call-by-name head steps. To investigate full normalization, open the binders of a partial closure with fresh variables as needed. Count one instruction for a saturated lifted block, irrespective of how many ordinary β-contractions it represents. Application associates left. The source is $(\lambda x.xx)F$ with

$$
 F x=x(H x)x,\qquad H x y z a=y(x(z a)).
$$

## The diagonal

Write $D_0=F$ and $D_{n+1}=H D_n D_n$. For $n\ge1$ there is an exact calculation

$$
 D_n\,x_0\,x_1\cdots x_n
 \longrightarrow^{2^{n+1}-1}
 x_0\,x_1\cdots x_n\,E_n(x_0,\ldots,x_n),
$$

where $E_n$ denotes a **list** of $2^{n+1}$ extra arguments spliced on the right. The original operands can be arbitrary. The calculation does not inspect any of them or use any later stack entry.

For $n=1$, put $p=x_0 x_1$. Then $D_1 x_0 x_1$ gives $F(Fp)$, then $Fp\,(H(Fp))\,(Fp)$, then $p\,(Hp)\,p\,(H(Fp))\,(Fp)$. Thus $E_1=[Hp,p,H(Fp),Fp]$.

For the next level $D_{n+1}$ starts by producing $D_n(D_n p)$ with the trailing $n$ operands $r=(x_2,\ldots,x_{n+1})$ still available. Apply the induction first to the outer $D_n$, then to the inner one. This takes one plus twice the previous number of steps. The extra arguments of the second calculation precede those of the first, so

$$
 E_{n+1}(x_0,x_1,r)=E_n(p,r)\mathbin{+\!\!+}E_n(D_n p,r).
$$

This proves the formulas for both length and contents.

## A recurrent operator

Put $L=F D_2$. In exactly 23 lifted instructions $L x$ hands control to $x$ with 24 arguments. Indeed the first instruction gives $D_2 (H D_2) D_2 x$. Seven more give $D_3 x$ with eight extras. Now $D_3$ takes the first three of those extras and passes them back, followed by sixteen new ones, then the five remaining extras. Its fifteen instructions bring the total to 23.

The first three arguments received by $x$ are

$$
 H(D_3 x),\quad D_3 x,\quad H(F(D_3 x)).
$$

The fourth lies inside the newly inserted list of sixteen. A simplification that kept the first four arguments of the original list in front would be incorrect.

## How this enters the program

Four instructions from the source expose a partial $H$ closure. Open its two missing binders. After four more instructions the head is $F$ with $D_2$ as first argument, giving $L$. Put $S=H L$, $B=D_3 S\,(H(F(D_3 S)))$ and $A=D_3 B$. The [check](../diagonal_frames.py) verifies the following finite prefix.

| Instructions from source | Head expression | Arguments remaining after the displayed expression |
|---:|---|---:|
| 8 | $L S$ | 2 |
| 33 | $L B$ | 22 |
| 73 | $L (H A A)$ | 59 |

For the first return, give $S$ the three displayed inputs with $x=S$. The $H$ instruction produces $H(D_3 S)(L B)$ with the remaining stack. One further $H$ instruction exposes $L B$. For the next return, after $L$ forwards to $B$ we use the fifteen-step $D_3$ rule to expose $S$ again. Its first argument is now $H(F(D_3 S))$ and the next two are $H A,A$. Two more $H$ instructions expose $L(H A A)$.

The exact calculation is conditional on reaching $L$ with an operand. It gives no induction that the next operand will keep returning to $L$. A large reserve alone does not determine where control goes. This is the missing step.

Run `python3 diagonal_frames.py` to check every generated argument through $D_7$, the 24 arguments of $L$, and all three checkpoints against the lifted source. Calculations ran on the authorized backup after goblin timed out. The recurrence above holds for all positive $n$. The finite checkpoint experiment contributes no verdict to the lookup.
