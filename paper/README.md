# Holdouts and champions in binary lambda calculus

**After publication.** [The Lean proof guide](../reports/272-period.md) extends Section 17 with full normalization and lower bounds for the 48- and 50-bit leaders, the former triple-square leader and the comparisons between them. The paper retains its original snapshot.

[Read the paper](../output/pdf/lambweh-frontier.pdf) · [Editable Markdown](frontier.md) · [Open inputs](../results/paper270/holdouts.csv) · [Counts and leaders](../results/paper270/sizes.csv)

This working paper covers the census through 50 bits after round 269. It gives the ten remaining open inputs through 47 bits, derives the leaders’ scores and shows how a period-four table changed two rankings. Section 17 links to the Lean declarations and explains their scope. Section 18 gives the replay commands.

To rebuild the PDF, install the Noto core and DejaVu fonts in the standard Debian font directories. From the repository root run

    uv run --with reportlab==5.1.3 --with matplotlib==3.11.2 python paper/render_frontier.py

---

# Finite-chain proofs of divergence in binary lambda calculus

[Read the paper](../output/pdf/finite-chains.pdf) · [Editable source](finite-chains.md) · [Enumeration](../tiny_chains.py) · [Experimental data](../results/probes/three.jsonl)

This is a working paper under the project name. The PDF and Markdown have the same content. The Markdown uses thematic breaks to delimit pages and four-space indents for displayed formulas.

From the repository root, build the PDF with Python, ReportLab 5.1.3 and the Noto core and DejaVu fonts in the standard Debian font directories. The build script checks for missing glyphs and page overflow.

```sh
uv run --with reportlab==5.1.3 python paper/render.py
```

To check the results run the following with assertions enabled.

```sh
python3 tiny_chains.py
python3 three_probes.py
python3 -m unittest test_probe_order test_chain_barrier
python3 three_probes.py --audit
```

The first two commands use only the standard library. The solver tests and audit require z3-solver (tested with 5.5.0.0). To reconstruct the sample itself run `python3 probe_bench.py --discover` as described in [note 80](../reports/80-probes.md). To repeat three- and four-probe discovery run `python3 three_probes.py --discover`. These searches rewrite result files and equivalent witness tables can differ.

The small enumeration and five proof-system counterexamples are independent of the 12,000-term panel. The sample statistics use the input order frozen at [0963d52](https://github.com/rain-1/lambweh/tree/0963d525c1bdaa79cce36a1cf6321c6c8da059c2/results/probes).
