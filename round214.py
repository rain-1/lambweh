"""Join the 46 and 49 bit updates from notes 212–214. No search failure is a verdict."""
from collections import Counter
import csv
import io
from pathlib import Path
import sys

import blc
import eager_cycles
import external49
import parametric_grade as arity
import strict46

ROOT = Path(__file__).parent / "results"
HERE = ROOT / "round214"
# These are references to handwritten proofs, explicitly keyed by source.
HAND = {
    "0100011010000101011000001010000001100101111010110": ("1401", "212a"),
    "0100011010000110010110000010000001111001100110110": ("1833", "212d"),
    "0100010110101000011000000111100111001111000110": ("23", "213b"),
    "0100011010000101100000110011000000111100110110": ("68", "213e"),
}


def read(name):
    with (ROOT / (name + ".csv")).open() as f:
        return list(csv.DictReader(f))


def emit(name, data, write):
    path = HERE / (name + ".csv")
    buf = io.StringIO()
    w = csv.DictWriter(buf, data[0].keys(), lineterminator="\n")
    w.writeheader()
    w.writerows(data)
    if write:
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(buf.getvalue().encode())
    elif path.read_bytes() != buf.getvalue().encode():
        raise ValueError(f"{name} mismatch")


def process(write):
    old = read("reconcile46/full46") + read("runtime49/remaining")
    eager = read("runtime49/eager")
    cycle = {r["input"]: r for r in eager}
    if len(cycle) != len(eager):
        raise ValueError("duplicate eager proof")
    seen = set()
    merged = []
    strict46.controls()
    external49.controls()
    for r in old:
        b = r["input"]
        n = len(b)
        row = r["row"]
        if (b in seen or r["full"] != "unknown" or n not in (46, 49)
                or blc.encode(blc.parse(b)) != b):
            raise ValueError(("bad input", b))
        seen.add(b)
        proof = []
        head = r["head"]
        if b in HAND:
            index, note = HAND[b]
            if index != row:
                raise ValueError("hand source mismatch")
            proof.append(note)
        if b in cycle:
            ref = cycle[b]
            if ref["row"] != row or ref["full"] != "diverge":
                raise ValueError("eager row mismatch")
            proof.append("212c/" + ref["rule"])
        if r.get("powers") and b not in cycle:
            deep = eager_cycles.decide(blc.parse(b), budget=500000, depth=80000)
            if deep:
                proof.append("212/deep/" + "/".join(map(str, deep)))
        law = external49.detect(b)
        if law:
            proof.append("212b/" + "/".join(map(str, law)))
        grade = arity.search(b, broad=n == 46)
        if grade:
            proof.append("213/" + "/".join(map(str, grade)))
            if grade[-1] == "diverge":
                if head == "halt":
                    raise ValueError(("head conflict", b))
                head = "diverge"
        merged.append(dict(input=b, bits=n, row=row, specialist=r.get("specialist", ""),
                           original49=r.get("original_row", ""), head_before=r["head"], head=head,
                           full="diverge" if proof else "unknown", proof=";".join(proof),
                           powers=r.get("powers", "")))
    if not (set(cycle) | set(HAND)) <= seen:
        raise ValueError("foreign input")
    for n, size in [(46, 19), (49, 688)]:
        data = [r for r in merged if r["bits"] == n]
        if len(data) != size:
            raise ValueError("unexpected census")
        open_set = [r for r in data if not r["proof"]]
        print(n, Counter((r["head"], r["full"]) for r in data))
        print("proofs", Counter(p.split("/")[0] for r in data for p in r["proof"].split(";") if p))
        print("remaining", len(open_set), [r["specialist"] or r["row"] for r in open_set
                                           if n == 46 or r["powers"]], flush=True)
        emit("remaining" + str(n), open_set, write)
    emit("ledger", merged, write)
    emit("powers", [r for r in merged if r["powers"]], write)


if __name__ == "__main__":
    process(sys.argv[1:] == ["--write"])
