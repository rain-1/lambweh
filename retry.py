"""Replay holdouts with a space-bounded Krivine machine."""

from blc import parse


def krivine(t, limit=100000, transitions=1000000):
    # Linked environment cells and unevaluated argument closures.
    env = None
    stack = []
    steps = 0
    for _ in range(transitions):
        if isinstance(t, int):
            for _ in range(t):
                env = env[1]
            t, env = env[0]
        elif len(t) == 2:
            stack.append((t[1], env))
            t = t[0]
        elif not stack:
            return steps
        elif steps == limit:
            break
        else:
            env = (stack.pop(), env)
            t = t[0]
            steps += 1
    return None


if __name__ == "__main__":
    import json
    import sys

    for name in sys.argv[1:]:
        with open(name) as source:
            for line in source:
                row = json.loads(line)
                late = {}
                for bits in row["unknown"]:
                    steps = krivine(parse(bits))
                    if steps is not None:
                        late[bits] = steps
                row["late_halts"] = late
                row["unknown"] = [s for s in row["unknown"] if s not in late]
                print(json.dumps(row))
