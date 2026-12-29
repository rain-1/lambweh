"""Audit exact-width 50 accounting through note 257. See note 259."""
from collections import Counter
import json

import benchmark49
from blc import encode, parse
from lift219 import check, read
from nf_reduce import goals
from score_frontier import ARCHIVE, later_answers


def main():
    summary = json.loads((ARCHIVE/"summary50.json").read_text())
    full = summary["full"]["total"]
    late = later_answers(50)
    # Independent extraction of positive evidence, without deriving
    # positivity by subtracting an open or a negative list.
    check(late == benchmark49.later(50))
    pending = {b for b,r in read("rankings/remaining50").items() if r["full"] == "unknown"}
    check(len(pending) == 4497 and not pending.intersection(late))
    changes = Counter()
    wins = set()
    for path in ["round218/transfer"] + ["round219/hits"+str(i) for i in range(227,258,5)]:
        for b,r in read(path).items():
            if len(b) != 50:
                continue
            pending.remove(b)
            changes[r["full"]] += 1
            if r["full"] == "halt":
                wins.add(int(r["row"]))
    check(changes == {"halt": 6, "diverge": 478})
    check(wins == {1584,1611,1639,1767,1878,1899})
    check(len(pending) == 4013)
    check(full["unknown"] == len(late) + 35183 + sum(changes.values()) + len(pending))
    positives = full["halt"] + len(late) + changes["halt"]
    negatives = full["diverge"] + 35183 + changes["diverge"]
    check(positives + negatives + len(pending) == summary["total"])
    print("50 through note 257", positives, negatives, len(pending))

    marks = Counter()
    shortlist = read("archive50/50")
    for b,r in shortlist.items():
        check(len(b) == 50 and b not in pending)
        check(tuple(map(encode,goals(parse(b)))) == (r["exceptional_goal"],))
        check(r["positive"] == ("later" if b in late else "halt"))
        marks[r["positive"]] += 1
    check(marks == {"halt": 100, "later": 1383})
    check(sum(benchmark49.literal(parse(b)) for b in shortlist) == 1105)
    check(len({r["exceptional_goal"] for r in shortlist.values()}) == 1382)
    from board258 import T
    check(list(shortlist)[1014] == T)
    print("shortlist", marks)


if __name__ == "__main__":
    main()
