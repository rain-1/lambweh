"""Record weak-head stack heights as observations, never as a proof."""

import json
import sys

from blc import parse


def sample(t, checkpoints=(100, 1000, 10000, 100000, 500000, 2000000, 10000000)):
    env = None
    stack = []
    peak = 0
    steps = 0
    record = []
    while steps < checkpoints[-1]:
        if isinstance(t, int):
            for _ in range(t):
                env = env[1]
            t, env = env[0]
        elif len(t) == 2:
            stack.append((t[1], env))
            peak = max(peak, len(stack))
            t = t[0]
        elif not stack:
            raise ValueError(f"halt after {steps} steps")
        else:
            steps += 1
            if steps in checkpoints:
                record.append({"step": steps, "pending": len(stack), "peak": peak})
            env = (stack.pop(), env)
            t = t[0]
    return record


if __name__ == "__main__":
    with open(sys.argv[1]) as source:
        for row in map(json.loads, source):
            for s in row["unknown"]:
                print(json.dumps({"bits": s, "trace": sample(parse(s))}), flush=True)
