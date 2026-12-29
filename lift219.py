"""Reverse the unused-binder embedding on the 47-bit panel. Note 219."""
from collections import Counter
import csv
import io
from pathlib import Path
import sys
import blc

ROOT = Path(__file__).parent / "results"


def read(name):
    with (ROOT / (name+".csv")).open() as fp:
        rows = list(csv.DictReader(fp))
    r = {x["input"]: x for x in rows}
    if len(r) != len(rows):
        raise ValueError(name)
    return r


def emit(name, data, write):
    path = ROOT / "round219" / (name+".csv")
    out = io.StringIO()
    w = csv.DictWriter(out, data[0].keys(), lineterminator="\n")
    w.writeheader()
    w.writerows(data)
    if write:
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(out.getvalue().encode())
    elif path.read_bytes() != out.getvalue().encode():
        raise ValueError("Mismatch "+name)


def check(b):
    if not b:
        raise ValueError("Inconsistent source or verdict")


def main(write=False):
    a = read("rankings/remaining47")
    removed = set(read("archive47/decisions")) | set(read("round218/transfer"))
    old = read("runtime49/ledger")
    updates = [(label, read(label+"/ledger")) for label in ("round214", "round218")]
    rows = []
    for i, (src, r) in enumerate(a.items(), 1):
        if src in removed or r["full"] != "unknown":
            continue
        key = "00"+src
        check(len(src) == 47 and blc.parse(key) == (blc.parse(src),))
        p = old[key]
        check(p["head"] == "halt")
        full, note = p["full"], "runtime49"
        for label, panel in updates:
            if key in panel:
                check(full == "unknown" and panel[key]["row"] == p["row"])
                full, note = panel[key]["full"], label
        check(r["head"] in ("unknown","halt"))
        rows.append(dict(input=src, row=i, head_before=r["head"],
                         head="halt" if full == "halt" else r["head"],
                         full=full, padded_row=p["row"], panel=note, powers=p["powers"]))
    print(Counter((r["head"], r["full"]) for r in rows))
    check(len(rows) == 407)
    emit("padding", rows, write)
    emit("open47", [r for r in rows if r["full"] == "unknown"], write)
    emit("positive47", [r for r in rows if r["full"] == "halt"], write)


if __name__ == "__main__":
    main(sys.argv[1:] == ["--write"])
