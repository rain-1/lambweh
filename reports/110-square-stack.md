# A stack that gains a square every round

*Lambweh note 110 · Row 26 of the [32 remaining 45-bit programs](../results/fans/remaining45.csv)*

    010001101000011000011100000010111010011110110

    D x = x x
    F x = x (H x)
    H x y = x (B y)
    B y z w = z w (y z)
    program = D F

Here $H x$ abbreviates a captured lambda and $B y$ a pair of lambdas. The source reaches its first unapplied lambda after **six** call-by-name β-contractions. Give it **one arbitrary argument** and it never reaches another weak head. With a fresh variable as argument this proves divergence under the lambda, hence no full β-normal form. In particular we need no theorem about the evaluation of the argument itself.

The machine counts pending operands at the head $F$, including its first operand. A checkpoint starts with two. The next ones have

$$ 3,\quad 7,\quad 16,\quad 32,\quad 57,\quad 93,\ldots $$

The increments are exactly the squares. A proof has to explain why an unknown operand never gets control, even though the machine keeps passing it around.

## A family and its checkpoints

Allow $H x y=x(B^r y)$ for any positive integer $r$, where $B^r$ means repeated prefixing, and allow $B y z w$ to append $e\ge0$ further operands after $z w(y z)$. These can be any fixed expressions in the three parameters and closed constants. We suppress these trailing operands in the proof and count them at the end. Use left-associated application, nearest operand first, and the head rules above without η.

$$ V_0=H F,\qquad V_{n+1}=B^{r(n+1)}(H V_n). $$

From $F F$ the first two checkpoints follow immediately.

$$ F F \to F V_0 \to V_0(H V_0) \to F V_1 . $$

With no other input $F V_1$ reaches a partially applied $B$. For the actual bits the six contractions are one for $D$, two for $F$, one for the captured $H F$, one more for $F$, and one for the first of the two remaining binders of $B$. For the divergence proof append a single operand $b$.

## How many arguments can be forwarded?

A word is a chain of unary $B,H$ ending at $F$. Its credit is its number of $B$ letters. For any such word $w$, call $w(B^k t)$ with $k\ge1$ a token with that credit. **A token of positive credit can forward any argument $c$ to the head, leaving another token of credit one less as its first operand.**

Indeed write $w=H^a(B w')$ and $l=k+ra$. Then

$$
\begin{aligned}
w(B^k t)c &\to^* (B w')(B^l t)c\\
 &\to (B^l t)c(w'(B^l t))\\
 &\to c\,(w'(B^l t))\,((B^{l-1}t)c).
\end{aligned}
$$

There are exactly two $B$ instructions. The new token is $w'(B^l t)$. The last operand and any additional operands stay behind it. The statement says nothing about a token with zero credit.

## Why the credit lasts long enough

Start $F V_n b$ for $n\ge1$, with an arbitrary untouched tail. Write $a=H V_n$. The first step gives $V_n a b$. Traverse the outermost $rn$ letters $B$ of $V_n$ one at a time. Whenever the remaining word is $B w$, the head steps are

$$ (B w)a b\to a b(w a)\to V_n(B^r b)(w a)\to^* w a\,p\,q . $$

The forwarding lemma supplied $p$, a token with $\#B(V_n)-1$ credit, and a trailing operand $q$. On the next pass use $p$ in place of $b$. Each pass **refreshes** the credit, gains one operand and executes three $B$ instructions.

The next letter is $H$, leaving $V_{n-1}(B^r a)$ with that last token nearest. Throughout this remaining traversal the first argument is $d=B^k a$ with $k\ge1$. Each $H$ adds $r$ to $k$. Each $B$ now uses a token $p$.

$$ (B w)d p\to d p(w d)\to p(w d)((B^{k-1}a)p)\to^* w d\,p'\,q'\,((B^{k-1}a)p). $$

This pass **spends** one credit, gains two operands and executes four $B$ instructions. The supply is sufficient because

$$ \#B(V_{n-1})=r n(n-1)/2\le\#B(V_n)-1. $$

The entire word has $n+1$ letters $H$. Thus when $F$ is reached its first operand is $B^{r(n+1)}a=V_{n+1}$, with at least one further operand. This closes the induction. Every segment is a nonempty finite sequence of saturated head instructions. No step demands anything from the old tail.

## Counting the surplus

Each $B$ instruction also adds $e$ unused operands. Hence the stack gain is

$$ rn(1+3e)+\frac{rn(n-1)}2(2+4e)=rn^2+er(2n^2+n). $$

For the original $r=1,e=0$, checkpoint $n\ge1$ has $2+(n-1)n(2n-1)/6$ operands. This counts arguments in the displayed machine, not syntax nodes or ordinary β-steps.

## Scope and replay

[The recognizer](../stack_induction.py) checks for an entry at $F F$ and matches the lifted definitions, counting wrappers and surplus operands. With a pending argument it certifies weak-head divergence directly. Without one it certifies full divergence by the fresh-variable test. The derivation is a human proof with a syntactic family recognizer. Arbitrary permutations of the forwarded arguments would require a new proof.

Run `python3 -m unittest test_stack_induction.StackTests.test_credit` for direct checks of five returns at each of six parameter settings and a changed operand that must fail recognition. Run `python3 stack_induction.py` to replay the actual input alongside the [other decisions](109-stack-induction.md). The finite checks are regressions. The credit inequality proves all rounds.
