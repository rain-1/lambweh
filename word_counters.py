"""An all-length counter check for the feedback family of notes 217 and 217a."""
from functools import lru_cache

from word28 import act


def profile(base):
    """Infer J by running B on the formal argument K(R(y))."""
    if not base or set(base) - set("HI"):
        return None
    s = ["KRY"]
    for i, c in enumerate(base):
        act(c, base[i+1:], s)
    s.reverse()
    if s[0] != "RRY" or s[-2:] != ["KRY", "KKRY"]:
        return None
    if len(s) < 5 or any(w not in ("KKRRY", "KKKRRY") for w in s[1:-2]):
        return None
    return tuple(len(w)-3 for w in s[1:-2])


def counter(start, letters, reset):
    for e in letters:
        start = start-1 if start else reset(e)
    return start


def grades(profile, n, d):
    """g_d(j) by backward induction, with a window of width 4-d at c."""
    e = (3, 4) + tuple(i+1 for i in profile) + (3,) + (4,)*(n+1)
    m = len(e)
    g = list(range(-m, 4))
    for j in reversed(range(m)):
        g[j] = counter(0, e[j:], lambda a: g[j+a-d])
    return g


def check_index(profile, n):
    """Test the sufficient conditions of 217b for one index."""
    f, g, i = (grades(profile, n, d) for d in range(3))
    # R(IIW) -> K^e P. The first 2 acts on HP, the following 3 on its result.
    e = counter(f[1], (3, 3) + profile + (2,) + (3,)*(n+1), f.__getitem__)
    if e == 0:
        b = counter(f[1], (3, 3) + profile, f.__getitem__)
    elif e == 1:
        b = counter(f[3], (4,) + tuple(a+1 for a in profile), f.__getitem__)
    else:
        return None
    if b > n or g[1] or g[2] or i[0]:
        return None
    return e, b


def state(profile, n):
    """Exact state whose repetition permits stopping. See 217a."""
    c = len(profile)+3
    windows = tuple(tuple(grades(profile, n, d)[c:c+4-d]) for d in range(3))
    return n % 12, min(n, 3), windows


@lru_cache(maxsize=1024)
def prove(profile, start=1):
    """Return a finite prefix plus period, or None. Entries cover all n >= start."""
    if len(profile) < 2 or set(profile) - {2, 3} or type(start) != int or start < 1:
        raise ValueError("need a profile over 2,3 and a positive starting index")
    seen, witness = {}, []
    n = start
    while True:
        key = state(profile, n)
        if key in seen:
            return seen[key], n - seen[key], tuple(witness)
        value = check_index(profile, n)
        if value is None:
            return None
        witness.append(value)
        seen[key] = n
        n += 1


if __name__ == "__main__":
    j = profile("HHIIHHIIHIHIHIHIHH")
    print("J", j)
    print("cycle starts, period, (e,b)", prove(j))
