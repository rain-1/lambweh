"""Close the weak-head gap at size 42. See report 74."""

import argparse
import gzip
import hashlib
from collections import Counter
from pathlib import Path

import algebra
import frontier42
import nf_stacks
import survey

ROOT = Path(__file__).parent / "results"
DATA = ROOT / "head42.json.gz"
SHA = "f4aceaccf005f2eb2fec4d366bb49fa4eee51a2d2fdbebc73b61ccb157f894d4"
STACK = {"two_drops", "cancel", "duplicate", "parity"}


def promote(bits, proof):
    """Treat an old full proof as a hint only. Check it at the closed root."""
    if proof["rule"] == "nf_table":
        proof = {
            "rule": "algebra",
            "steps": proof["cut"],
            "app": proof["app"],
            "le": proof["le"],
            "labels": proof["labels"][int(proof["wrap"]) :],
        }
    if proof["rule"] == "algebra" and algebra.validate(bits, proof):
        return proof
    if (
        proof["rule"] == "stack"
        and proof["lemma"] in STACK
        and nf_stacks.prove(bits) == proof
    ):
        # Keep a distinct tag. survey's 'stack' is a normalization rule.
        return dict(proof, rule="head_stack42")


def check(bits, p):
    if p and p["rule"] == "head_stack42":
        if promote(bits, dict(p, rule="stack")) != p:
            raise ValueError(bits)
        return "diverge"
    return survey.check("head", bits, p)


def residual(path=None):
    raw = (
        path.read_bytes()
        if path
        else gzip.decompress((ROOT / "head42.hex.gz").read_bytes())
    )
    if hashlib.sha256(raw).hexdigest() != SHA:
        raise ValueError("wrong or unsorted filter output")
    return [f"{int(h, 16):042b}" for h in raw.splitlines()]


def run(path, initial=None):
    groups = {b: survey.goals(b, "head") for b in residual(path)}
    data = survey.load(initial or DATA)
    if set(data) != {v for vs in groups.values() for v in vs}:
        raise ValueError("coverage")
    if initial:
        hints = frontier42.proofs()
        for b, p in data.items():
            if p is None:
                data[b] = promote(b, hints[b])
    decisions = {b: check(b, p) for b, p in data.items()}
    counts = Counter(decisions[g] for (g,) in groups.values())
    if counts != Counter(halt=148, diverge=4751):
        raise ValueError(counts)
    if initial:
        survey.save(DATA, data)
    print("42 head", counts, Counter(p["rule"] for p in data.values()))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("residual", type=Path, nargs="?")
    cli.add_argument(
        "--promote", type=Path, help="initial survey file, regenerate archive"
    )
    args = cli.parse_args()
    run(args.residual, args.promote)
