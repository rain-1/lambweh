"""Join the 49-bit proofs of notes 208–211 with independent Lean replay.

python3 -BO runtime49.py /path/to/limb_verify [--write]
"""
import argparse
from collections import Counter
import csv
import gzip
import io
from pathlib import Path
import subprocess
import tempfile

import blc
import shadow49
import survival49

ROOT = Path(__file__).parent / "results"
HERE = ROOT / "runtime49"
SINGLE = {"B", "BH", "BR", "BP", "BA", "BU", "BW", "BKS", "BKP", "BHR", "BPT",
          "BEndo", "BDem", "BIP", "BCTL"}
DOUBLE = {"BC", "BIx", "BLI", "BRy", "BWM", "BBL", "BCL", "BLIP", "BT2"}
# Restrict BEndo pricing to a small fragment of the rules, see note 211.
FRAGMENT = set("S L T C A a c e l s t v nb nc nl al as ac sc".split())


def require(test, label):
    if not test:
        raise ValueError(label)


def rows(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def roster():
    omit = {r["input"] for r in rows(ROOT / "archive47/literal49.csv")}
    panel = {}
    for i, r in enumerate(rows(ROOT / "rankings/remaining49.csv"), 1):
        b = r["input"]
        if b not in omit and r["full"] == "unknown":
            require(b not in panel and len(b) == 49 and blc.encode(blc.parse(b)) == b, b)
            panel[b] = (i, r["head"])
    require(len(omit) == 67 and len(panel) == 2011, "wrong panel")
    return panel


def inspect(raw, allowed):
    records = {}
    for i, line in enumerate(raw.decode("ascii").splitlines(), 1):
        v = line.split()
        require(v, ('empty record', i))
        tag = v[0]
        if tag == "T":
            continue
        require(tag in SINGLE | DOUBLE, ("unknown certificate", tag))
        idx = 1 if tag in SINGLE else 2
        require(len(v) > idx, ('missing source', i))
        b = v[idx]
        require(b in allowed and b not in records, ("unexpected or duplicate", b))
        if tag == "BEndo":
            require(len(line) < 10**7 and all(k.isdigit() or k in FRAGMENT
                                             for k in v[2:]), ("unpriced BEndo", b))
        elif tag == "BDem":
            require(len(v) == 3 and 0 < int(v[2]) < 10**8, ("unpriced demand", b))
        verdict = "halt" if tag in {"BEndo", "BDem"} else "diverge"
        records[b] = (verdict, tag, i)
    require(records, "empty batch")
    return records


def verify(name, allowed, verifier):
    raw = gzip.decompress((HERE / (name + ".certs.gz")).read_bytes())
    proofs = inspect(raw, allowed)
    count = len(proofs)
    normal = sum(v[0] == "halt" for v in proofs.values())
    with tempfile.TemporaryDirectory() as d:
        path = Path(d) / "batch.certs"
        path.write_bytes(raw)
        line = subprocess.run([verifier, "blc", path, str(count)], capture_output=True,
                              text=True, check=True).stdout.strip()
    expected = (f"{count} BLC certificates ({normal} normal, {count-normal} divergent)"
                if normal else f"{count} non-normalizing BLC terms")
    require(line == "Lean 4.37.0 verified: " + expected, line)
    print(name, line, flush=True)
    return proofs


def merge(a, b):
    require(b in {"", "unknown", "halt", "diverge"}, b)
    if b in ("", "unknown"):
        return a
    require(a in ("unknown", b), ("conflict", a, b))
    return b


def render(name, data, write):
    out = io.StringIO()
    writer = csv.DictWriter(out, data[0].keys(), lineterminator="\n")
    writer.writeheader()
    writer.writerows(data)
    path = HERE / (name + ".csv")
    if write:
        path.write_bytes(out.getvalue().encode())
    else:
        require(path.read_bytes() == out.getvalue().encode(), path)


def run(verifier, write):
    panel = roster()
    full = dict.fromkeys(panel, "unknown")
    head = {b: before for b, (_, before) in panel.items()}
    methods = {b: {} for b in panel}
    powers = {}
    cite = []
    pool = set(panel)

    def add(b, v, method, evidence, h=""):
        require(b in panel and v in {"halt", "diverge"}, (b, v))
        full[b] = merge(full[b], v)
        head[b] = merge(head[b], h)
        if v == "halt":
            head[b] = merge(head[b], "halt")
        methods[b].setdefault(method, []).append(evidence)

    def batch(name, keys):
        proofs = verify(name, keys, verifier)
        for b, (v, tag, line) in proofs.items():
            add(b, v, "direct", f"{name}/{line}/{tag}")
        return proofs

    for name in ("fast", "readback", "mix"):
        pool.difference_update(batch(name, pool))
    shadow_sources = set(pool)
    pool.difference_update(batch("patterns", pool))
    batch("part00", set(list(panel)[:50]))
    batch("trial", set(list(panel)[99::100]))

    for k in ("transfer", "iterate", "probe"):
        seen = set()
        for row in rows(HERE / (k + ".csv")):
            b = row["input"]
            require(b in panel and b not in seen, (k, b))
            seen.add(b)
            if k == "probe":
                powers[b] = row["powers"]
            if row["full"] != "unknown":
                add(b, row["full"], k, row["evidence"], row.get("head", ""))
        print(k, len(seen), Counter(full.values()))
    require(set(powers) == panel.keys(), "incomplete probe")
    pending = {b for b in panel if full[b] == "unknown"}
    require(len(pending) == 762, "intermediate panel")
    pending.difference_update(batch("pds", pending))
    pending.difference_update(batch("marks", pending))
    prices = rows(HERE / "readback.csv")
    require({b for b in panel if any(s.endswith("/BDem") for s in methods[b].get("direct", []))}
            == {row["input"] for row in prices}, "readback cohort")
    projections = {b: shadow49.select(b) for b in sorted(shadow_sources)}
    candidates = {c for targets in projections.values() for c, _, _ in targets}
    require(len(candidates) == 1618, "core census")
    lifted = verify("core", candidates, verifier)
    require(all(v[0] == "diverge" for v in lifted.values()), "negative transfer only")
    for b, variants in projections.items():
        for core, i, mode in variants:
            if core in lifted:
                _, tag, line = lifted[core]
                add(b, "diverge", "shadow", f"{line}/{tag}/{i}/{mode}")
                cite.append(dict(input=b, line=line, core=core, steps=i, policy=mode))
    print("shadow", len(cite), Counter(r["policy"] for r in cite))
    for b in panel:
        witness = survival49.detect(b)
        if witness:
            add(b, "diverge", "survival", "/".join(map(str, witness)))
    order = ("direct", "transfer", "iterate", "probe", "shadow", "survival")
    counts = Counter(k for b in panel for k in methods[b])
    alone = Counter(next(iter(m)) for m in methods.values() if len(m) == 1)
    print("coverage", counts, "exclusive", alone)
    data = []
    for i, (b, (old, before)) in enumerate(panel.items(), 1):
        data.append(dict(input=b, row=i, original_row=old, head_before=before,
                         head=head[b], full=full[b], powers=powers[b],
                         **{k: ";".join(methods[b].get(k, [])) for k in order}))
    print("full", Counter(full.values()))
    print("head", Counter((r["head_before"], r["head"]) for r in data))
    print("powers", Counter(r["full"] for r in data if r["powers"]))
    numerals = [r for r in data if any(h.split("/")[1:4] == ["2", "1", "2"]
                                       for h in r["powers"].split())]
    print("numerals", [(r["row"], r["full"]) for r in numerals])
    print("open powers", [r["row"] for r in data if r["powers"] and r["full"] == "unknown"])
    print("direct", Counter(full[b] for b in panel if "direct" in methods[b]))
    print("direct tags", Counter(x.split("/")[-1] for v in methods.values()
                                  for x in v.get("direct", [])))
    render("cores", cite, write)
    render("ledger", data, write)
    render("remaining", [r for r in data if r["full"] == "unknown"], write)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("verifier")
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    run(args.verifier, args.write)
