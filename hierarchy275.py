"""Recognize and compare iterated hierarchy constructors. See reports/275-hierarchy.md."""
import argparse
from dataclasses import dataclass
from math import comb

import blc
import minimal274 as path


def program(e, k):
    if k < 0:
        raise ValueError("negative level")
    head = (0, 0)
    for _ in range(k):
        head = 0, head
    return (head,), ((e,),)


def shortest(k, forest, *, strict=False):
    """Shortest representative in the positive path family, counting the source."""
    base = blc.parse(path.shortest(forest))
    e = base[1][0][0]
    if strict and (path.winning(forest) or k % 2):
        e = e, 0
    return blc.encode(program(e, k))


@dataclass(frozen=True)
class Certificate:
    level: int
    forest: tuple
    letters: str
    strict: bool

    @property
    def key(self):
        return self.level, self.forest


def recognize(bits):
    t = blc.parse(bits)
    try:
        body, e = t[0][0], t[1][0][0]
    except (IndexError, TypeError):
        raise ValueError("expected a shared constructor") from None
    k = -1
    while isinstance(body, tuple) and len(body) == 2 and body[0] == 0:
        k += 1
        body = body[1]
    if k < 0 or body != 0 or t != program(e, k):
        raise ValueError("expected a right-associated sharing wrapper")
    letters, f = path.classify(blc.encode(path.program(e)))
    if not f:
        raise ValueError("no positive path certificate")
    return Certificate(k, f, letters, path.zero_output(t) == path.ZERO)


def replay():
    fast = classes = 0
    seen = {}
    for k in range(6):
        for m in range(3, 9-k):
            count = 0
            for e in path.trees(m, 1):
                bits = blc.encode(program(e, k))
                letters, f = path.classify(blc.encode(path.program(e)))
                if not f:
                    try:
                        recognize(bits)
                    except ValueError:
                        continue
                    raise AssertionError("unsupported path")
                c = recognize(bits)
                assert c.key == (k, f) and c.letters == letters
                for strict in (False, True):
                    if strict and not c.strict:
                        continue
                    key = (c.key, strict)
                    seen[key] = min(seen.get(key, len(bits)), len(bits))
                count += 1
            assert count == comb(2*m - 1, m - 3)
            fast += count
    for ((k, f), strict), length in seen.items():
        witness = shortest(k, f, strict=strict)
        assert len(witness) == length
        c = recognize(witness)
        assert c.key == (k, f) and (not strict or c.strict)
        classes += not strict
    assert recognize("010001100110100000010101101101010").key == (1, ((),))
    assert recognize("0100011001101000000101011011001101010").strict
    print(f"Through 49 bits: {fast} positive paths, {classes} classes, "
          f"{len(seen)-classes} with strict representatives")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("terms", nargs="*")
    args = parser.parse_args()
    if not args.terms:
        replay()
    else:
        results = []
        for term in args.terms:
            try:
                c = recognize(term)
            except ValueError as exc:
                parser.error(str(exc))
            print(term, c.letters, "level", c.level, "selector", path.ordinal(c.forest),
                  "strict" if c.strict else "identity at zero")
            print("Shortest at this key", shortest(*c.key))
            print("Shortest strict at this key", shortest(*c.key, strict=True))
            results.append(c.key)
        if len(results) == 2:
            a, b = results
            if a == b:
                print("Same key. Exact order undecided.")
            else:
                print("First wins eventually" if a > b else "Second wins eventually")
