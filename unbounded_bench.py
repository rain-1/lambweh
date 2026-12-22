"""Run the rank or width induction on the comparable panel or replay the archive."""

import argparse
import json
from pathlib import Path

from intersection_check import require
from rank_bench import MYSTERY, read, write

BEFORE = Path("results/parameterized")
OUT = Path("results/unbounded")


def run(save, *, width=False):
    if width:
        import intersection_width as engine

        before, out, method = OUT, Path("results/width"), "intersection-width"
    else:
        import unbounded_rank as engine

        before, out, method = BEFORE, OUT, "triangular-rank"
    controls = {MYSTERY}
    for path in ["ranks/types", "compressed/types", "parameterized/normal"]:
        controls.update(r["input"] for r in read(Path(f"results/{path}.csv")))
    for b in sorted(controls):
        require(engine.discover(b) is None)
    if save:
        out.mkdir(exist_ok=True)
    file = out / "induction.json"
    archived = {} if save else json.loads(file.read_text())
    proofs, decisions = {}, []
    total = left = 0

    def table(name, rows):
        if save:
            write(out / name, rows)
        else:
            require(read(out / name) == rows)

    for n in range(45, 51):
        remaining = []
        for row in read(before / f"remaining{n}.csv"):
            b = row["input"]
            if row["full"] == "unknown":
                total += 1
                cert = engine.discover(b) if save else archived.get(b)
                if cert:
                    require(engine.verify(b, cert))
                    proofs[b] = cert
                    decisions.append(
                        {
                            "input": b,
                            "mode": "full",
                            "verdict": "diverge",
                            "method": method,
                        }
                    )
                    row.update(full="diverge", full_goal="")
            if "unknown" in (row["head"], row["full"]):
                remaining.append(row)
        table(f"remaining{n}.csv", remaining)
        left += len(remaining)
    table("decisions.csv", decisions)
    if save:
        file.write_text(json.dumps(proofs, indent=2) + "\n")
    else:
        require(proofs == archived)
    print(
        len(controls),
        "controls,",
        total,
        "open full,",
        len(proofs),
        "diverge,",
        left,
        "remain in either mode",
    )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "--write", action="store_true", help="rerun search and write archive"
    )
    cli.add_argument(
        "--width", action="store_true", help="use the width induction of note 162"
    )
    args = cli.parse_args()
    run(args.write, width=args.width)
