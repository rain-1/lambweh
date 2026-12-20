"""Learn and check recurrent closure families along a required normalization path."""

from collections import defaultdict, deque

from growth_graph import APP, RIGID, Graph, Limit


class Blocked(Exception):
    pass


def front(m, state):
    i = state[0]
    args = []
    while i >= 0 and m.nodes[i][0] is APP:
        i, t = m.nodes[i][1]
        args.append(t)
    return (i, *reversed(args), *state[1:])


def advance(m, state, side, tail=False):
    """One head beta, open one binder or choose a required neutral child."""
    head = state[0]
    if head < 0:
        raise Blocked
    if head == RIGID:
        if tail or len(state) == 1:
            raise Blocked
        return front(m, (state[side],)), 0
    if len(state) == 1:
        if tail:
            raise Blocked
        return front(m, (m.enter(head, RIGID),)), 0
    return front(m, (m.enter(head, state[1]), *state[2:])), 1


def walk(m, state, n, side, tail):
    count = 0
    for _ in range(n):
        state, beta = advance(m, state, side, tail)
        count += beta
    return state, count


def abstract(m, start, end, depth):
    """Linear-time on bounded neighborhoods. Repeated disagreements share a hole."""
    holes = {}
    memo = {}

    def pair(i, j, d):
        if i == j:
            return i
        if (i, j, d) in memo:
            return memo[i, j, d]
        a, x = m.nodes[i]
        b, y = m.nodes[j]
        if d == 0 or a != b:
            return holes.setdefault((i, j), -1 - len(holes))
        node = m.node(a, tuple(pair(p, q, d - 1) for p, q in zip(x, y, strict=True)))
        memo[i, j, d] = node
        return node

    return tuple(pair(i, j, depth) for i, j in zip(start, end, strict=True)), holes


def instance(m, pattern, state, tail):
    """Simultaneous match, including repeated holes. No wildcard head inspection."""
    if len(state) < len(pattern) or (not tail and len(state) != len(pattern)):
        return False
    env = {}
    todo = list(zip(pattern, state))
    checked = set()
    while todo:
        i, j = todo.pop()
        if (i, j) in checked:
            continue
        checked.add((i, j))
        if i < 0:
            if env.setdefault(i, j) != j:
                return False
        elif j < 0 or m.nodes[i][0] != m.nodes[j][0]:
            return False
        else:
            todo.extend(zip(m.nodes[i][1], m.nodes[j][1], strict=True))
    return True


def replace(m, state, source, target):
    memo = {source: target}

    def sub(i):
        if i not in memo:
            if i < 0:
                return i
            tag, cs = m.nodes[i]
            memo[i] = m.node(tag, tuple(sub(c) for c in cs))
        return memo[i]

    return tuple(sub(i) for i in state)


def lemma(m, pattern, holes, period, side, split):
    """Infer a prefix U(x) whose reduction to a fixed word is inductive."""
    if len(holes) != 1 or pattern[0] <= 0:
        return False
    ((base, nextval),) = holes
    (wrap,) = replace(m, (nextval,), base, -1)
    if wrap == -1 or replace(m, (wrap,), -1, base) != (nextval,):
        return False
    if replace(m, (wrap,), -1, RIGID) == (wrap,):
        return False
    cursor = pattern
    for steps in range(period):
        if cursor[0] == -1:
            break
        cursor, _ = advance(m, cursor, side, True)
    else:
        return False
    if steps == 0 or not 1 <= split <= len(cursor):
        return False
    prefix, rest = cursor[:split], cursor[split:]

    def plug(x):
        return front(m, replace(m, prefix, -1, x))

    # Base lemma U(base) --> V, with an arbitrary untouched suffix.
    v, _ = walk(m, plug(base), period - steps, side, True)
    if v + rest != replace(m, pattern, -1, wrap):
        return False
    # Inductive step U(D(x)) --> U(x). Never inspect x or the suffix.
    state = plug(wrap)
    for _ in range(64):
        state, _ = advance(m, state, side, True)
        if state == prefix:
            return True
    return False


def check_pair(m, start, end, p):
    _, period, side, width, depth, split = p
    tail = width > 0
    n = width or len(start)
    if len(start) < n or len(end) < n or (not tail and len(end) != n):
        return None
    pattern, holes = abstract(m, start[:n], end[:n], depth)
    if pattern[0] < 0 or not instance(m, pattern, start, tail):
        return None
    try:
        if split:
            if lemma(m, pattern, holes, period, side, split):
                return "induction"
        else:
            result, cost = walk(m, pattern, period, side, tail)
            if cost and instance(m, pattern, result, tail):
                return (
                    "family"
                    if holes
                    else "pump"
                    if tail and len(result) > n
                    else "loop"
                )
    except Blocked:
        pass
    return None


def verify(bits, cert):
    """Reconstruct the conjecture from the input, without invoking search."""
    if (
        not isinstance(cert, (list, tuple))
        or len(cert) != 6
        or any(type(i) != int for i in cert)
    ):
        return None
    offset, period, side, width, depth, split = cert
    if not (
        0 <= offset <= 100000
        and 1 <= period <= 4096
        and side in (1, -1)
        and 0 <= width <= 32
        and 0 <= depth <= 8
        and 0 <= split <= 12
        and (width or not split)
    ):
        return None
    try:
        m = Graph()
        start, _ = walk(m, front(m, (m.root(bits),)), offset, side, False)
        end, _ = walk(m, start, period, side, False)
        return check_pair(m, start, end, cert)
    except (Blocked, Limit, RecursionError, ValueError):
        return None


def search(bits, budget=512, attempts=1500):
    """Try nearest prior visits and bounded prefixes. A miss means unknown."""
    for side in (-1, 1):
        m = Graph(60000)
        visits = defaultdict(lambda: deque(maxlen=6))
        left = attempts
        try:
            state = front(m, (m.root(bits),))
            for j in range(budget + 1):
                if left <= 0:
                    break
                key = m.nodes[state[0]][0]
                for i, prev in reversed(visits[key]):
                    if j - i > 4096:
                        continue
                    widths = [0] if len(prev) == len(state) else []
                    widths.extend(range(2, min(len(prev), len(state), 5) + 1))
                    for width in widths:
                        for depth in (3, 0):
                            if left <= 0:
                                break
                            left -= 1
                            base = [i, j - i, side, width, depth]
                            for split in [0, 2, 1, 3] if width else [0]:
                                cert = base + [split]
                                rule = check_pair(m, prev, state, cert)
                                if rule and verify(bits, cert) == rule:
                                    return rule, cert
                visits[key].append((j, state))
                state, _ = advance(m, state, side)
        except (Limit, Blocked, RecursionError):
            pass
    return None
