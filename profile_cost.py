"""Break an exact WHNF count down by syntactic lambda, grouping identical subterms."""

from affine import evaluate
from algebra import lambdas
from blc import encode


def profile(t):
    counts = {}
    for lam in dict.fromkeys(lambdas(t)):
        p = evaluate(t, charges={lam: 1})
        if p is None:
            return None
        counts[encode(lam)] = p["steps"]
    if sum(counts.values()) != evaluate(t)["steps"]:
        raise ValueError("inconsistent total")
    return counts


if __name__ == "__main__":
    from stripes import family

    for p, k in [(1, 1), (1, 2), (3, 2), (3, 3), (3, 5)]:
        t = family(p, k)
        print(
            p,
            k,
            [
                (x.bit_length(), str(x)[:30] if x.bit_length() < 13000 else "large")
                for x in profile(t).values()
            ],
        )
