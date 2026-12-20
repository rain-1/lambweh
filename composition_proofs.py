"""Two kinds of cuts in composition words. Replay notes 125 and 126."""

import argparse
import csv
import json
from pathlib import Path

import blc
from composition_rounds import source

ROOT = Path(__file__).parent / "results"
DATA = ROOT / "composition"


def shape(t):
    """Invert source and check the whole term, including all binding indices."""
    try:
        rhs = t[1][0][1][0]
        power = 0
        while len(rhs) == 2 and rhs[0] == 1:
            power += 1
            rhs = rhs[1]
        w = rhs[0][0]
        order = []
        while w != 0:
            op, w = w
            if op not in (1, 2):
                return
            order.append(2 - op)
        if set(order) == {0, 1} and power and t == source(order, power):
            return tuple(order), power
    except (IndexError, TypeError, ValueError):
        return


class Limit(Exception):
    pass


class Cuts:
    """0 is rigid, 1 is Q, i and -i are b(payload[i]) and c(payload[i])."""

    def __init__(self, order, width=5000, cap=100000):
        self.order = order
        self.width = width
        self.cap = cap
        self.ids = {}
        self.payload = [(), ()]
        self.pure = [True, False]

    def terminal(self, word):
        return all(i >= 0 and self.pure[i] for i in word)

    def box(self, word):
        if word not in self.ids:
            if len(self.ids) >= self.cap:
                raise Limit
            self.ids[word] = len(self.payload)
            self.payload.append(word)
            self.pure.append(self.terminal(word))
        return self.ids[word]

    def root(self):
        return tuple((1, -self.box((1,)))[i] for i in self.order)

    def children(self, word):
        tasks = set()

        def join(a, z):
            if len(a) + len(z) > self.width:
                raise Limit
            if 0 not in a or 0 not in z:
                return a + z
            # At most one separator in either operand, even inside a box.
            i, j = a.index(0), z.index(0)
            middle = a[i + 1 :] + z[:j]
            if not self.terminal(middle):
                tasks.add(middle)
            return a[:i] + z[j:]

        v = (0,)
        for i in reversed(word):
            if i == 1:
                u = (self.box(v),)
                operands = u, (-self.box(u),)
            elif abs(i) >= 2:
                operands = self.payload[abs(i)], v if i > 0 else (self.box(v),)
            else:
                raise ValueError("unseparated goal")
            v = ()
            for k in self.order:
                v = join(v, operands[k])
        join((0,), join(v, (0,)))
        return tasks

    def prove(self):
        # Postorder without recursion. Every dependency must have a smaller rank.
        root = self.root()
        ranks = {}
        active = set()
        todo = [(root, None)]
        edges = 0
        while todo:
            w, children = todo.pop()
            if w in ranks:
                continue
            if children is None:
                if w in active or len(active) + len(ranks) >= self.cap:
                    return
                active.add(w)
                children = self.children(w)
                edges += len(children)
                todo.append((w, children))
                todo.extend((v, None) for v in children if v not in ranks)
            else:
                active.remove(w)
                ranks[w] = 1 + max((ranks[v] for v in children), default=0)
        return dict(
            rule="rigid cuts",
            verdict="halt",
            goals=len(ranks),
            edges=edges,
            height=ranks[root],
            payloads=len(self.ids),
            longest=max(map(len, ranks)),
        )


