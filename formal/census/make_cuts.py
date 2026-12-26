"""Only postorder and shared word names are exported. No terminal shortcuts."""
from pathlib import Path
import composition_proofs as m


def emit(p, name):
    c = m.Cuts(p)
    c.terminal = lambda w: not w
    children = c.children
    tasks = {}
    counts = [0, 0]
    box = c.box

    def counted(w):
        counts[0] += 1
        counts[1] += len(w)
        return box(w)

    def visit(w):
        vs = children(w)
        tasks[w] = vs
        return vs

    c.children = visit
    c.box = counted
    print(name, c.prove(), counts)
    goals = []
    done = set()
    todo = [(c.root(), False)]
    while todo:
        w, ready = todo.pop()
        if w in done:
            continue
        if ready:
            assert tasks[w] <= done
            done.add(w)
            goals.append(w)
        else:
            todo.append((w, True))
            todo.extend((u, False) for u in sorted(tasks[w]))
    assert len(goals) == len(tasks)

    def code(i):
        if i in (0, 1):
            return i
        return 2 * abs(i) + (i < 0)

    def line(w):
        return " ".join(str(code(i)) for i in w) + "\n"

    Path(name + ".txt").write_text("".join(map(line, c.payload)) + "#\n" +
                                   "".join(map(line, goals)))
    print("root", line(c.root()), "letters", sum(map(len, goals)))


if __name__ == "__main__":
    emit((1, 1, 0), "cuts5")
    emit((0, 1, 1), "cuts6")
