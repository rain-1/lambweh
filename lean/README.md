# Kernel-checked halting classification for small BLC terms (Lean 4, core only)

Question: does a closed binary lambda calculus term have a full beta-normal form (no eta)?

    cd lean && lake build
    lake build survey && .lake/build/bin/survey 28 100 20 6   # untrusted search for unsettled terms

## Proved

`BLC.Bound24.closed`: for every closed `t` with `size t ≤ 24`, `diverges 100 t = false ↔ WN t`.
(`full` also covers open terms with `size + 2 * fvb ≤ 24`.) Axioms: propext, Classical.choice, Quot.sound.
No sorry, native_decide or unsafe. 43 bits is NOT proved.

## Method

- `Core.lean`: confluence, and an inductive leftmost-normalization predicate equivalent to `WN`.
- `Head.lean`: a head reduct whose spine holds an instance of an earlier term never normalizes.
- `Decide.lean`: `classification` for any bound. Variables, lambdas, neutral applications and terms with a
  length-reducing redex follow by induction. The kernel only checks head redexes in which no redex shrinks.
  Certificates: bounded evaluation, cycle search, head-loop search.

## Open for higher bounds

The certificates leave 2 terms at 25 bits, the first being `0100011010000110000111010`
(its argument grows by eta expansion each round), so a family induction is needed.

## Cost (i7-1185G7, one core, 25 Dec 2026)

Clean proof build about 19 s. Kernel time for enumeration plus bounded evaluation only: 1.8 s (20 bits),
6.7 s (22), 17 s (24), 63 s (26), over 200 s (28, timed out). Growth is about 2x per bit, so 43 bits needs
roughly a thousandfold faster kernel check, split over files, as well as certificates for every diverger family.
Hard terms (head redex, nothing shrinks) by total bound, from a separate C++ count: 159 (24), 1,919 (28), 6,711 (30),
74,349 (34), 824,164 (38), 2,718,312 (40); over 8 million counted through length 39 of the 43 bound before memory ran out.
Untrusted survey at 28: 1,919 hard terms, 1,797 halt, 111 loop, 11 unsettled.