class Factors:
    """Find a recurrent Q call by acting with adjacent pairs on opaque tails.

    For pi(u,v) = v u^k and power two. Each word is a tuple of letter IDs.
    X can represent any trailing expression. It can be copied but never called.
    """

    Q = 0
    X = 1

    def __init__(self, k, width=10000):
        self.k = k
        self.width = width
        self.letters = [("Q", ()), ("X", ())]
        self.ids = {}

    def letter(self, tag, word):
        key = tag, word
        if key not in self.ids:
            if len(word) > self.width or len(self.ids) > self.width:
                raise Limit
            self.ids[key] = len(self.letters)
            self.letters.append(key)
        return (self.ids[key],)

    def b(self, u):
        return self.letter("b", u)

    def h(self, u):
        return self.letter("h", u)

    def w(self, u):
        return self.h(self.b(u)) + u * self.k

    def phi(self, u):
        w = self.w(u)
        return self.act(w, self.h(w))

    def template(self, v):
        return self.phi(self.phi(self.b(v)))

    def act(self, w, v):
        for i in reversed(w):
            tag, u = self.letters[i]
            if tag == "b":
                v = v + u * self.k
            elif tag == "h":
                v = self.b(v)
                for _ in range(2):
                    v = self.act(u, v)
            elif tag == "Q":
                v = self.template(v)
            else:
                raise ValueError("opaque function inspected")
            if len(v) > self.width:
                raise Limit
        return v

    def pairs(self, word):
        seen = set()
        todo = [word]
        while todo:
            w = todo.pop()
            if w in seen:
                continue
            seen.add(w)
            yield from zip(w, w[1:])
            todo.extend(
                self.letters[i][1] for i in w if self.letters[i][0] in ("b", "h")
            )

    def prove(self):
        # P Q reduces to w(Q) (h(w(Q))). Its operand, opened at X,
        # executes w(Q) twice. The second execution starts with Q.
        q = (self.Q,)
        first = self.act(self.w(q), self.b((self.X,)))
        if first[-1] != self.Q or self.w(q)[-1] != self.Q:
            return

        # A Q call with arbitrary nonempty prefix X and last letter Q.
        layer = {self.template((self.X, self.Q)): []}
        seen = set()
        for _ in range(3):
            following = {}
            for w, path in layer.items():
                for a, d in self.pairs(w):
                    if (a, d) in seen or self.X in (a, d):
                        continue
                    seen.add((a, d))
                    if len(seen) > 512:
                        raise Limit
                    p = path + [self.letters[a][0] + self.letters[d][0]]
                    try:
                        v = self.act((d,), (self.X,))
                        if a == self.Q and len(v) > 1 and v[-1] == self.Q:
                            return dict(
                                rule="recurrent factor", verdict="diverge", pairs=p
                            )
                        following.setdefault(self.act((a,), v), p)
                    except (Limit, ValueError):
                        continue
            layer = following


def prove(t):
    info = shape(t)
    if not info:
        return
    order, power = info
    try:
        if power == 1:
            proof = Cuts(order).prove()
        elif power == 2 and order == (1,) + (0,) * (len(order) - 1):
            k = len(order) - 1
            if k <= 3:
                proof = Factors(k).prove()
            else:
                # The exponent calculation in note 126 applies without
                # unrolling the powers. Keep this distinct from search.
                proof = dict(rule="suffix theorem", verdict="diverge", exponent=k)
        else:
            return
        if proof:
            return dict(mode="full", order=list(order), power=power, **proof)
    except (Limit, RecursionError):
        return


def panel():
    with (ROOT / "arguments/remaining45.csv").open() as f:
        ids = {r["input"]: i for i, r in enumerate(csv.DictReader(f), 1)}
    with (ROOT / "returns/remaining45.csv").open() as f:
        before = list(csv.DictReader(f))
    proofs = []
    remaining = []
    for r in before:
        bits = r["input"]
        p = prove(blc.parse(bits))
        if p:
            proofs.append(dict(input=bits, row=ids[bits], **p))
        else:
            remaining.append(r)
    return proofs, remaining


def replay(write=False):
    proofs, remaining = panel()
    ledger = DATA / "proofs.json"
    rest = DATA / "remaining45.csv"
    if write:
        DATA.mkdir(exist_ok=True)
        ledger.write_text(json.dumps(proofs, indent=2) + "\n")
        with rest.open("w", newline="") as f:
            writer = csv.DictWriter(
                f,
                fieldnames=("input", "head", "full", "head_goal", "full_goal"),
                lineterminator="\n",
            )
            writer.writeheader()
            writer.writerows(remaining)
    with rest.open() as f:
        if proofs != json.loads(ledger.read_text()) or remaining != list(
            csv.DictReader(f)
        ):
            raise ValueError("composition ledger mismatch")
    for p in proofs:
        print(p)
    print(len(remaining), "full questions open at 45 bits")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write", action="store_true", help="replace the saved panel results"
    )
    replay(parser.parse_args().write)
