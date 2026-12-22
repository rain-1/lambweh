"""Give non-intersection searches more time on the intersection-only wins."""

from multiprocessing import Pool

from halting_bench import OUT, init, parse, tactics
from intersection_check import require
from rank_bench import read, write
from rank_param_bench import normal


def try_one(row):
    b = row["input"]
    t = parse(b)
    result = {"input": b}
    for name, fn, args in [
        ("direct", normal, (b, 4000000)),
        ("stack", tactics.normal_size.stack, (t, 400000)),
        ("shared", tactics.shared.run, (t, True, 208, 240000)),
        ("trees", tactics.normal_size.trees, (t, 300000)),
    ]:
        try:
            a = tactics.attempt(2, fn, *args)
        except ValueError as exc:
            if name != "direct" or str(exc) != "invalid intersection derivation":
                raise
            a = None
        if name == "shared":
            require(not a or not a["cycle"])
        result[name] = "halt" if a else ""
    return result


if __name__ == "__main__":
    with Pool(2, initializer=init) as p:
        answers = p.map(try_one, read(OUT / "only_types.csv"))
    write(OUT / "scale.csv", answers)
