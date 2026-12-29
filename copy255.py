"""An additive lower bound on variable occurrences. See note 255."""
from functools import cache
from reverse251 import run, N
from lift219 import read


def bound(start, words, u, mass, children, names, depth=120_000):
    @cache
    def cap(w):
        # Remove every interior segment. Do this only under U.
        if w.count(N) >= 2:
            i = w.index(N)
            j = len(w) - 1 - w[::-1].index(N)
            w = w[:i] + (N,) + w[j+1:]
        return tuple(c if c < 0 else u(cap(words[c])) for c in w)

    def edges(w):
        assert N not in w
        v, = children(w)
        l = 0
        for i, c in enumerate(v + (N,)):
            if c == N:
                if i > l:
                    z = cap(v[l:i])
                    if mass(z):
                        yield z
                l = i + 1

    # Postorder by descending copier count, leftmost first on ties.
    # An unvisited side branch costs zero. Charge repeated edges repeatedly.
    seen, value, stack = set(), {}, []
    reached = False
    w = start
    while True:
        if w not in seen:
            seen.add(w)
            ys = sorted(edges(w), key=mass, reverse=True)
            stack.append((w, ys, iter(ys)))
            reached = len(stack) == depth + 1
        while stack:
            parent, ys, it = stack[-1]
            w = None if reached else next(it, None)
            if w is not None:
                break
            value[parent] = max(names(parent), sum(value.get(t, 0) for t in ys))
            stack.pop()
        else:
            break
    assert reached
    return len(value), value[start].bit_length() - 1


def verify():
    sources = [b for b, r in read("round219/remaining47_247").items()
               if r["row"] == "547"]
    bits, = sources
    result = run(547, bits, 0, analyze=bound)
    print("547: states, lower bound exponent", result)
    assert result == (175664, 1421)


if __name__ == "__main__":
    if not __debug__:
        raise ValueError("assertions required")
    verify()
