"""Package untrusted 45-bit search results. The actual completeness test is checked45."""
import sys
from pathlib import Path
from assemble import paths


def key(line):
    tokens = line.split(" ", 3)
    bits = tokens[1] if tokens[1].startswith("0") else tokens[2]
    if len(bits) != 45 or set(bits) - set("01"):
        raise ValueError(line[:130])
    return bits


def pack(n):
    def read(suffix):
        f = Path(f"sets/{n}.{suffix}")
        return set(f.read_text().split()) if f.exists() else set()

    pending = read("in")
    retired = (read("normal") | read("todo")) - read("hard")
    count = len(pending)
    pending.difference_update(retired)
    with open(f"cert/{n}.certs", "w") as out:
        main = "batches" if Path(f"sets/{n}.batches").exists() else "prove"
        for suffix in ("bulk", main, "extra"):
            f = Path(f"sets/{n}.{suffix}")
            if not f.exists() or not f.stat().st_size:
                continue
            if out.tell():
                out.write("Reset\n")
            with f.open() as stream:
                for line in stream:
                    if not line.startswith("T ") and line != "Reset\n":
                        pending.remove(key(line))
                    out.write(paths(line))
    Path(f"cert/{n}.open").write_text("".join(x + "\n" for x in sorted(pending)))
    print(n, count, len(retired), count-len(retired)-len(pending), len(pending))


if __name__ == "__main__":
    Path("cert").mkdir(exist_ok=True)
    for name in sys.argv[1:]:
        pack(int(name))
