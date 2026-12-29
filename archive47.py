"""Shortlist hard-to-price normalizers at 47, 48 and 50 bits. See notes 204 and 259."""
import argparse
from collections import Counter
from functools import cache
import csv
import gzip
import hashlib
import json
from multiprocessing import Pool
from pathlib import Path
import sys

from score_frontier import ARCHIVE, load, read, small


def triage(n, tasks):
    stats = json.loads((ARCHIVE / f"summary{n}.json").read_text())["full"]
    raw = gzip.decompress((ARCHIVE / f"full{n}.goals.gz").read_bytes())
    if hashlib.sha256(raw).hexdigest() != stats["goals_sha256"]:
        raise ValueError(n)
    result = {}
    seen = set()
    for line in raw.decode().splitlines():
        bits, verdict, rule = line.split()
        if bits in tasks:
            if verdict == "diverge" or bits in seen:
                raise ValueError(bits)
            seen.add(bits)
            if verdict == "halt" and rule in ("finite_calls", "finite_calls3000", "hoist"):
                result[bits] = "calls" if rule.startswith("finite_calls") else "hoist"
    if seen != tasks:
        raise ValueError(sorted(tasks - seen)[:10])
    return result


def stack_check(bits):
    """Check the pure X application identities for CG432 benchmark 1211."""
    from blc import encode, parse
    from refine import beta

    def app(f, *args):
        for a in args:
            f = f, a
        return f

    def copies(f, n, a):
        for _ in range(n):
            a = f, a
        return a

    X = (((app(0, app(1, app(2, app(2, 0)))),),),)
    source = ((app(0, 0, 0, 0),), X)
    if bits != encode(source) or parse(bits) != source:
        raise ValueError(bits)

    def verify(t, u):
        if t != u:
            raise ValueError((t, u))

    def call(t):
        # Contract the leading X with exactly three closed operands.
        ((x, a), b), c = t
        verify(x, X)
        return beta(beta(beta(x[0], a)[0], b)[0], c)

    def U(i):
        return copies(X, i, X)

    def V(i, t):
        return copies(U(i), 2, t)

    def W(n, t):
        return copies(U(1), n, t)

    # Distinct closed placeholders. Never contract a placeholder.
    u, v = (0,), ((1,),)
    verify(call(beta(source[0][0], X)), U(4))
    verify(call(app(U(4), u, v)), app(v, app(u, V(3, v))))
    for i, t, z in ((2, u, v), (1, u, v), (1, V(2, u), v), (1, u, W(4, v))):
        first = call(app(V(i+1, t), z))
        verify(first, app(z, app(app(U(i+1), t), V(i, z))))
        verify(call(first[1]), app(V(i, z), app(t, V(i, V(i, z)))))
    for n in range(1, 9):
        operand = v
        for m in range(n, 0, -1):
            step = call(app(W(m, u), operand))
            verify(step, app(operand, app(W(m-1, u), copies(X, 2, operand))))
            operand = copies(X, 2, operand)


def literal_counts():
    """Complement counts for closed exact-47 syntax, after Church Growth 403."""
    @cache
    def avoid(n, depth, lengths):
        if n < 2:
            return 0
        total = (n <= depth + 1) + avoid(n-2, depth+1, lengths)
        total += sum(avoid(i, depth, lengths) * avoid(n-2-i, depth, lengths)
                     for i in range(2, n-3))
        return total - (n in lengths)

    other = tuple(5*j+6 for j in range(3, 9))
    all_terms = avoid(47, 0, ())
    two, large, either = (all_terms - avoid(47, 0, lengths)
                          for lengths in ((16,), other, (16,)+other))
    return two, large, two + large - either, either


