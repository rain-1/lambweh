# A two-bit edit takes a trillion digits off the clock

*Lambweh note 146 · A guided collection of tiny closed programs*

Try a puzzle. The two 49-bit strings below differ at just positions **8 and 11**. Both normalize to the six bits `000010`.

    0101000010000001011000000111001110011101010000010
    0101000110100001011000000111001110011101010000010

The first needs **two** ordinary β contractions. The second takes a number of contractions with **2,295,533,577,842 decimal digits** just to expose its first lambda.

Call the identity $I=\lambda z.z$ and write $K=\lambda u.I$. Put $C_3=\lambda f z.f(f(fz))$ and $F=\lambda x.x\,C_3\,x$. The short computation is $K\,(\lambda u.F)\,K\to I\,K\to K$. Its enormous operand never gets called. The other source is $(\lambda x.x\,x)\,F\,K$. The answer comes from a fixed point, $F\,K\to K\,C_3\,K\to I\,K\to K$. But if we supply something that takes $t$ steps to return $K$, the computation uses it twice and costs $2t+3$. [The exact clock](134-fixed-clock.md) explains how the numeral triggers more than seven trillion iterations.

## What happens if we flip other pairs of bits?

[All 92 valid closed neighbours](../results/clock49.csv) of the second input have known answers. We tried all $\binom{49}{2}=1,176$ pairs. A [parity argument](141-neighbours.md) shows that there are no one-bit neighbours. The flips column counts from one at the left. The examples below use normal order from the original source through all lambdas and rigid operands. We count the full unshared tree, without η.

| Bits flipped | To first lambda | Full β steps | Output |
|---|---:|---:|---|
| 2, 6 | 0 | 0 | Already normal, 49 bits |
| 2, 11 | 0 | 2 | $K$ |
| 8, 11 | 2 | 2 | $K$ |
| 18, 24 | 141 | 141 | $K$ |
| 19, 34 | 8 | Diverges | None |
| 24, 28 | Diverges | Diverges | None |
| 32, 44 | 56,684,764 | 170,054,241 | $I$ |

Of the 92, **30** diverge before returning a lambda, **five** return a lambda with no full normal form, and **57** normalize. Eighteen neighbours reach the very same $K$ as the original clock. They take between two and 141 full steps. A small edit of the encoding can change how the whole program parses.

The last row supplies the smallest possible closed output, $I=$ `0010`. Among the 57 normalizers this is the only one requiring over 141 steps. The [saved interval](../results/sweep/extra49.json) already gives the exact weak-head time. Here the [closure counter](../normal_size.py) also measured the full cost using 393,352 memo entries. The other 56 measurements agree with a second implementation using substitution.

## A bigger answer in fewer steps

    010001101000010110000001110011101010

This 36-bit program gives **1,441,774 output bits** in **127,225** ordinary steps. Let $C_2=\lambda f z.f(fz)$ and $H=\lambda x.x\,C_2\,x$. Applying the duplicator to $H$ gives $H\,H$, which reduces to $C_{16}\,H$. The normal body begins with one variable. Each of the 16 rounds replaces the previous body $T$ by $T\,C_2\,T$, doubling its length and adding 20 bits. The two outer lambda bits are counted at the end. See [the calculation](136-five-copies.md) for what happens at five copies.

    010001010101101010101000010110000001110011101010

This 48-bit relative also normalizes. We can write its output size symbolically even when we cannot expand it. These examples illustrate why recording output length and computation length separately matters.

## A change in the first answer only

    0100011010000110000111001011100011010
    0100011010000001011100001111001011110001101010

The 37-bit program never exposes a lambda. The 46-bit one does so in two steps. Both lack a full normal form. The extra forwarding wrapper delays the same underlying problem until the result is opened. [The proof](139-eta.md) shows exactly which verdict transfers.

## A question left deliberately open

    00000001000110100001100110000111000000111100111010

The first six bits add three unused lambdas to [the 44-bit mystery](inside-44.md). At 50 bits weak head now costs zero steps. The full question is unchanged. The census includes [30 such appearances of the same reduced goal](../results/thin/tied44.txt). Solving one mathematical problem could settle many program entries.

## Reproduce the tour

    python3 build_lookup50.py
    python3 curiosities.py > /tmp/clock49.csv
    cmp /tmp/clock49.csv results/clock49.csv
    python3 five_copies.py

[The script](../curiosities.py) uses the [lookup through 50](142-lookup50.md) with the results frozen after note 140. It rechecks the giant clock's digit count and endpoints against the recurrence and the verdicts against the stored censuses. For each normalizing neighbour it computes the full cost and prints its exact normal form. Empty measurement fields here correspond to divergence. The compact examples rely on the cited mathematical arguments and project ledgers. The observations about extremes refer only to this particular panel.
