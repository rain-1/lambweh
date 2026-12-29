"""A lower bound on compulsory head work for specialist 28. Note 213f."""
import blc
from refine import beta, lift
from induction import split, apply

SOURCE = "0100011010000110000101110011000011100011000110"
PREFIX = ["RIIHH", "KIIHH", "KKIIHH", "IRIHH"]
BASE = "RRIHH"


def clean(x):
    while "RK" in x or "IK" in x or "HK" in x:
        x = x.replace("RK", "").replace("IK", "K").replace("HK", "I")
    return x


def act(letter, tail, stack):
    if letter == "R":
        stack.append(clean("I" + tail))
    elif letter == "K":
        stack.pop()
    elif letter == "I":
        stack.append("K" + stack.pop())
    elif letter == "H":
        y = stack.pop()
        stack.extend(["K" + y, clean("R" + y)])
    else:
        raise ValueError(letter)


def small(x, stack, count):
    stack = stack[::-1]
    for _ in range(count):
        if not x:
            x = stack.pop()
            stack.append(clean("H" + x))
        else:
            act(x[0], x[1:], stack)
            x = x[1:]
    return x, stack[::-1]


def lower(power=4096, limit=800000):
    done = {}
    frames = []
    x, stack = "", ["H"]
    total = 0
    while total.bit_length() <= power:
        if len(done) + len(frames) > limit:
            raise RuntimeError((len(done), len(frames), total.bit_length()))
        if x.startswith("R"):
            x = x[1:]
            act("R", x, stack)
        elif stack:
            y = stack.pop()
            key = x, y
            if key in done:
                x, cost = done[key]
                total += cost
                continue
            frames.append((stack, key, total))
            if x:
                stack = [y]
                act(x[0], x[1:], stack)
                x = x[1:]
            else:
                x = y
                stack = ["KKK" + y, "KK" + y, clean("H" + y)]
                total += 1
        elif frames:
            stack, key, start = frames.pop()
            done[key] = x, total - start
        else:
            raise RuntimeError("would need the original suffix")
    return len(done), len(frames), total.bit_length()


def word(w, x):
    for tag in reversed(w):
        a = lift(x, 1)
        if tag == "K":
            x = (a,)
        elif tag == "I":
            x = ((a, (1,)),)
        elif tag == "R":
            x = x, word("I", x)
        elif tag == "H":
            x = (((a, word("R", 0)), (1,)),)
        else:
            raise ValueError(tag)
    return x


def require(ok):
    if not ok:
        raise ValueError("word identity")


def controls():
    f = ((0, word("H", 0)),)
    require(blc.encode((((0, 0),), f)) == SOURCE)
    # The symbolic H, I, K actions work with independent free variables.
    for tag, goal in (("H", ((0, word("R", 1)), word("K", 1))),
                      ("I", (0, word("K", 1))), ("K", 0)):
        require(beta(word(tag, 0)[0], 1) == goal)
    require(beta(word("K", 0)[0], word("I", word("K", 0))) == 0)
    for tag, goal in (("IK", "K"), ("HK", "I")):
        body = word(tag, 0)[0]
        op, args = split(body)
        require(apply(beta(op[0], args[0]), args[1:]) == word(goal, 0)[0])
    require(small("", [""], 13) == ("", PREFIX + ["H" + BASE, "KRIHH", "KIHH", "HRHH", "KHH"]))
    require(small("", PREFIX + ["X"], 90) == ("X", ["HX", "KKX", "KKKX"]))
    require(small(BASE, [], len(BASE)) == ("", PREFIX))


if __name__ == "__main__":
    controls()
    print(lower())
