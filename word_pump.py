"""Discover a weak-head divergence proof in the word machine of note 217."""
from functools import lru_cache

from blc import parse
from induction import apply, split
from refine import beta, bounded
from word28 import SOURCE, act, clean, small, word
from word_counters import profile, prove

F = ((0, word("H", 0)),)
DIRECT = (apply(0, [word(w, 0) for w in ("H", "KK", "KKK")]),)


class Limit(Exception):
    pass


def rebase(y, steps=256):
    """Starting from F (y F), find an unconditional base law via a symbolic tail."""
    x, s = "", [y]
    for i in range(steps):
        if not x and not s:
            break
        if not x and len(s) >= 2:
            for j in range(1, len(s)):
                # For a suffix z of the next operand check z F unfolds to F s[:j].
                for k in range(len(s[j])):
                    z = s[j][k:]
                    try:
                        if small(z, [], len(z)) != ("", s[:j]):
                            continue
                    except IndexError:
                        continue
                    # Test the prefix on a fresh opaque operand X. Do not look past it.
                    h, args = "", s[:j] + ["X"]
                    for t in range(1, steps+1):
                        if not args or h.startswith("X"):
                            break
                        h, args = small(h, args, 1)
                        if h == "X":
                            if args == ["HX", "KKX", "KKKX"]:
                                return i, z, t, s[j][:k]
                            break
        if len(s) > 40 or len(x) > 60:
            break
        x, s = small(x, s, 1)


def resolve(x, s):
    """One action in the rebased machine. Top argument at the end."""
    if x:
        act(x[0], x[1:], s)
        return x[1:]
    y = s.pop()
    s.extend(("KKK"+y, "KK"+y, clean("H"+y)))
    return y


def enter(y, budget=25000, rounds=16):
    """Search for I(HI)^n B with a counter proof. Never use a partial summary."""
    count = 0

    @lru_cache(maxsize=None)
    def pair(x, a):
        nonlocal count
        count += 1
        if count > budget or len(x)+len(a) > 200:
            raise Limit
        s = [a]
        x = resolve(x, s)
        while s or x.startswith("R"):
            x = resolve(x, s) if x.startswith("R") else pair(x, s.pop())
        return x

    try:
        # The base acts on y with any external suffix. Keep all newly generated operands.
        s = [y]
        path = []
        for _ in range(rounds):
            if not s:
                break
            a = s.pop()
            v = ""
            for c in reversed(a):
                v = pair(v, clean("I"+v)) if c == "R" else clean(c+v)
            path.append((a, v))
            if v.startswith("I"):
                w = v[1:]
                n = 0
                while w.startswith("HI"):
                    n += 1
                    w = w[2:]
                    j = profile(w)
                    if j and (period := prove(j, n)):
                        return dict(path=path, entries=count, base=w, n=n,
                                    profile=j, cycle=period[:2])
            s.append(v)
            x = resolve("", s)
            while x:
                x = resolve(x, s)
    except (RecursionError, IndexError, Limit):
        return None
    finally:
        pair.cache_clear()


def decode(t, base):
    """Read a literal closed word over a given closed base."""
    letters = ""
    while t != base and len(letters) < 80:
        if type(t) is int:
            return None
        if len(t) == 2:
            c, u = "R", t[0]
            if t[1] != word("I", u):
                return None
        else:
            c, u = "K", t[0]
            op, args = split(u)
            if args and args[-1] == (1,):
                if len(args) >= 2 and args[-2] == word("R", 0):
                    c, u = "H", apply(op, args[:-2])
                else:
                    c, u = "I", apply(op, args[:-1])
        letters += c
        t = u
    return letters if t == base else None


def decide(bits, fuel=8):
    """A positive result proves weak-head divergence. None means unknown."""
    t = parse(bits)
    try:
        for i in range(fuel+1):
            if not bounded(t):
                break
            op, args = split(t)
            if not args:
                break
            if op in (F, DIRECT):
                y = decode(args[0], op)
                if y is not None and word(y, op) == args[0]:
                    base = rebase(y) if op == F else (0, "", 1, y)
                    if base and (law := enter(base[-1])):
                        return dict(head_steps=i, rebase=base, **law)
            t = apply(beta(op[0], args[0]), args[1:])
    except (RecursionError, IndexError, Limit):
        pass
    return None


if __name__ == "__main__":
    print(decide(SOURCE))
