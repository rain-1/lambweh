"""Extract independent normalization problems by cutting rigid prefixes. Note 59."""

import argparse
import json
import os
import subprocess
import tempfile
from pathlib import Path

from blc import encode, parse
import rigid_copies as rc


def decode(lines):
    top, earlier, coverage, k, y, root = map(int, lines[0].split())
    code = []
    for line in lines[1:]:
        a, b = map(int, line.split())
        if b == 2**32 - 1:
            node = ("H", a)
        elif b == 2**32 - 2:
            node = ("B", a)
        else:
            node = ("@", a, b)
        if not all(0 <= i < len(code) + 4 for i in node[1:]):
            raise ValueError("bad suspension")
        code.append(node)
    if root != len(code) + 3:
        raise ValueError("bad root")
    return dict(top=top, earlier=earlier, coverage=coverage, cuts=(k, y),
                root=root, code=tuple(code))


def split(t, children=(1, 2, 3, 4, 5)):
    """code is in the format of rigid_copies.graph, using X, F, K, Y as atoms."""
    if rc.family(t) is None:
        return
    results = {}
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "split"
        src = Path(__file__).with_suffix(".cc")
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", src, "-o", exe],
                       check=True)
        for child in children:
            if type(child) != int or not 1 <= child <= 7:
                raise ValueError("child index")
            lines = subprocess.check_output([exe], input=f"{child}\n", text=True).splitlines()
            if not lines:
                return
            results[child] = decode(lines)
    return results


def program(part):
    """Close X, K, Y and encode the acyclic definitions as nonerasing lets."""
    # The outermost four bindings are X, K, Y and the definition of F.
    # Number the binding sites from the outside starting at zero.
    sites = [0, 3, 1, 2]
    definitions = [rc.DUPLICATOR]
    for tag, a, *tail in part["code"]:
        depth = len(sites)
        x = depth - 1 - sites[a]
        if tag == "@":
            value = (x, depth - 1 - sites[tail[0]])
        elif tag == "H":
            value = ((x + 1, (((2, (1, 0)),),)),)
        elif tag == "B":
            value = (((x + 2, (1, 0)),),)
        else:
            raise ValueError("bad constructor")
        sites.append(depth)
        definitions.append(value)
    t = len(sites) - 1 - sites[part["root"]]
    for value in reversed(definitions):
        t = ((t,), value)
    return (((t,),),)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--child", type=int, action="append")
    cli.add_argument("--blc", action="store_true", help="emit one closed program for E5")
    args = cli.parse_args()
    if args.blc and args.child:
        cli.error("--blc exports the fifth part only")
    parts = split(parse(args.bits), [5] if args.blc else args.child or range(1, 6))
    if args.blc and parts:
        print(encode(program(parts[5])))
    else:
        print(json.dumps(parts))