def church(root, widths):
    """Reuse Church Growth's proof ledgers at exact sizes. See note 204."""
    sys.path.insert(0, str(root.resolve()))
    from normal_size import Limit, trees
    import literal49
    import runtime49
    from semantic_check import replay
    from verify_61 import encode, parse, require

    def records(stem, ext="tsv"):
        with (root / f"results/{stem}.{ext}").open() as f:
            return list(csv.DictReader(f, delimiter="\t" if ext == "tsv" else ","))

    def literal(t):
        if type(t) is int:
            return 0
        return runtime49.NUMERALS.get(t, 0) or max(map(literal, t))

    def project(ledger):
        for i, row in enumerate(records(ledger), 1):
            b = row["blc"]
            require(len(b) == 49 and encode(parse(b)) == b, b)
            if b.startswith("00"):
                try:
                    t = parse(b[2:])
                except ValueError:  # outer parameter is used
                    continue
                require(parse(b) == (t,) and literal(t), b)
                yield i, b[2:], row

    terms = {r["input"]: r for n in widths
             for r in read(ARCHIVE.parent / "rankings" / f"remaining{n}.csv")
             if r["full"] == "unknown"}
    votes = {}

    def add(b, v, reason):
        require(v in ("halt", "diverge") and b in terms, b)
        require(terms[b]["head"] != "diverge", b)
        old, reasons = votes.setdefault(b, (v, []))
        require(old == v, b)
        reasons.append(reason)

    if 47 in widths:
        require(literal_counts() == (5787602, 282899, 162, 6070339), "class count")
        ledger = list(project("residual49"))
        final = {int(r["row"]): r for r in records("finish49")}
        require([i for i, _, _ in ledger] == list(range(1, 48)), "projection")
        expected = {1: "pad", 4: "iterate", 5: "iterate", 8: "constant-loop",
                    14: "pad47", 33: "finite", 46: "iterate", 47: "iterate"}
        for i, b, row in ledger:
            require(row["status"] == expected.get(i, "open"), i)
            reason = "396"
            if i == 14:
                require(b == "01000101101010000001011001101100000011100111010", b)
                reason = "388"
            if i in (4, 5, 46, 47):
                require(row["number"] == "65536", i)
            if i == 33:
                require(row["number"] == "1435", i)
            if i not in expected:
                r = final[i]
                require(r["blc"] == "00" + b, b)
                require(r["full"] == ("below" if i in (9, 10, 11, 12, 24, 44)
                                      else "diverges"), i)
                reason = r["report"]
            if b in terms:
                halts = i in (1, 4, 5, 9, 10, 11, 12, 14, 24, 33, 44, 46, 47)
                add(b, "halt" if halts else "diverge", f"CG{reason}/row{i}")
        bigger = list(project("runtime49_enum"))
        counts = Counter(r["method"] for _, _, r in bigger)
        require(counts == {"bounded": 1241, "flow": 547, "direct": 67, "strict": 3}, counts)
        for i, b, r in bigger:
            if b in terms:
                require(r["method"] == "strict", b)
                t = parse("00" + b)
                require(runtime49.final(t, trees, Limit)[0] == "strict", b)
                add(b, "diverge", f"CG397/row{i}")
        for b in sorted(terms):
            if len(b) != 47 or not literal(parse(b)) or b in votes:
                continue
            t = parse("00" + b)
            require(literal(t) == 2, b)
            kind = literal49.classify(t)
            require(kind in ("actions", "pump"), b)
            add(b, "halt" if kind == "actions" else "diverge", f"CG393/{kind}")
        counts = Counter(v for v, _ in votes.values())
        require(counts == {"halt": 15, "diverge": 19}, counts)
        print("literal 47", counts, file=sys.stderr)

    for ledger, proofs in (("semantic-bench", "semantic-proofs"),
                           ("semantic-deep", "semantic-deep")):
        with gzip.open(root / f"results/{proofs}.jsonl.gz") as f:
            for i, r in enumerate(records(ledger, "csv"), 1):
                if not r["first"]:
                    continue
                w = json.loads(next(f))
                b = r["input"]
                if r["panel"].startswith("open") and b in terms:
                    replay(b, w)
                    if ledger == "semantic-bench" and i == 1211:
                        stack_check(b)
                    add(b, "halt", f"CG432/{ledger}/{i}")
            require(not f.read(), proofs)
    verified = {b for b, (_, why) in votes.items() if any(
                y.startswith("CG432/") for y in why)}
    require(verified == {r["input"] for r in records("semantic-overlap", "csv")
                         if len(r["input"]) in widths}, "semantic transfers")
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow(["bits", "input", "head_before", "full", "evidence"])
    for b, (verdict, why) in sorted(votes.items(), key=lambda p: (len(p[0]), p[0])):
        out.writerow([len(b), b, terms[b]["head"], verdict, "|".join(why)])
    print("transfers", Counter((len(b), v) for b, (v, _) in votes.items()), file=sys.stderr)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", type=int, nargs="+", choices=(47, 48, 50))
    parser.add_argument("-j", type=int, default=2)
    parser.add_argument("--church", type=Path, help="replay and transfer Church Growth decisions instead")
    args = parser.parse_args()
    if args.church:
        if 50 in args.bits:
            parser.error("--church only supports 47 and 48 bits")
        return church(args.church, args.bits)
    sys.setrecursionlimit(20000)
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow(["bits", "input", "positive", "exceptional_goal"])
    for n in args.bits:
        rows = load(n)
        tasks = {g for _, gs in rows.values() for g in gs}
        result = triage(n, tasks)
        todo = sorted(tasks - result.keys())
        print(n, len(rows), len(tasks), len(todo), file=sys.stderr, flush=True)
        with Pool(args.j, maxtasksperchild=100) as pool:
            result.update(zip(todo, pool.imap(small, todo, chunksize=4), strict=True))
        print(n, Counter(result.values()), file=sys.stderr, flush=True)
        tally = Counter()
        for b, (v, gs) in rows.items():
            missing = [g for g in gs if result[g] in ("leader", "unpriced")]
            tally[v, bool(missing)] += 1
            if missing:
                if len(gs) != 1:
                    raise ValueError(("exceptional sibling", b))
                out.writerow([n, b, v, missing[0]])
        print(n, tally, file=sys.stderr, flush=True)
        sys.stdout.flush()


if __name__ == "__main__":
    main()
