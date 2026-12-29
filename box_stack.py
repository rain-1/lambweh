"""An automated weak-head divergence test for stack words. Lambweh note 198.

A successful search returns the number of F/H steps to the invariant.
The symbolic machine checks each move against literal beta substitution.
"""
from functools import cache

from blc import encode, parse
from reachable import Miss, Syntax

H = ((0, ((((3, (1, 0)),),),)),)
F = (((0, H), 0),)


def require(ok):
    if not ok:
        raise Miss


class Machine:
    def __init__(self):
        g = self.g = Syntax(200000)
        self.x, self.y = g.intern(0), g.intern(1)
        self.f, self.h = g.pack(F), g.pack(H)
        self.info = {self.f: ("F", None), self.h: ("H", None)}
        self.frames = []
        self.moves = 0

    def unary(self, kind, u):
        g = self.g
        if kind == "K":
            a = g.intern((u,))
        else:
            body = g.apply(u, g.apply(self.y, self.x))
            a = g.intern((g.intern((body,)),))
        self.info[a] = (kind, u)
        return a

    def composition(self, u, v):
        g = self.g
        body = g.apply(u, g.apply(v, self.x))
        a = g.intern((body,))
        self.info[a] = ("W", (u, v))
        return a

    def check_beta(self, op, arg, result):
        body, = self.g.nodes[op]
        require(self.g.plug(body, arg) == result)

    def follow(self, op, arg, limit):
        """Yield before each F/H event. A frame stores a prefix and an operand."""
        stack = [op]
        g = self.g
        scans = 0
        while self.moves <= limit:
            scans += 1
            if scans > 200000:
                raise Miss
            if not stack:
                if not self.frames:
                    return
                stack, extra = self.frames.pop()
                stack.append(arg)
                arg = extra
            op = stack.pop()
            mode, v = self.info[op]
            if mode == "W":
                u, w = v
                self.check_beta(op, arg, g.apply(u, g.apply(w, arg)))
                stack.extend((u, w))
            elif mode == "B":
                result = self.composition(v, arg)
                self.check_beta(op, arg, result)
                arg = result
            elif mode == "K":
                self.check_beta(op, arg, v)
                arg = v
            else:
                yield stack, op, arg
                self.moves += 1
                if mode == "F":
                    self.check_beta(op, arg, g.apply(arg, self.h, arg))
                    self.frames.append((stack, arg))
                    stack, arg = [arg], self.h
                else:
                    new = self.unary("K", self.unary("B", arg))
                    self.check_beta(op, arg, g.apply(arg, new))
                    stack.append(arg)
                    arg = new

    def letters(self, w):
        todo = [w]
        while todo:
            u = todo.pop()
            mode, v = self.info[u]
            if mode == "W":
                todo.extend(reversed(v))
            else:
                yield u

    def flatten(self, ws):
        return tuple(v for w in ws for v in self.letters(w))

    def unbox(self, ws):
        ans = []
        for w in ws:
            mode, v = self.info[w]
            require(mode == "B")
            ans.append(v)
        return self.flatten(ans)

    def witness(self, stack, op, arg):
        """Check stack credit and one of the inductive suffixes."""
        if op != self.h:
            return

        @cache
        def weight(w):
            mode, v = self.info[w]
            if mode == "W":
                return cost(v)
            if mode == "F":
                return 2, 0
            if mode == "H":
                return 1, 0
            require(mode == "B")
            d, c = weight(v)
            return d, c+1

        def cost(words):
            d = c = 0
            for w in words:
                more, need = weight(w)
                c = max(c, need-d)
                d += more
            return d, c

        try:
            r = tuple(self.letters(arg))
            pivots = [i for i, t in enumerate(r) if t == self.h]
            require(len(pivots) >= 3)
            i = pivots[-3]
            require(pivots[-2:] == [i+2, i+4] and len(r) > i+5)
            u = r[:i]
            y = self.unbox(r[i+1:i+2])
            x = self.unbox(r[i+3:i+4])
            p = r[i+5:]
            p1 = self.unbox(p)
            p2 = self.unbox(p1)
            p3 = self.unbox(p2)
            x1 = self.unbox(x)
            blocks = (u, y, x, x1, p, p1, p2, p3, r)
            price = [cost(w) for w in blocks]
            require(all(d > 0 and c <= 3 for d, c in price))
            reserve = 0
            for (prefix, _) in self.frames:
                d, c = cost(prefix)
                require(reserve >= c)
                reserve += d + 1
            d, c = cost(stack)
            require(reserve >= c and reserve+d >= 3)
            return len(self.frames), reserve+d, [len(w) for w in blocks], price
        except Miss:
            return None


def discover(t, limit=80, *, detailed=False):
    """Start from F or H with an initial list of word operands."""
    m = Machine()

    def launch(v, rest):
        if v == F or v == H:
            return [m.g.pack(v)] + rest
        if type(v) is tuple and len(v) == 2:
            return launch(v[0], [decode(v[1])] + rest)
        raise Miss

    def decode(t):
        if t == F or t == H:
            return m.g.pack(t)
        if type(t) is tuple and len(t) == 1:
            s = t[0]
            if type(s) is tuple and len(s) == 2:
                p, q = s
                if type(q) is tuple and len(q) == 2 and q[1] == 0:
                    return m.composition(decode(p), decode(q[0]))
        raise Miss

    try:
        # The wrapper (λx.xx) t is a direct head step.
        if type(t) is tuple and len(t) == 2 and t[0] == ((0, 0),):
            t = t[1], t[1]
        op, arg, *extras = launch(t, [])
        for extra in reversed(extras):
            m.frames.append(([], extra))
        for st, a, b in m.follow(op, arg, limit):
            proof = m.witness(st, a, b)
            if proof:
                return (m.moves, proof) if detailed else m.moves
    except (Miss, RecursionError, ValueError):
        return None


def test():
    source = "0100011010000101100001100000000111110011101010"
    t = parse(source)
    require(t == (((0, 0),), F))
    require(encode(t) == source)
    print(discover(t, detailed=True))
    require(discover((F, F)) == 52)
    require(discover(t, 51) is None)
    require(discover((F, H)) is None)
    require(discover((H, H)) is None)
    require(discover((((0,),), t)) is None)
    # Check four complete returns by replaying the machine further.
    m = Machine()
    expected = (179, 30, 1, 1, 15, 19, 36, 69, 72)
    checkpoints = 0
    for st, a, b in m.follow(m.f, m.f, 76):
        if m.moves < 52 or (m.moves-52) % 6:
            continue
        frames, reserve, lengths, prices = m.witness(st, a, b)
        u, y, x, x1, p, p1, p2, p3, r = lengths
        du, dp = prices[0][0], prices[4][0]
        require(frames == 8 and (y, x, x1) == (6, 8, 10))
        require((reserve, u, p, p1, p2, p3, r, du, dp) == expected)
        print(m.moves, reserve, lengths)
        expected = (reserve + 2*du + 42 + dp,
                    u + 26 + 2*p3, p+1, 2*p1+1, 3*p2+9, 3*p3+r+10,
                    r + 27 + 2*p3, du+71+2*dp, 4*dp+du+74)
        checkpoints += 1
    require(checkpoints == 5)


if __name__ == "__main__":
    test()
