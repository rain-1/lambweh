"""Reconstruct and shrink the three open obligations of note 63."""

import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile

from blc import encode, parse
from refine import beta
import rigid_split as rs

H, B = 2**32 - 1, 2**32 - 2


def serialize(part):
    code = part["code"]
    if part["root"] != len(code) + 3:
        raise ValueError("bad root")
    lines = [str(len(code))]
    for i, (tag, *args) in enumerate(code, 4):
        if tag not in ("H", "B", "@") or len(args) != 1 + (tag == "@"):
            raise ValueError("bad constructor")
        if any(type(j) != int or not 0 <= j < i for j in args):
            raise ValueError("bad reference")
        a = args[0]
        b = args[1] if tag == "@" else (H if tag == "H" else B)
        lines.append(f"{a} {b}")
    return "\n".join(lines) + "\n"


def extract(part, root):
    """Reindex just the reachable definitions of a selected subterm."""
    if not 4 <= root <= part["root"]:
        raise ValueError("bad selection")
    used = {root}
    for i in range(root, 3, -1):
        if i in used:
            used.update(part["code"][i-4][1:])
    names = {i: i for i in range(4)}
    code = []
    for i in sorted(used - names.keys()):
        tag, *args = part["code"][i-4]
        names[i] = len(code) + 4
        code.append((tag, *(names[j] for j in args)))
    return dict(root=names[root], code=code)


def compact(part):
    """Shorten a closed export by local beta contractions that save bits."""
    def one(t):
        if isinstance(t, int):
            return t
        if len(t) == 1:
            return (one(t[0]),)
        f, arg = map(one, t)
        if isinstance(f, tuple) and len(f) == 1:
            v = beta(f[0], arg)
            if len(encode(v)) < len(encode((f, arg))):
                return v
        return f, arg

    t = rs.program(part)
    while (u := one(t)) != t:
        t = u
    return t


def build(tmp):
    exe = Path(tmp) / "word-cover"
    src = Path(__file__).with_suffix(".cc")
    subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", src, "-o", exe],
                   check=True)
    return exe


def run(exe, mode, parts=(), *options):
    proc = subprocess.run([exe, mode, *map(str, options)], text=True,
                          input="".join(map(serialize, parts)), capture_output=True)
    if proc.returncode == 1:
        return None
    proc.check_returncode()
    return tuple(map(int, proc.stdout.split()))


def reduce_case(t, discover=False):
    parts = rs.split(t, range(1, 8))
    if not parts or len(parts) != 7:
        return None
    with tempfile.TemporaryDirectory() as tmp:
        exe = build(tmp)
        selection = 40
        if discover:
            proposal = run(exe, "discover", [parts[5]])
            if not proposal:
                return None
            selection = proposal[0]
        result = dict(
            first=run(exe, "head"),
            siblings=run(exe, "siblings", [parts[i] for i in range(1, 5)]),
            fifth=run(exe, "factor", [parts[5]], selection),
            controls=[run(exe, "prove", [parts[i]]) for i in (6, 7)],
        )
        if any(v is None for v in (*result.values(), *result["controls"])):
            return None
    return result, extract(parts[5], selection)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--discover", action="store_true")
    cli.add_argument("--blc", action="store_true", help="emit the smaller fifth question")
    args = cli.parse_args()
    reduced = reduce_case(parse(args.bits), args.discover)
    if reduced is None:
        print("unknown")
    else:
        stats, subterm = reduced
        print(encode(compact(subterm)) if args.blc else json.dumps(dict(stats, core=subterm)))
