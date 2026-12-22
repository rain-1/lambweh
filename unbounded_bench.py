"""Run the rank induction on the comparable panel or replay the archive."""

import argparse
import json
from pathlib import Path

from intersection_check import require
from rank_bench import MYSTERY, read, write
from unbounded_rank import discover, verify

BEFORE = Path("results/parameterized")
OUT = Path("results/unbounded")


def run(save):
    controls = {MYSTERY}
    for path in ["ranks/types", "compressed/types", "parameterized/normal"]:
        controls.update(r["input"] for r in read(Path(f"results/{path}.csv")))
    for b in sorted(controls):
        require(discover(b) is None)
    if save:
        OUT.mkdir(exist_ok=True)
    file = OUT / "induction.json"
    archived = {} if save else json.loads(file.read_text())
    proofs, decisions = {}, []
    total = left = 0

    def table(name, rows):
        if save:
            write(OUT / name, rows)
        else:
            require(read(OUT / name) == rows)

    for n in range(45, 51):
        remaining = []
        for row in read(BEFORE / f"remaining{n}.csv"):
            b = row["input"]
            if row["full"] == "unknown":
                total += 1
                cert = discover(b) if save else archived.get(b)
                if cert:
                    require(verify(b, cert))
                    proofs[b] = cert
                    decisions.append(
                        {
                            "input": b,
                            "mode": "full",
                            "verdict": "diverge",
                            "method": "triangular-rank",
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
    run(cli.parse_args().write)
