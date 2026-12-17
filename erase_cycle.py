"""Find a demanded composition cycle behind a cancellation. Note 49."""

from algebra import free
from indexed import X, Y, Z, reaches, trace
from induction import split

F = "F"
ATOM = (F,)


def h(x):
    return ("H", x)


def b(x):
    return ("B", x)


def k(x):
    return ("K", x)


def peel(c):
    if c != F and c[0] == "B":
        t = c[1]
        for _ in range(2):
            if len(t) != 1 or t[0][0] != "K":
                return
            t = t[0][1]
        return t


def law(f):
    for outer, u in trace((f, X)):
        if type(u) != tuple or len(u) != 2 or u[0] != X:
            continue
        inner = reaches(((u[1], Y), Z), (X, (Z, (Z, (Y,)))))
        if inner:
            return [outer, inner]


def delayed(w):
    return len(w) > 1 and w[0] == h(ATOM)


class Cut(Exception):
    pass


def spine(word=None, limit=320):
    """A prefix of an eager computation, with all the enclosing actions."""
    path = []
    fuel = limit

    def act(w, x, outside=()):
        nonlocal fuel
        i = len(w)
        while i:
            i -= 1
            c = w[i]
            if c[0] == "B" and i and delayed(x) and (t := peel(w[i - 1])):
                # b[K^2 t] (b[u] x) reduces to F t for delayed x.
                i -= 1
                c, x = F, t
            path.append((outside + w[:i], c, x))
            fuel -= 1
            if fuel < 0 or len(x) > 100 or c == "?":
                raise Cut
            if c == F:
                x = act(x, (h(x),))
            elif c[0] == "H":
                x = c[1] + (b(x),)
            elif c[0] == "K":
                x = c[1]
            elif c[0] == "B":
                if len(x) == 1 and x[0][0] == "K":
                    x = x[0][1]
                else:
                    # Keep the outer copy of x until the inner call returns.
                    z = act(x, (k(c[1]),), outside=x)
                    x = act(x, z)
            else:
                raise ValueError("unknown action")
            path.pop()
        return x

    try:
        if word is None:
            act(ATOM, act(ATOM, ATOM))
        else:
            act(word, ("?",))
    except Cut:
        pass
    return path


def context(path):
    return tuple(a for p, _, _ in path for a in p)


def probe(w, limit=230000):
    """Memoized call-by-name. The probe x and the arbitrary tail ? are distinct."""
    terms = []
    ids = {}

    def node(tag, a=0, b=0):
        key = tag, a, b
        if key not in ids:
            ids[key] = len(terms)
            terms.append(key)
        return ids[key]

    def app(x, y):
        return node("@", x, y)

    def read(c):
        if c in (F, "?"):
            return node(c)
        tag, v = c
        t = read(v[-1])
        for a in reversed(v[:-1]):
            t = node("*", read(a), t)
        return node(tag, t)

    marker = node("x")
    t = marker
    for c in reversed(w):
        t = app(read(c), t)
    pending = []
    done = {}
    for j in range(limit):
        tag, a, v = terms[t]
        if tag == "x":
            return j
        if tag == "?":
            return
        if tag == "@":
            if t in done:
                t = done[t]
            else:
                pending.append((t, v))
                t = a
            continue
        if not pending:
            return
        source, y = pending.pop()
        if y is None:
            done[source] = t
            continue
        pending.append((source, None))
        if tag == F:
            t = app(y, node("H", y))
        elif tag == "H":
            t = node("*", a, node("B", y))
        elif tag == "K":
            t = a
        elif tag == "B":
            t = app(y, app(y, node("K", a)))
        elif tag == "*":
            t = app(a, app(v, y))
        else:
            raise ValueError("unknown action")


def solve():
    # Generalize a suffix behind two consecutive delays. Try short cuts first.
    w = context(spine())
    for n in range(1, len(w) - 2):
        segment = w[n:n + 3]
        if [c[0] for c in segment] != ["B", "H", "H"]:
            continue
        path = spine(segment)
        seen = {}
        for j, frame in enumerate(path):
            if frame not in seen:
                seen[frame] = j
                continue
            i = seen[frame]
            loop = context(path[i:j])
            if not loop or loop[0] != F:
                continue
            recur = probe(loop)
            if recur is None:
                break
            enter = probe(context(path[:i]))
            if enter is None:
                break
            reach = probe(w[:n])
            if reach is not None:
                return dict(prefix=n, start=i, end=j, probes=[reach, enter, recur])
            break


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 6):
        f, args = split(u)
        if args and args[0] == (f, f) and (laws := law(f)) and (p := solve()):
            return dict(p, rule="erase_cycle", cut=cut, laws=laws)
