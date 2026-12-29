"""Demanded spines for the two infinite families of notes 225 and 226."""
from collections import Counter
import sys
import full225
import three226
from lift219 import read, emit, check, blc
from search222 import head_step, split, bounded
from refine import beta, lift

F = full225.F


def rigid(t):
    return type(split(t)[0]) is int


def countdown(t):
    """Match F F or F x_n with a rigid seed and any remaining stack."""
    h, args = split(t)
    if h != F or not args:
        return False
    x = args[0]
    if x == F:
        return len(args) == 1 or rigid(args[1])
    n = 0
    while type(x) is tuple and len(x) == 2 and x[0] == F:
        k = x[1]
        if type(k) is int or len(k) != 1:
            return False
        # The binder must be unused.
        inner = beta(k[0], 0)
        if k != (lift(inner, 1),):
            return False
        x = inner
        n += 1
    # G(F,a) = lambda z. z a (F z), where a is already rigid.
    if not n or type(x) is int or len(x) != 1:
        return False
    z, operands = split(x[0])
    if z != 0 or len(operands) != 2 or operands[1] != (F, 0):
        return False
    a = beta(operands[0], 0)
    return rigid(a) and lift(a, 1) == operands[0]


def decide(src):
    # The comparison lemma is the only one that can certify weak divergence.
    v = three226.decide(src)
    if v:
        return v+"/226"
    todo = [blc.parse(src)]
    for _ in range(64):
        if not todo:
            break
        t = todo.pop()
        if not bounded(t):
            continue
        if countdown(t):
            return "full/225"
        h, args = split(t)
        if type(h) is int:
            todo.extend(args)
        elif not args:
            todo.append(h[0])
        else:
            todo.append(head_step(t))
    return None


def controls():
    check(countdown((F, F)))
    check(not countdown(((F, F), (0,))))
    check(not countdown((F, (F, (0,)))))
    for a in [0, (1, 0)]:
        x = (((0, lift(a, 1)), (F, 0)),)
        for _ in range(8):
            x = F, (lift(x, 1),)
            check(countdown(((F, x), (0,))))
    for src, label in [(blc.encode(full225.SOURCE), "full/225"),
                       (three226.SOURCE, "head/226")]:
        check(decide(src) == label)
        check(decide("01000010"+src) is None)
        check(decide("00"+src) == label.replace("head","full"))
    check(decide("000110"+blc.encode(full225.SOURCE)) == "full/225")


def main(write=False):
    controls()
    omit = set(read("archive47/decisions")) | set(read("round218/transfer"))
    copies = set(read("round219/copies49"))
    hits, remaining = [], []
    for n, folder, count in [(46,"round219/remaining46",7),
                             (47,"round219/remaining47",88),
                             (48,"rankings/remaining48",925),
                             (49,"round218/remaining49",586),
                             (50,"rankings/remaining50",4069)]:
        stats = Counter()
        for i,(src,r) in enumerate(read(folder).items(),1):
            if src in omit or src in copies or r["full"]!="unknown":
                continue
            check(len(src)==n)
            proof = decide(src)
            stats[proof] += 1
            if proof:
                head = "diverge" if proof.startswith("head/") else r["head"]
                check(head == r["head"] or r["head"]=="unknown")
                hits.append(dict(input=src,bits=n,row=r.get("row",i),
                                 specialist=r.get("specialist",""),head=head,
                                 full="diverge",proof=proof))
            elif n==46:
                remaining.append(r)
        check(sum(stats.values())==count)
        print(n, stats, flush=True)
    check([r["specialist"] for r in remaining]==["1","13","24","27","32"])
    emit("hits227",hits,write)
    emit("remaining46_227",remaining,write)


if __name__=="__main__":
    main(sys.argv[1:]==["--write"])
