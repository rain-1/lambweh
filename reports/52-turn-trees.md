# Four tree rules for two open programs

*Lambweh note 52 · A necessary and sufficient condition for full normalization*

Two of the [four remaining questions](../results/open44.csv) reduce to a machine with a stack and four kinds of finite trees. It needs no variables, binders or substitutions after a short initialization. **A program has no normal form if and only if the machine's total number of leaves is unbounded.** This gives two precise growth problems. The runs below do not decide either one.

| Name | Row in the [original list](../results/frontier44.csv) | Input |
|---|---:|---|
| Left | 9 | `01000110100001011000011100000011110011011010` |
| Right | 13 | `01000110100001100110000111000000111100110110` |

Both halt at weak head. Both reduce in one contraction to F F. The following laws are checked on fresh symbols. D and S denote literal abstractions.

    Left     F x → x (H x) x
    Right    F x → x (x (H x))
    Both     H x y → x (D y)
             D u = λa b.u (b a)
             S(u,v) = λb.u (b v)

## The machine

The leaf is A = H (H F). The unary nodes are D and E, with E u = H (D u). The binary node is S. Write J(y) = S(D y,E(D y)). A state consists of a current application x y and a stack of trees waiting to be applied to the answer. If the stack reads p then q from the top, the whole expression is q (p (x y)).

| Function x | Operand y | Action |
|---|---|---|
| S(u,v) | y | Push u and continue with y v |
| D u | y | Return S(u,y) |
| E u | y | Return S(u,D y) |
| A | y | Return S(y,J(y)) on the left, S(D y,J(y)) on the right |

A return with an empty stack finishes the calculation. Otherwise pop p and continue with p applied to the returned tree.

The first three rules follow by direct contraction. For the fourth, A y reduces to F (D (D y)). Put w = D (D y). Then w (H w) reduces to J(y). On the right the remaining call is w J(y), giving S(D y,J(y)). On the left it is J(y) w, reducing to D y (w (E (D y))) and then to S(y,J(y)).

## Why stopping decides the original question

Every transition makes positive beta progress, possibly under a pending application. These are λI terms, meaning every binder uses its argument. By [the λI argument](34-nonerasing.md#the-permission-to-look-anywhere), an infinite run excludes a normal form.

Conversely **every single tree has a normal form**. If u and v normalize, u (z v) normalizes for a fresh variable z. Normalize the two parts first. If the head of the normal form of u is a lambda, substitution replaces a bound variable by a variable-headed expression. That cannot create a redex. This proves closure under S, and the same argument works for D. Applying E u to a fresh z gives S(u,D z), which normalizes. Applying A to a fresh z gives the corresponding tree in the table using only z, S, D and E. In either case normalization of the application implies normalization of its function by λI. Induction now covers all trees. Thus a finite return suffices, even though the implementation never reads back the full normal form.

This is where the order b a in D matters. With a b instead, the argument substituted above might itself reduce to a lambda. The argument does not settle the other two rows.

## Count leaves, including the stack

Count with multiplicity, even when the implementation stores identical subtrees once. Let M be the number of A leaves and W the sum of node weights with

    A ↦ 0       S ↦ 1       D ↦ 2       E ↦ 4.

An S, D or E step preserves M and decreases W by exactly one. An A step replaces one leaf and a tree with m leaves by three copies of that tree inside constructors. The change in M is **2m − 1**, always positive. An infinite computation therefore requires infinitely many A steps and unbounded M. Conversely a finite run has a finite maximum M. A large M at one instant gives no divergence verdict.

There is also a conditional lower bound. A tree with m leaves has at least m variable occurrences in its beta-normal form. For S(u,v) the fresh variable-headed substitution above retains at least the sum of the two counts because no argument is erased. D preserves at least the count of its child. For E use E u z →* S(u,D z). Applying a normal form to a fresh variable adds at most one occurrence, and D z has at least one. A has a nonempty normal form. Induction proves the bound. If a run ever returns, the final tree has at least as many leaves as at every earlier point.

## Reconstructing the initial states

[The implementation](../turn_trees.py) starts at F F. During initialization it applies the first three defining laws, writing H (H F) as A and H (D u) as E u. The left F law temporarily needs a pending right operand. At the first state containing only the four tree constructors, every pending operand is on the left. Here are the same states in closed form, with application outside the constructors left associative.

For **Left**, put

    P = S(A,E A)                    U(y) = S(y,J(y))
    T = S(P,S(P,S(D P,D(D(E(J(P)))))))
    Q = U(U(S(A,D(D T))))           Z = E(D Q)

After 40 actions the remaining expression is Q (S(Q,S(Q,S(Z,Z))) J(Q)). It has 693 leaves.

For **Right**, put

    P = S(A,S(A,E A))               R = S(P,E P)
    Q = S(P,R).

After 13 actions the remaining expression is P (Q (Q (D R))). It has 27 leaves.

## Finite experiment on goblin

After one million further transitions per input, the following are reproducible. The lower bounds on variable occurrences apply **only if a normal form exists**.

| Program | A steps | Pending trees | Distinct trees and temporary nodes interned | Conditional lower bound |
|---|---:|---:|---:|---:|
| Left | 27,928 | 218,343 | 523,015 | 2^585 |
| Right | 44,451 | 151,382 | 623,470 | 2^2544 |

    python3 -m unittest test_turn_trees
    python3 turn_trees.py --steps 1000000 \
        01000110100001011000011100000011110011011010 \
        01000110100001100110000111000000111100110110

The tests reconstruct both initial states and check the two weight changes over finite prefixes. A resource limit returns unknown. One possible route to divergence is to prove that the stack always supplies another use of A. The stack can shrink, so its observed average growth does not establish that claim.
