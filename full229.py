"""One-copy and two-copy countdowns to a rigid head, note 229."""
from blc import parse
from external49 import const, iterate, trace
from induction import split, apply
from refine import beta, bounded, lift


def level(x, r):
    a = lift(x, 1)
    return ((a, const(0)), iterate(lambda y: (a, y), r, 0)),


def build(u, r, s):
    return ((0, iterate(lambda a: level(a, r), s, 0)), lift(u, 1)),


def decide(bits):
    t = parse(bits)
    for _ in range(20):
        if not bounded(t):
            break
        f, args = split(t)
        if type(f) is int:
            break
        if args and args[0] == f:
            op, operands = split(f[0])
            if op == 0 and len(operands) == 2:
                u = beta(operands[1], 0)
                core = u
                if type(core) is tuple and len(core) == 1:
                    if core != const(beta(core[0], 0)):
                        break
                    core = beta(core[0], 0)
                if type(split(core)[0]) is int:
                    for r in (1, 2):
                        for s in range(1, 4):
                            if f == build(u, r, s):
                                return "full"
        if args:
            t = apply(beta(f[0], args[0]), args[1:])
        else:
            t = f[0]
    return None


def controls():
    for r in (1,2):
        for s in (1,2):
            for d in (0,1):
                u = iterate(const, d, 0)
                f = build(u, r, s)
                ps = [iterate(lambda a: level(a, r), i, f) for i in range(6)]
                for i in range(1,4):
                    for j in range(1,4):
                        tail = iterate(lambda a: (ps[i-1], a), r, ps[j])
                        trace((ps[i], ps[j]), lambda t: split(t)[0]==0 and tail in split(t)[1])


if __name__ == "__main__":
    from lift219 import read
    controls()
    for name in ("round219/remaining47","round218/remaining49"):
        for bits,r in read(name).items():
            if decide(bits):
                print(name,r["row"],bits)
