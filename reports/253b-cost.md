# Counting a demanded prefix without expanding it

*Lambweh note 253b · [replay](../cost253.py)*

**If row 345 reaches a lambda by ordinary unshared call by name, it takes more than 2^4096 head β contractions.** Its weak-head and full-normalization questions remain open. No size bound for a normal form follows from this estimate.

    01000110100001011000000111100000011110011011010
    (λx.x x) F

    F x = x H(x) x
    H(x) a b = x V(b)
    V(b) c d = b (d c)

Use two additional explicit closures D(x) b = x V(b) and C(b,c) d = b (d c). Compile terms to a shared graph with these five kinds of abstraction and ordinary application @. The auxiliary operation app(x,y) constructs an application while simplifying the following cases recursively.

    H(x) y     → D(x)
    V(b) c     → C(b,c)
    D(x) b     → x V(b)
    C(b,c) d   → b (d c)

Each simplification is a compatible β contraction. The C case may simplify the internal application d c. This is why we do not count every shortcut as demanded work.

## A reusable cost judgment

Store a pair (v,j) for a closed graph node x when x reduces by a sequence of compatible contractions to the abstraction v. Require that for any pending stack S on which x returns, its weak-head cost is at least j plus the weak-head cost of v on S. Here cost counts contractions of the leftmost head redex up to the first lambda with no arguments pending.

An abstraction gives itself at cost zero. For an application y z use the following derivation.

1. Obtain the judgment (op,j) for y with the additional operand z pending.
2. Spend one forced contraction of op z. If op is F, construct z H(z) z with app. Otherwise app(op,z) performs the contraction and any shortcuts. Call the resulting term q.
3. Obtain (v,k) for q. Return (v,j+1+k) for y z.

This proves the judgment by induction on completed derivations. The pending operand forces the first contraction in step 2. Further shortcuts can only decrease finite weak-head cost by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Nonnegativity also shows that a finite source cost bounds the cost recorded in **every** subderivation we start. This remains true when the parent computation has yet to complete. Only the operator and its demanded continuation are queried. A large judgment buried in an unused argument would have no such implication.

## Finite witness

Run `python3 -B cost253.py` with assertions enabled. The graph starts at F F after the source's first contraction. A demanded judgment crosses the threshold after 429,380 nodes have been interned with 136,979 entries already stored. Its cost has 4,097 binary digits. Together with the opening contraction this proves the strict bound. The cache reuses a derivation while adding its unshared cost on every use. Explicit continuation frames keep the long chain of unfinished derivations off the interpreter's call stack.

The estimate is a finite computation with a handwritten soundness argument. The outstanding challenge is to recognize the pattern of unfinished calls that keep demanding increasingly expensive subderivations.
