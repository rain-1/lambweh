# A 45-bit holdout adds an exponential to its own index

*Lambweh note 143a · Row 2 of the [six 45-bit full questions](../results/composition/remaining45.csv)*

    010001100110100000000111100101111010011110110

Put $F=\lambda x y z.x\,((x\,z)\,(x\,y))$. The input $(\lambda x.x\,(x\,x))\,F$ reaches a lambda after two call-by-name head β steps. **It has no full β-normal form.** We will find a copy of the same problem beneath binders. Between consecutive copies an index grows by the recurrence

$$
i_0=0,\qquad i_{n+1}=i_n+2^{i_n+1}.
$$

That gives $0,2,10,2058,2058+2^{2059},\ldots$. The index measures the height of a particular nested expression in our reduction. It is neither the number of β steps nor a prediction about the exact shapes visited by normal order.

## One induction with arbitrary payloads

Use ordinary capture-avoiding β reduction, including under lambdas, with no η. Applications associate to the left. Define a layer $L_s(t)=F\,t\,s$. A tower of height $i$ above $t$ is any $i$ nested layers with base $t$. Write $X_i$ for such a tower above $F$. The payloads $s$ may differ at every level. They may even contain unevaluated copies of the entire calculation.

**Lemma.** For every $i$, $X_i\,z$ reduces in finitely many β steps to $F\,W$ where $W$ is a tower of height $d_i=2^i-1$ above $z$. No reduction inside $z$ is required.

At zero this is $F\,z$. At the next level write $X_{i+1}=F\,X_i\,s$. Then

$$
X_{i+1}\,z \to^* X_i\,((X_i\,z)\,(X_i\,s)).
$$

Use the induction hypothesis on the inner $X_i\,z$, obtaining $F\,W$. The operand of the outer $X_i$ is now $F\,W\,(X_i\,s)$, a tower with one more layer than $W$. Apply the induction hypothesis to the outer $X_i$. It contributes $d_i$ new layers around this operand, giving $d_{i+1}=2d_i+1$. The argument uses no property of the payload $X_i\,s$.

## The feedback step

Start with $F\,(F\,X_i)$. Reducing under its first two lambdas produces

$$
\lambda s\,t.\ F\,X_i\,((F\,X_i\,t)\,(F\,X_i\,s)).
$$

The two parenthesized pieces are towers of height $i+1$ over $F$. Apply the lemma to the left tower acting on the right one. This produces $F\,X_j$ where $j=(i+1)+d_{i+1}=i+2^{i+1}$. In the body we therefore have

$$
F\,X_i\,(F\,X_j)
\to^* \lambda u.X_i\,((X_i\,u)\,(X_i\,(F\,X_j))).
$$

Apply the lemma just to $X_i\,(F\,X_j)$. The answer is $F$ applied to a tower above $F\,X_j$. At height zero this is exactly $F\,(F\,X_j)$. At positive height the innermost layer is $F\,(F\,X_j)\,p$ for some payload $p$. **Either way the next problem occurs as a literal subterm.**

This gives infinitely many genuine β contractions by repeatedly entering that occurrence. The input after one step is $F\,(F\,F)$, our starting case $i=0$. Every binder is used, so by the [nonerasing theorem](34-nonerasing.md) the infinite reduction excludes a normal form. This last hypothesis matters. An enclosing erasing lambda could otherwise discard the entire computation.

## A decision procedure for an infinite family

The [matcher](../tower_feedback.py) accepts a closed, three-binder operator satisfying

$$
F\,x\,y\,z=x\,((x\,z)\,A(x,y,z)),\qquad A=x\,P
$$

where $A$ contains $x\,y$ as a subterm. The motivating example has $P=y$. The family includes $P=x\,y$ and arbitrarily many additional applications of $x$ around that payload. We test by opening the binders with distinct opaque atoms, so occurrences captured by a local binder cannot impersonate the required parameters.

The lemma allows the final payload $A$ to be arbitrary. In the first half of the feedback step, $A(F\,X_i,s,t)$ has the form $F\,X_i\,p$, another height-$i+1$ tower. In the second half $A(X_i,F\,X_j,u)$ contains the required $X_i\,(F\,X_j)$. This proves the same induction throughout the family.

At each of the first eight head contractions, including the initial term, the matcher looks for a subterm $F\,(F\,X_i)$ in a nonerasing reduct. Finding one excludes a normal form there. Confluence transfers that verdict back across the finite prefix. It makes no weak-head claim. The bounded prefix and syntactic form of the law limit coverage.

[Four distinct full goals](../results/swarm/feedback.txt) cover eight sources at 45, 47, 49 and 50 bits. [Five questions remain](../results/swarm/specialist45.csv) on the older 45-bit list. The reduction and recurrence above are mathematical proofs. The following commands check discovery and the finite hypotheses.

    python3 -m unittest test_swarm.Feedback
    python3 swarm.py
