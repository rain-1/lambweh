# Kernel-checked halting classification for small BLC terms (Lean 4, core only)

Question: does a closed binary lambda calculus program have a full beta-normal form
(reduction anywhere, no eta)? This directory answers it in Lean for every program of at most **30 bits**.

    cd lean && lake build            # toolchain pinned in lean-toolchain

## Theorem

For each `N` in 25..30, `Bounds/BN/Main.lean` proves

    theorem BLC.BoundN.closed (t : Term) (hc : fvb t = 0) (h : size t ≤ N) :
      diverges 200 t = false ↔ WN t

`size` is the BLC bit length, `fvb t = 0` means closed, and `WN t` means some beta reduction of `t`
reaches a normal form (`BLC/Core.lean`). `diverges` is an explicit function (`BLC/Decide.lean`), with no
classical choice in it. It is not a practical program on every input: on a growing non-halting term its
bounded evaluator can take astronomically long. The theorem is about its value.

Every `closed` theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. There is no
`sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by` or `extern`.

The trusted part is the Lean kernel and the definitions of `Term`, `Beta`, `Red`, `Normal`, `WN`,
`size` and `fvb`.

## Results

Clean kernel check on an Intel i5-9400F (6 cores, 16 GB), Lean 4.37.1, 25 December 2026.
Each time is for one bound after the core library is built.

| N | closed programs ≤ N bits | head redexes checked | certified divergers | generate | kernel check |
|---:|---:|---:|---:|---:|---:|
| 25 | 33,382 | 282 | 22 | <1 s | 5 s |
| 26 | 60,847 | 553 | 49 | 1 s | 7 s |
| 27 | 107,993 | 983 | 60 | 1 s | 11 s |
| 28 | 197,263 | 1,919 | 122 | 3 s | 18 s |
| 29 | 353,623 | 3,502 | 244 | 16 s | 32 s |
| 30 | 647,463 | 6,711 | 454 | 53 s | 56 s |

The head-redex and diverger counts include the open terms the induction needs (`size + 2 * fvb ≤ N`).
31 bits and above is **not** proved.

## Method

- `BLC/Core.lean`: confluence, and an inductive leftmost-normalization predicate equivalent to `WN`.
- `BLC/Decide.lean`: `classification` for any bound. Variables, lambdas, neutral applications and terms
  with a length-reducing redex follow by induction on length. The kernel only checks head redexes in which
  no redex shrinks, using a verified enumerator written for kernel speed.
- `BLC/Head.lean`: a head reduct whose spine holds an instance of an earlier term never normalizes.
- `BLC/Reg.lean`: divergence certificates. A path through the evaluation graph, then one of: a head loop,
  a looping spine element, a graph cycle, a cycle up to renaming of free variables, an application-closure
  invariant, or a tree-grammar invariant with evaluation lemmas. A search tree indexes them.
- `Gen.lean`: untrusted search. It finds certificates and writes the sharded files under `Bounds/`.
  Nothing it emits is trusted; the kernel checks all of it.

## Reproduce or extend

    lake build BLC gen
    ./climb.sh 25 30        # regenerate and check each bound, stopping at the first failure

`climb.sh 31 31` is the next step and has not been run. Certificate search and kernel time both grow by
roughly 2 to 3 times per bit here. A separate count (`tools/count_hard.cc`) gives 74,349 head redexes at
34 bits, 824,164 at 38 and over 8 million before reaching 43, so 43 bits needs much more than this design
on one small machine.
