"""Transfer the literal-numeral cases in the 49-bit rankings frontier.

Run python3 -BO transfer49.py ../church-growth > literal49.csv.
Checks the applicable finite witnesses from Church Growth notes 385, 388,
391, 393 and 397–403. The unbounded arguments are in the cited reports.
"""
import argparse
from collections import Counter
import csv
from pathlib import Path
import subprocess
import sys

import blc
from normal_size import Limit, trees


def transfer(root):
    root = root.resolve()
    sys.path.insert(0, str(root))
    import flip49
    import literal49
    import runtime49
    from verify_61 import encode, parse, require

    def numeral(t):
        if type(t) is int:
            return 0
        return runtime49.NUMERALS.get(t, 0) or max(map(numeral, t))

    def ledger(name):
        with (root / "results" / (name + ".tsv")).open() as f:
            rows = list(csv.DictReader(f, delimiter="\t"))
        index = {r["blc"]: (i, r) for i, r in enumerate(rows, 1)}
        require(len(index) == len(rows), name)
        return index

    # Rebuild the 63 open-row answers, including the beta-equivalence groups
    # and finite controls for the handwritten proofs. Never infer a decision
    # from a missing ledger entry.
    replay = subprocess.run([sys.executable, "-BO", str(root / "finish49.py")],
                            check=True, stdout=subprocess.PIPE,
                            stderr=subprocess.PIPE)
    require(replay.stdout == (root / "results/finish49.tsv").read_bytes(),
            "Church Growth 403 replay mismatch")
    residual = ledger("residual49")
    final = ledger("finish49")
    larger = ledger("runtime49_enum")
    pad47 = "00" + "01000101101010000001011001101100000011100111010"
    melo = "0100011010000110011000000101101100000011100111010"
    require(literal49.MELO == melo, "Melo")
    flip49.opening(2)

    def proof(b, t, n):
        if n > 2:
            i, r = larger[b]
            require(r["method"] == "strict" and runtime49.final(t, trees, Limit)[0]
                    == "strict", b)
            return "diverge", f"CG397/row{i}"
        if b not in residual:
            method = literal49.classify(t)
            require(method in ("actions", "pump"), b)
            return ("halt" if method == "actions" else "diverge"), f"CG393/{method}"
        i, r = residual[b]
        if r["status"] == "open":
            _, v = final[b]
            require(int(v["row"]) == i and v["full"] in ("below", "diverges"), b)
            return ("halt" if v["full"] == "below" else "diverge"), f"CG{v['report']}/row{i}"
        status, source, report = {14: ("pad47", pad47, 388),
                                  104: ("flip", flip49.FLIP, 391),
                                  105: ("reference", melo, 385)}[i]
        require(r["status"] == status and b == source, b)
        return "halt", f"CG{report}/row{i}"

    path = Path(__file__).parent / "results/rankings/remaining49.csv"
    with path.open() as f:
        rows = [r for r in csv.DictReader(f) if r["full"] == "unknown"]
    require(len(rows) == len({r["input"] for r in rows}) == 2078, "input panel")
    decisions = []
    for r in sorted(rows, key=lambda x: x["input"]):
        b = r["input"]
        t = parse(b)
        require(len(b) == 49 and encode(t) == blc.encode(blc.parse(b)) == b, b)
        n = numeral(t)
        if n:
            require(r["head"] in ("halt", "unknown"), b)
            decisions.append((49, b, r["head"], *proof(b, t, n)))
    counts = Counter(v for _, _, _, v, _ in decisions)
    require(counts == {"halt": 37, "diverge": 30}, counts)
    require(any(b == melo and v == "halt" for _, b, _, v, _ in decisions), "Melo")
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow(["bits", "input", "head_before", "full", "evidence"])
    out.writerows(decisions)
    print("full", counts, file=sys.stderr)
    print("heads", Counter((h, v) for _, _, h, v, _ in decisions), file=sys.stderr)
    print("evidence", Counter((reason.split("/")[0], v)
                             for _, _, _, v, reason in decisions), file=sys.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("church_growth", type=Path)
    transfer(parser.parse_args().church_growth)
