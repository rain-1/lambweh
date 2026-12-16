"""Replay the last three full-normalization proofs from the note 33 comparison."""

import argparse
import json
import subprocess
import sys
from pathlib import Path

import blc
import find_nonerasing
import survey
import verify_joint43 as joint

PACKET = joint.ROOT / "nonerasing43.json"


def inputs():
    todo = joint.open_inputs()
    covered = joint.inventory(joint.ROOT / "limb43-frontier.certs", todo)
    cases = sorted(joint.encode(i) for i in todo - covered.keys())
    if (
        len(cases) != 3
        or cases != (joint.ROOT / "joint43-open.txt").read_text().splitlines()
    ):
        raise ValueError("wrong residual set")
    return cases


def discover():
    return {b: find_nonerasing.search(blc.parse(b)) for b in inputs()}


def verify(packet):
    cases = inputs()
    if sorted(packet) != cases:
        raise ValueError("missing or unexpected input")
    for b in cases:
        proof = packet[b]
        if (
            not proof
            or proof["rule"] != "nonerasing"
            or survey.check("full", b, proof) != "diverge"
        ):
            raise ValueError("missing proof for " + b)
        head = blc.run(blc.parse(b))
        if head.status != "halt":
            raise ValueError("expected a weak-head halt")
        print(
            b,
            "WHNF",
            head.steps,
            "no beta-normal form",
            proof["family"],
            "prefix",
            len(proof["beta"]),
            flush=True,
        )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "limb",
        nargs="?",
        type=Path,
        help="also replay note 33 with a built Limb checkout",
    )
    parser.add_argument(
        "--discover",
        action="store_true",
        help="repeat proof search and compare with the archive",
    )
    args = parser.parse_args()
    if args.limb:
        subprocess.run([sys.executable, joint.__file__, args.limb], check=True)
    packet = json.loads(PACKET.read_text())
    if args.discover and discover() != packet:
        raise ValueError("fresh search differs from the published proofs")
    verify(packet)
    if args.limb:
        normal, divergent = 837753659, 3161036 + len(joint.open_inputs())
        if normal + divergent != blc.count("bits", 43):
            raise ValueError("inconsistent census")
        print(
            "Combined with the archived census, normal",
            normal,
            "divergent",
            divergent,
            "open 0",
        )
    else:
        print(
            "Checked the final three proofs only. Supply a built Limb checkout to include note 33."
        )


if __name__ == "__main__":
    main()
