# A binary countdown on an infinite branch

*46-bit specialist 14, row 48 of the [panel](../results/round218/remaining46.csv) · [Symbolic replay](../full225.py)*

    0100011010000001011100011100001011011001111010
    (λd.d d) (λx y.x (λw.x) (λz.z y (x z)))

**The term reaches head normal form but has no full β-normal form.** Its Böhm tree has a branch which, after an initial fourth child, repeatedly takes the third child and occasionally takes the fourth. The distances between successive fourth children are exactly 3, 7, 15, 31, … . The computation counts down in binary twice before adding another digit.

## Reading a branch

Use leftmost head reduction under binders, without η. Write $t ↝ u$ when $u$ occurs as an immediate operand of the free or bound variable exposed at the head of $t$, underneath any leading lambdas. In particular every finite β-normal form for $t$ would contain the normal form for $u$ as a proper subtree. This follows by standardization and confluence, since no reduction can erase an operand of the exposed variable. We can therefore refute full normalization with an infinite chain of such choices. The chosen operands themselves may reach head normal form rapidly.

Write $F$ for the second abstraction in the source and put

    K(x)    = λw.x
    G(x,y)  = λz.z y (x z)
    F x y   →* x K(x) G(x,y)
    x₀      = G(F,a)
    xᵢ₊₁    = F K(xᵢ)
    Eᵢ(t)   = G(K(xᵢ),t)

Here $a$ names the first binder exposed by the source. All other binders are fresh. In the displayed calculations we occasionally contract K inside a pending operand before resuming head reduction. Such compatible steps preserve the normal form if one exists. The replay checks the selected operands directly by head reduction without these shortcuts. Write $[i,j)$ for the composition $Eᵢ … E_{j-1}$, smallest index outermost, acting on the term immediately to its right. Write $R(t)=F\,t$.

Starting with the source applied to fresh $a,b$ amounts to exposing its first two binders. With $J=G(K(F),x₀)$ the head calculation, suppressing trailing operands once irrelevant, is

    F F a b →* F J b →* J F G(J,b)
            →* F x₀ F G(J,b)
            →* x₀ x₁ G(x₀,F) G(J,b)
            →* x₁ a (F x₁) …
            →* a a (K(x₀) a) (F E₀(a)) (F x₁) …

Thus child four gives $R(x₁)$. All subsequent nodes we select have the form $F\,t$, exposing one fresh binder before the variable appears.

## Two useful projections

For $i≥1$, $xᵢ\,u$ exposes $a$ with exactly three operands, the third being $R([0,i)u)$. Indeed $x_{j+1}\,u$ reduces to $x_j\,E_j(u)$ and $x₀\,E₀(v)$ reaches $a\,v\,(K(x₀)\,a)\,(F\,E₀(v))$. Extra operands remain in their order.

Also, for all $i≥0$ with fresh $b$,

    F Eᵢ(u) b →* Eᵢ(u) K(Eᵢ(u)) G(Eᵢ(u),b)
              →* Eᵢ(u) xᵢ G(Eᵢ(u),b)
              →* xᵢ u (K(xᵢ) xᵢ) G(Eᵢ(u),b).

At index zero the last line continues to $u\,a\,(F\,u)\, …$. These identities imply the following branch instructions. Every arrow selects child three except the last, which selects child four.

    R(xₙ)          ↝ R([0,n) K(xₙ))                    n ≥ 1
    R(E₀(Eᵢ(u)))   ↝ R(Eᵢ(u)) ↝ R([0,i) u)           i ≥ 1
    R(E₀(K(xₙ)))   ↝ R([0,n) xₙ₊₁)                    n ≥ 1
    R(E₀(xₙ₊₁))    ↝ R(xₙ₊₁)                           n ≥ 1

In the second line $Eᵢ(u)\,a$ exposes $a$ with two operands, so the following $F\,Eᵢ(u)$ lands in position three. In the third line $K(xₙ)\,a$ leaves $xₙ$ acting on $F\,K(xₙ)=xₙ₊₁$. In the last line $xₙ₊₁\,a$ emits three operands, leaving $F\,xₙ₊₁$ in position four.

## Why the gaps double

Starting at $R(E₀(W(t)))$ with $W$ a word of positive indices, the second line replaces its first index $i$ by $1,2,…,i-1$ in two choices. The sum of $2^{i-1}$ over the word drops by exactly one. For the increasing word $[1,n)$ this sum starts at $2^{n-1}-1$. The word stays increasing, so these are precisely the sets of occupied bit positions of successive integers counting down to zero.

After the first arrow we empty this word, take the third line, empty it again and take the fourth line. The total is $1+2(2^n-2)+1+1=2^{n+1}-1$ choices from $R(xₙ)$ to $R(xₙ₊₁)$. This proves the claimed infinite branch by induction. It neither describes all branches nor claims weak-head divergence.

Run `python3 full225.py` with assertions enabled to check the symbolic prefix reductions and independently replay the first eight blocks on raw de Bruijn syntax. Negative integers act as rigid free atoms. The induction above supplies the unbounded step.
