"""Learn and replay rank lemmas on the frozen note 154 cohort."""

import argparse
import gzip
import json
from collections import Counter
from multiprocessing import Pool

from blc import parse
from head_normal import expose
from intersection_check import require
from intersection_paths import focused_loop, verify
from rank_bench import OUT as RANKS
from rank_bench import read, write
from rank_induction import learn
from rank_path import HOLDOUT, discover, learn44
from rank_path_check import verify as lower_bound
from rank_relays import detect
from rank_transfer import OUT, PREVIOUS, inputs, transfer, try_one


def normal(b, limit=4000000):
    """Independent normal order on syntax closures. Count unshared BLC bits."""
    todo = [((parse(b), ()), 0)]
    steps = size = 0
    while todo:
        value, depth = todo.pop()
        found = expose(value, limit - steps, depth)
        require(found is not None)
        sig, args = found
        steps += sig.head_steps
        depth += sig.binders
        size += 2 * (sig.binders + len(args)) + depth - sig.variable + 2
        todo.extend((x, depth) for x in args)
    return steps, size


def search(b):
    cert = learn(b)
    if cert:
        probe = discover(b, {}, heads=70000, fuel=4000000)
    else:
        attempts = (
            discover(b, pol, heads=150, fuel=6000) for pol in ({}, {8: 4, 5: 4, 4: 3})
        )
        probe = max(filter(None, attempts), key=lambda p: p["excluded"], default=None)
    return cert, probe


def controls():
    return {
        r["input"]: int(r["rank"])
        for d in (PREVIOUS, RANKS)
        for r in read(d / "types.csv")
    }


def generate(jobs):
    OUT.mkdir(exist_ok=True, parents=True)
    (OUT / "forks.json").write_text(json.dumps(learn44(), separators=(",", ":")) + "\n")
    certs, bounds = {}, {}
    diverge = {b: p for b in inputs() if (p := detect(b))}
    (OUT / "relays.json").write_text(json.dumps(diverge, indent=2) + "\n")
    with Pool(jobs) as pool:
        for lemma, obstruction in pool.imap(
            search, list(controls()) + inputs(), chunksize=12
        ):
            if lemma:
                certs[lemma["input"]] = lemma
            if obstruction:
                bounds[obstruction["input"]] = obstruction
    (OUT / "induction.json").write_text(json.dumps(certs, indent=2) + "\n")
    (OUT / "obstructions.json.gz").write_bytes(
        gzip.compress(json.dumps(bounds, separators=(",", ":")).encode(), mtime=0)
    )
    loops = {}
    for r in read(OUT / "matrix.csv"):
        if r["result"] == "full":
            b = r["input"]
            if p := focused_loop(parse(b), limit=3000):
                loops[b] = p
    (OUT / "paths.json").write_text(json.dumps(loops, indent=2) + "\n")


def replay(generate_files=False):
    def emit(name, rows):
        if generate_files:
            write(OUT / name, rows)
        else:
            require(
                read(OUT / name) == [{k: str(v) for k, v in r.items()} for r in rows]
            )

    for p in json.loads((OUT / "forks.json").read_text()):
        require(p["input"] == HOLDOUT)
        print("44", lower_bound(p), p["calls"], len(p["path"]), p["beta"], p["work"])
    data = read(OUT / "matrix.csv")
    require([r["input"] for r in data] == inputs())
    known = controls()
    bounds = json.loads(gzip.decompress((OUT / "obstructions.json.gz").read_bytes()))
    previous = {
        r["input"]: int(r["last"]) - (r["result"] == "unknown")
        for name in ("matrix.csv", "extra-matrix.csv")
        for r in read(PREVIOUS / name)
    }
    improvements = []
    for b, p in bounds.items():
        require(p["input"] == b)
        k = lower_bound(p)
        if b in known:
            require(k <= known[b])
        elif k > previous[b] + 1:
            improvements.append(
                {"input": b, "old_lower": previous[b] + 1, "new_lower": k}
            )
    print(
        "obstructions",
        len(bounds),
        "controls",
        len(bounds.keys() & known.keys()),
        "improved",
        len(improvements),
    )
    emit("improvements.csv", improvements)
    lemmas = json.loads((OUT / "induction.json").read_text())
    loops = json.loads((OUT / "paths.json").read_text())
    hits = {}
    for r in data:
        if r["result"] == "unknown":
            continue
        b = r["input"]
        require(r == {key: str(value) for key, value in try_one(b).items()})
        hits[b] = "debt-" + r["result"]
    for b, p in loops.items():
        require(hits[b] == "debt-full" and verify(b, p) == "no")
    types = []
    for b, cert in lemmas.items():
        require(cert == learn(b) and b not in known)
        rank = cert["upper"]
        require(rank == cert["lower"] == lower_bound(bounds[b]))
        require(transfer(b, 4000000)["upper"] == rank)
        types.append({"input": b, "rank": rank})
        hits[b] = "induction-strong"
    emit("types.csv", types)
    costs = []
    for b in sorted(hits):
        steps, size = normal(b)
        costs.append({"input": b, "normal_order": steps, "normal_bits": size})
    emit("normal.csv", costs)
    diverge = json.loads((OUT / "relays.json").read_text())
    for b, p in diverge.items():
        require(b not in hits and detect(b) == p)
        hits[b] = p["method"]
    emit(
        "decisions.csv",
        [
            {
                "input": b,
                "mode": "full",
                "verdict": "diverge" if b in diverge else "halt",
                "method": hits[b],
            }
            for b in sorted(hits)
        ],
    )
    print(Counter(hits.values()), "loops", len(loops))
    require(hits.keys() <= set(inputs()))
    for n in range(45, 51):
        require(
            all(
                r["head"] == "halt"
                for r in read(PREVIOUS / f"remaining{n}.csv")
                if r["input"] in diverge
            )
        )
        remaining = [
            r for r in read(PREVIOUS / f"remaining{n}.csv") if r["input"] not in hits
        ]
        emit(f"remaining{n}.csv", remaining)
        print(n, Counter(m for b, m in hits.items() if len(b) == n), len(remaining))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("-j", type=int, default=5)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    if args.write:
        generate(args.j)
    replay(args.write)
