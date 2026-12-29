"""Replay size bounds from strict and compressed intersection proofs. Note 206."""
from collections import Counter
import csv
import gzip
import json
from pathlib import Path
import sys

import compressed_check
import intersection_check
from blc import encode, parse

RESULTS = Path("results")


def require(ok, label):
    if not ok:
        raise ValueError(label)


def read(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def saved(path):
    with gzip.open(path, "rt") as f:
        return json.load(f)


def typed_bounds():
    """Map each closed source of at most 50 bits to (method, d), score < H_(d+8)."""
    answer = {}
    old = sys.getrecursionlimit()
    sys.setrecursionlimit(max(old, 50000))

    def store(b, method, depth):
        if len(b) <= 50 and (b not in answer or depth < answer[b][1]):
            require(depth < 2**4096 and encode(parse(b)) == b, b)
            answer[b] = (method, depth)

    try:
        for folder in ("intersections", "ranks"):
            for b, p in saved(RESULTS / folder / "proofs.json.gz").items():
                kind = intersection_check.check(b, p)
                depths = [0]
                for domain, result in p[0]:
                    depths.append(1 + max(depths[i] for i in (*domain, result)))
                store(b, folder + "-" + kind, max(depths))
        root = RESULTS / "compressed"
        for prefix in ("", "extra-", "weak-", "weak-extra-"):
            rows = {r["input"]: r for r in read(root / (prefix + "matrix.csv"))
                    if r["result"] == "yes"}
            proofs = saved(root / (prefix + "proofs.json.gz"))
            require(rows.keys() == proofs.keys(), prefix)
            weak = prefix.startswith("weak")
            for b, tape in proofs.items():
                row = rows[b]
                n, w = compressed_check.check(b, int(row["last"]), tape, weak=weak)
                require((n, w) == (int(row["states"]), int(row["visits"])), b)
                largest = max((len(t[0]) for t in tape), default=0)
                # Unfold the call DAG. Each visit can import one copy of a
                # simple graph and build arrows along a pending argument stack.
                d = 10 * (w + 1) * (w + largest + 1)
                store(b, "compressed-" + ("weak" if weak else "strong"), d)
            del proofs
    finally:
        sys.setrecursionlimit(old)
    return answer


def numeral(n):
    v = 0
    for _ in range(n):
        v = (1, v)
    return ((v,),)


NUMERALS = {numeral(i) for i in range(2, 9)}


def literal(t):
    return not isinstance(t, int) and (t in NUMERALS or any(map(literal, t)))


def later(n=49):
    """Positive evidence only, for full questions originally left open."""
    rows = {r["input"]: r for r in read(RESULTS / f"sweep/open{n}.csv")
            if r["full"] == "unknown"}
    thin = RESULTS / "thin"
    goals = set()
    for path in sorted(thin.glob("*.txt")):
        if path.name.startswith(("thin", "develop", "intensive")):
            for m, g, v, _ in map(str.split, path.read_text().splitlines()):
                if m == "full" and v == "halt":
                    goals.add(g)
    out = {b for b, r in rows.items() if r["full_goal"] in goals}
    for b, m, v, *_ in map(str.split, (thin / f"eta{n}.txt").read_text().splitlines()):
        if m == "full" and v == "halt":
            out.add(b)
    for folder in ("swarm", "intersections", "ranks", "compressed", "parameterized",
                   "unbounded", "width", "halting", "source", "extended",
                   "extended/combined", "rankings"):
        for r in read(RESULTS / folder / "decisions.csv"):
            if r["mode"] == "full" and r["verdict"] == "halt" and r["input"] in rows:
                out.add(r["input"])
    require(out <= rows.keys() and len(out) == {49:7564, 50:16853}[n], len(out))
    return out


def extra(g):
    import eager_nf
    import lazy_halt
    import normal_size
    from weighted_size import weighted
    t = parse("00" + g)
    fail = (RecursionError, OverflowError, normal_size.Limit)
    try:
        if weighted(t, limit=8000, weights=35000).bits.bit_length() <= 100000:
            return "weighted+"
    except fail:
        pass
    try:
        v = eager_nf.search(t, limit=50000)
        if v and v["nodes"] <= 50000:
            return "eager"
    except fail:
        pass
    try:
        v = lazy_halt.search(t, cut=False, limit=50000)
        if v and not v["cuts"] and v["closures"] <= 50000:
            return "lazy"
    except fail:
        pass
    return "?"


def budget():
    sys.setrecursionlimit(20000)


MELO = "0100011010000110011000000101101100000011100111010"
WIKI47 = "01000101101010000001011001101100000011100111010"
SQUARE = "0100011010000101100001011000000111001110101010"


def app(x, *xs):
    for y in xs:
        x = x, y
    return x


def iterate(f, n, x):
    for _ in range(n):
        x = f, x
    return x


def controls():
    d = numeral(2)
    ell = (app(0, d, 0),)
    s = (app(0, ell, 0),)
    p = lambda r: (((iterate(0, r, 1), d),),)
    dup = ((0, 0),)
    require(parse(SQUARE) == (dup, s), "square")
    require(parse(WIKI47) == ((app(0, 0, 0),), p(2)), "47")
    require(parse(MELO) == (dup, (iterate(0, 2, p(1)),)), "49")


def old_goals():
    """Five trees on x ↦ x C3, then three special contexts on x ↦ x C2."""
    a = ((0, numeral(3)),)
    words = [app(0,0,0,0,0), app(0,(0,0),0,0), app(0,app(0,0,0),0),
             app(0,iterate(0,2,0),0), app(0,app(0,(0,0),0))]
    out = {encode(((w,),a)) for w in words}
    a = ((0, numeral(2)),)
    b = (app(0,0,a),)
    f = (app(0,a,((0,1),)),)
    out.update((encode(((app(0,0,((0,1),),0),),a)),
                encode(((iterate(0,2,(1,)),), b)),
                encode((((0,0),), f))))
    return out


def right_applications():
    def op(p):
        return ((iterate(0,p,(1,0)),),)
    a = ((0,op(2)),)
    c = ((0,op(3)),)
    f = ((0,a),)
    body = (app(0,iterate(0,2,0),0),)
    return {encode(x) for x in [
        ((app(0,0,0),),f),
        (body,a),
        ((app(0,(0,0),0),),c),
        ((app(0,(0,),0,0,0),),a)
    ]}


def final_cases(found):
    import eta_transfer
    import multiset_rank
    short = {}
    for b in found:
        c = encode(eta_transfer.contract(parse(b)))
        if c != b:
            require(len(c) in (40,42,43), b)
            short[b] = len(c)
    require(len(short) == 12, short)
    rank = "0100011001101000000001111001111001111001110011010"
    path, ranks = multiset_rank.search(rank)
    require(len(path) == 3 and max(ranks) == 8, rank)
    require(multiset_rank.validate(rank, path, ranks) == "halt", rank)
    rest = found - short.keys() - {rank}
    expected = {"0"*(49-len(b)) + b for b in right_applications()}
    require(rest == expected and len(found) == 17, rest ^ expected)
    print("last cases", "eta", sorted(Counter(short.values()).items()),
          "ranked", rank, "right applications", sorted(rest))


def archive(bounds):
    from multiprocessing import Pool
    from score_frontier import small, later_answers
    from nf_reduce import goals
    import hashlib
    src = RESULTS / "sweep"
    raw = gzip.decompress((src / "full49.goals.gz").read_bytes())
    summary = json.loads((src / "summary49.json").read_text())
    require(hashlib.sha256(raw).hexdigest() == summary["full"]["goals_sha256"], "digest")
    positive = {g:r for g,v,r in map(str.split, raw.decode().splitlines()) if v == "halt"}
    require(Counter(positive.values()) == dict(finite_calls=158324, finite_calls3000=7784,
            index=7433, words=637, fixed_iterate=7, hoist=919), "goal counts")
    before = {g for g,r in positive.items() if r in ("words", "fixed_iterate", "hoist")}
    del positive
    del raw
    panel = later()
    require(panel == later_answers(49), "rankings snapshot")
    early = summary["total"] - summary["residual"] + summary["full_counts"][0]
    normal = summary["full"]["independent"]["halt"]
    require(early + normal == summary["full"]["total"]["halt"] == 35980627088, "total")
    require(MELO not in panel and any(r["input"] == MELO and r["full"] == "unknown"
            for r in read(src / "open49.csv")), "Melo")
    print("baseline plus later", early + normal + len(panel))
    needed = {b: tuple(map(encode, goals(parse(b)))) for b in sorted(panel)}
    tasks = sorted({g for gs in needed.values() for g in gs} | before)
    print("first sweep selected", len(before), "later sources", len(panel),
          "later nonliteral", sum(not literal(parse(b)) for b in panel),
          "distinct goals", len(tasks), flush=True)
    with Pool(2, initializer=budget, maxtasksperchild=100) as pool:
        outcome = dict(zip(tasks, pool.imap(small, tasks, chunksize=8), strict=True))
        print("first pass", sorted(Counter(outcome.values()).items()), flush=True)
        hard = [g for g in tasks if outcome[g] in ("leader","unpriced")
                and not literal(parse("00"+g))]
        outcome.update(zip(hard, pool.imap(extra, hard), strict=True))
    print("extra", sorted(Counter(outcome[g] for g in hard).items()))
    missing = {g for g in hard if outcome[g] == "?"}
    require(not missing & before, "additional sweep questions")
    special = {g for g in before if outcome[g] in ("leader", "unpriced")}
    require(special == old_goals(), special ^ old_goals())
    found = set()
    proof_count = 0
    for b, gs in needed.items():
        if literal(parse(b)):
            continue
        if any(outcome[g] in ("?", "unpriced", "leader") for g in gs):
            if b in bounds:
                proof_count += 1
            else:
                found.add(b)
    print("exceptional sources", proof_count, "typed", len(found), "remaining")
    final_cases(found)


def main():
    controls()
    bounds = typed_bounds()
    if "--archive" in sys.argv:
        archive(bounds)
    for n in range(45, 51):
        rows = [v for k, v in bounds.items() if len(k) == n]
        print(n, len(rows), sorted(Counter(m for m, _ in rows).items()),
              "depth bound bits", max((d.bit_length() for _, d in rows), default=0))


if __name__ == "__main__":
    main()
