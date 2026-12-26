"""Select candidate packets by the old index. The checked Lean pass does not trust the index."""

import argparse
import struct
from pathlib import Path

from lookup_pages import Pages


def census(db, length):
    p = Pages(db, "closed")
    try:
        # The directory indexes variable-size integer keys with a leading sentinel.
        for i in range(len(p.offsets) - 1):
            if p.meta["first"][i].bit_length() > length + 1:
                break
            if i + 1 < len(p.meta["first"]) and p.meta["first"][i + 1] < (1 << length):
                continue
            for (record,) in struct.iter_unpack("<Q", p.page(i)):
                code = record >> 3
                if code.bit_length() == length + 1:
                    yield code - (1 << length), record & 7
    finally:
        p.close()


def split(db, target):
    # Unused lambdas cost two bits. Pad to 43 for odd lengths and 44 for even.
    # This preserves full normalization, never use it for the weak-head question.
    questions = {}
    for b in target.read_text().splitlines():
        if not b or set(b) - set("01") or len(b) > 44:
            raise ValueError(b)
        questions.setdefault((44 - len(b) % 2, int(b, 2)), []).append(b)
    pos = neg = unknown = 0
    with open("negative.bits", "w") as no, open("unknown.bits", "w") as todo:
        for n in (43, 44):
            for i, status in census(db, n):
                for b in questions.pop((n, i), []):
                    if status in (1, 2):
                        print(b, file=no)
                        neg += 1
                    elif status == 3:
                        print(b, file=todo)
                        unknown += 1
                    else:
                        raise ValueError(status)
    with open("positive.bits", "w") as yes:
        for group in questions.values():
            for b in group:
                print(b, file=yes)
                pos += 1
    print("normal", pos, "divergent", neg, "unknown", unknown)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("db", type=Path)
    p.add_argument("candidates", type=Path)
    args = p.parse_args()
    split(args.db, args.candidates)
