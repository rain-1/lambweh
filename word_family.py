"""A finite rectangle for two unbounded word lengths. See note 217c."""

from itertools import product

from word_counters import check_index, grades, profile


IDENTITY = {(a, b): (0, 1, 2, 3) for a in range(4) for b in range(4)}


def prepend(maps, digit):
    """Prepend 3 or 4 to a word, updating all possible counter maps."""
    return {r: (values[r[digit-3]],) + values[:3] for r, values in maps.items()}


def extend(maps, windows, digit):
    maps = prepend(maps, digit)
    rows = []
    for window in windows:
        reset = window[-2:]  # offsets 3-d-1, 4-d-1
        rows.append((maps[reset][0],) + window[:-1])
    return maps, rows


def stream_index(reversed_j, n):
    """Consume J once from right to left with bounded memory."""
    require(1 <= n <= 16)
    windows = [(0, 1, 2, 3), (0, 1, 2), (0, 1)]
    maps = block = IDENTITY
    for u in (4,)*(n+1) + (3,):
        maps, windows = extend(maps, windows, u)
    length = 0
    for digit in reversed_j:
        require(digit in (2, 3))
        length = min(2, length+1)
        maps, windows = extend(maps, windows, digit+1)
        block = prepend(block, digit+1)
    require(length == 2)
    maps, windows = extend(maps, windows, 4)
    f, g, _ = windows
    _, windows = extend(maps, windows, 3)
    if g[0] or g[1] or windows[2][0]:
        return None

    def run(c, digits):
        for u in digits:
            c = c-1 if c else f[u-1]
        return c

    c = block[f[1:3]][run(0, (1, 3, 3))]
    e = run(c, (2,) + (3,)*(n+1))
    if e > 1:
        return None
    b = c if not e else block[f[2:4]][run(0, (3, 4))]
    return (e, b) if b <= n else None


def j_list(k):
    return (2,) + (3,)*k + (2, 3)


def window(k, n, i):
    return tuple(tuple(grades(j_list(k), n, d)[i:i+4-d]) for d in range(3))


def predicted(k, n):
    allowed = (k % 2 == 1, k % 3 == 2, k % 2 == 1,
               True, k % 6 == 5, True)
    if not allowed[n % 6]:
        return None
    if n % 2:
        return 0, 0
    return 1, 2 if (k+n) % 4 == 1 else 0


def require(ok):
    if not ok:
        raise ValueError("two-parameter check failed")


def checks():
    # The final run has n+1 copies of four. For k=4, its index is 10.
    require(window(4, 5, 10) == window(4, 17, 10))
    for n in range(1, 17):
        # The middle run has k copies of four and starts at index 3.
        require(window(4, n, 3) == window(16, n, 3))
    for k in range(1, 16):
        require(profile("HHIIHHII" + "HI"*(k-1) + "HH") == j_list(k))
        for n in range(1, 17):
            require(check_index(j_list(k), n) == predicted(k, n))
            require(stream_index(reversed(j_list(k)), n) == predicted(k, n))
    print("Both periods, all 240 entries and the streaming checker agree.")
    for size in range(2, 8):
        for j in product((2, 3), repeat=size):
            for n in range(1, 17):
                require(check_index(j, n) == stream_index(reversed(j), n))
            for n in range(5, 17):
                require(check_index(j, n) == check_index(j, n+12))
    print("Streaming and periodicity checks also passed on all 252 short profiles.")


if __name__ == "__main__":
    checks()
