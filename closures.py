"""Count head steps via memoization of closures with interned environments."""


def count_steps(t, limit=200000):
    ids = {}
    nodes = []

    def intern(t, env):
        if isinstance(t, int):
            return env[t]
        key = (t, env)
        if key not in ids:
            ids[key] = len(nodes)
            nodes.append(key)
        return ids[key]

    root = intern(t, ())
    answers = {}
    stack = []
    cur = root
    for _ in range(limit):
        if cur not in answers:
            term, env = nodes[cur]
            if len(term) == 1:
                answers[cur] = (cur, 0)
            else:
                f, x = term
                stack.append((cur, intern(x, env), 0))
                cur = intern(f, env)
                continue
        if not stack:
            return answers[cur][1], len(answers)
        value, cost = answers[cur]
        key, arg, paid = stack.pop()
        if arg is None:
            answers[key] = value, paid + cost
            cur = key
        else:
            (body,), env = nodes[value]
            stack.append((key, None, cost + 1))
            cur = intern(body, (arg,) + env)
