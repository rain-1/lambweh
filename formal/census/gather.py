"""Keep each source once, preserving the local table numbers within each pool."""
import argparse
from pathlib import Path
from pack45 import key
from assemble import paths


def collect(todo, pools, dest):
    with dest.open("w") as out:
        for path in pools:
            rows = []
            count = 0
            with path.open() as f:
                for line in f:
                    if line == "Reset\n" or line.startswith("T "):
                        rows.append(line)
                    else:
                        try:
                            bits = key(line)
                        except ValueError:
                            print("wrong source length", path, line[:80])
                            continue
                        if bits in todo:
                            todo.remove(bits)
                            rows.append(paths(line))
                            count += 1
            if count:
                if out.tell():
                    out.write("Reset\n")
                out.writelines(rows)
                print(path, count)
    return todo


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("input", type=Path)
    p.add_argument("dest", type=Path)
    p.add_argument("pools", type=Path, nargs="+")
    a = p.parse_args()
    left = collect(set(a.input.read_text().split()), a.pools, a.dest)
    print("uncovered", len(left))
    print(*sorted(left)[:30], sep="\n")
