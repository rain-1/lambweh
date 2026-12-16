"""Head costs for three Church schemas. See note 7 for the symbolic Fold."""

from dataclasses import dataclass

S = (((1, (1, 0)),),)
H = (((0, S), 0),)
J = (((0, (0, S)), 0),)
D = ((0, 0),)


def delay(gaps, steps):
    return (gaps[0] + steps, *gaps[1:])


@dataclass(frozen=True)
class Numeral:
    gaps: tuple
    partial: int

    def wait(self, k):
        return Numeral(delay(self.gaps, k), self.partial + k)

    def apply(self, b, limit=100000):
        """Descriptor for self b. Refuse a word too long to materialize."""
        tail = (self.gaps[-1], 0)
        for a in self.gaps[-2::-1]:
            if (len(tail) - 1) * (len(b.gaps) - 1) > limit:
                raise OverflowError
            out = [a + b.gaps[0]]
            for gap in b.gaps[1:]:
                out[-1] += tail[0]
                out.extend(tail[1:])
                out[-1] += gap
            tail = tuple(out)
        return Numeral(tail, self.gaps[0] + b.partial)


TWO = Numeral((2, 0, 0), 1)


def certificate(t):
    if t == (D, J):
        # J S -> S (S S) S. For N (N S) N J, only the first
        # gap of N (N S) and the partial cost of N are required.
        n = TWO.apply(TWO.apply(TWO)).apply(TWO).wait(1)
        a = len(n.gaps) - 1
        q = sum(n.gaps)
        return {
            "scheme": "double",
            "value": a,
            "overhead": q,
            "partial": n.partial,
            "steps": 3 + q + a * (q + 2 * a) + n.partial,
        }
    if t in [(((0, (0, 0)),), H), ((((0, 0), 0),), H)]:
        # M=S S S, H H ->^2 M H. Vector stores the delays of
        # successive H applications from the outside in.
        u = TWO.apply(TWO).apply(TWO).gaps
        if t[0] == ((0, (0, 0)),):
            delays = [0, 0]
            prefix = 2
        else:
            delays = list(u[:0:-1])
            prefix = 4 + u[0]
        return {"scheme": "fold", "prefix_cost": prefix, "delays": delays}


def fold(delays, n, limit=100000):
    """Meaning of a delays vector on a numeral. Useful on small instances.
    The large certificates store the exact unevaluated expression."""
    if len(delays) == 1:
        result = n.apply(TWO, limit).apply(n, limit)
    else:
        e = delays[:-1]
        m = fold(e, TWO, limit)
        result = n.wait(m.gaps[-1])
        for gap in m.gaps[-2::-1]:
            result = fold(e, result, limit).wait(gap)
    return result.wait(delays[-1] + 1)
