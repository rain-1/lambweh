# A box remembers the previous word

*Lambweh note 193 · [Recognizer and finite checks](../box_feedback.py)*

    0100011010000110000111000000111110011100111010
    (λd. d d) (λx. x (λy. x (λz u. x (z (z u)))))

This is row 29 in the 33-case specialist panel after the extended CTL pass. **It reaches a lambda in six weak-head contractions but never reaches a head normal form.** In particular it has no full β-normal form. The unused binder $y$ makes an infinite path of arbitrary contractions insufficient. The point of the proof is to show that an infinite sequence of *particular* contractions makes strict progress against any proposed finite head cost.

## Words

Fix $k\ge 1$. Write $K(t)=\lambda v.t$ for a fresh $v$, and define

$$
 D(X)=\lambda z u.X(z^{[k]}u),\qquad
 F=\lambda x.x\,K(x\,D(x)).
$$

Here $z^{[k]}u$ means $k$ nested applications of $z$ to $u$. Our input is $(\lambda d.d\,d)F$ at $k=2$. Use ordinary β reduction, no η. Define a word as any nonempty composition of letters $F$ and $D(X)$, where $X$ is itself a word of smaller construction depth. Use any composition node $\lambda a.X_1(X_2(\cdots(X_m a)\cdots))$ with $m\ge 2$ and previously constructed words $X_i$. Thus both binary compositions $X\circ Y$ and flat lists with their own single binder are allowed. The top-level letters of a word are the concatenation of the top-level letters of its constituent words, stopping at $F$ or a box.

**Claim.** $F\,R$ has no head normal form if $R$ is a word with an occurrence of $F$ under zero or one box $D$. This includes $R=F$. It also includes $R=D(F)$, the first interesting checkpoint of the displayed program. Indeed

$$
  F\,F\to F\,K(F\,D(F))\to^* F\,D(F).
$$

For the weak-head count the source contracts once to $F\,F$. Three more contractions give $F\,D(F)$. In two further steps, $F$ supplies its argument to $D(F)$ and $D(F)$ exposes its second binder.

## Passing the demand

Head reduction continues under leading lambdas and stops at a variable with any number of arguments. Let the head cost be the number of contractions until that point, whenever finite. A term with a full β-normal form has finite head cost by standardization.

Two facts justify the calculation.

1. Compatible β contractions cannot increase a finite head cost. Use [the parallel argument of note 109](109-stack-induction.md) under the leading lambdas. More explicitly, induct on the cost for a single parallel β reduction. At zero the variable spine persists. Otherwise the leading lambdas persist, and the step either contracts the head redex or retains it. In the first case its result is a parallel reduct of the head successor by compatibility with substitution. In the second case taking one head step gives such a parallel reduct. Thus the respective cost bounds are the old cost minus one, and the old cost. Individual contractions are parallel steps.
2. Every word $W$ forwards an arbitrary marker $t$ in $W\,t$ to head position with some stack in a finite number of head steps independent of $t$. Extra initial stack entries are allowed. A copy of the marker can occur in the resulting stack. For $F$ this is its defining rule. For $D(X)$ take the next operand $u$, opening the binder if necessary. Its body is $X(t^{[k]}u)$. The induction hypothesis for $X$ exposes $t^{[k]}u$, which has $t$ at the head since $k\ge1$. Composition uses both forwarding statements in turn. We stop before inspecting the marker.

Consequently, in a chain of word applications with $F\,R$ at its inner end, contracting that particular redex **strictly** decreases finite head cost. Run the forwarding calculation with a fresh marker in place of $F\,R$. Putting back $F\,R$ or its contractum takes exactly the same number of steps to expose that marker. In the former case the head must now spend a contraction on $F\,R$. In the latter the resulting stack already has all copies of the marker contracted. Fact 1 bounds the cost of the latter continuation by that of the former after its extra step.

## The stack machine

A stack $L$ is a list of word letters acting on an operand $R$, with the **rightmost** letter acting first. It denotes nested ordinary applications. When a composed word acts on an operand, contract the composition node on that operand to expose its constituent calls, as in $(X\circ Y)t\to X(Y t)$. This operation never needs a backwards β step or a change of parentheses inside an unapplied abstraction.

A box $D(X)$ acting on an ordinary word $Y$ gives a new word
$$
     D(X)\,Y\to \lambda u.X(Y^{[k]}u).
$$
This is precisely the composition of $X$ followed by $k$ copies of $Y$, with the arguments nested on the right. In particular this operation preserves the **last letter** of $Y$ and places every top-level letter of $X$ into the result.

Suppose the stack is $L\,F$ and the operand is $R$. By fact 2 we can fire $F$ on this operand with strict progress. We now have $L$ acting on

$$
      R\,K\big(R\,D(R)\big).
$$

Flatten the **outer** $R$ into the stack, giving the list $L\,R$ with operand $K(R\,D(R))$. Proceed right to left until an $F$ is met or the list is exhausted, using

$$
 D(X)\,K(t)\to^* K(X\,t),\qquad F\,K(t)\to^* t .
$$

The first law uses only that $k$ is positive. One outermost $K(t)$ in the iteration erases everything following it. If there is no $F$ left to consume $K$, open the leading unused lambda. That does not change head cost.

For clarity, let $V$ be the longest suffix consisting of boxes alone in $L\,R$. Write $\pi(V)$ for the concatenation of their contents in order. Write $P$ for the prefix left after removing $V$ and the last $F$ preceding it, or the empty list if no $F$ was present. Flattening the newly applied words gives the next configuration

$$
   \underbrace{P\,\pi(V)\,R}_{\text{stack}}\quad;\quad
   \underbrace{D(R)}_{\text{operand}}.
$$

The crucial fact is that a **second** copy of $R$ is still at the end of the stack. Now let the rightmost boxes act on the operand by the ordinary-word rule until the next $F$.

## The two cases

We began at $F\,R$ with $R$ having an $F$ under at most one box. We show that another such call is reached.

* If $R$ has a top-level $F$, the stack copy of $R$ guarantees a next $F$. The new operand ends with $D(R)$, since each intervening box preserves its last letter. The old top-level $F$ is now one box deep.
* Otherwise $R$ consists entirely of boxes, one of them $D(Q)$ for a $Q$ containing a top-level $F$. Then $R$ is a suffix of $V$. Thus $\pi(V)$ places a top-level $F$ into the stack. Before reaching any such $F$ the scanner must process the entire stack copy of $R$, including $D(Q)$. That letter places $Q$ into the operand. All subsequent box actions preserve at least one copy, so the new operand has a top-level $F$.

All scans are finite. Each complete round would strictly decrease a finite head cost, which proves the claim. In particular an arbitrarily large number of crossing copies needs only one remembered fact, namely whether an $F$ is visible now or can be exposed one level later.

## Reproduction and limits

Run `python3 -BO box_feedback.py`. The checker recognizes the source, checks the elementary substitutions on opaque names and the weak-head count at $k=1,2,3,5,20$, and includes negative controls. The general proof above is handwritten. The matcher checks binary composition in the starting operand and also accepts arbitrary trailing arguments after $F\,R$, since a head-normalizing application would require its operator to have a head normal form. This last assertion follows by following the operator's head steps until a lambda appears and noting that substituting an argument preserves its head contractions under binders. It is also [the lemma `H.fn`](https://github.com/rain-1/lambweh/blob/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC/Head.lean) in the census library.

The test is sufficient. It makes no prediction about operands with every $F$ at depth two or more, general erasers, or the size of any normal form. A miss does not establish termination.
