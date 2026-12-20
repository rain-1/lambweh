"""An appendable, replay-checked proof bank for full normalization."""

import argparse
import json
import os
from pathlib import Path
from tempfile import NamedTemporaryFile

from graph_families import front, search, verify, walk
from growth_graph import Cycle, Graph, Limit, Refuted


class Bank:
    def __init__(self, limit=300000):
        self.graph = Graph(limit)
        self.proofs = {}

    def learn(self, bits, cert):
        kind = verify(bits, cert)
        if not kind:
            raise ValueError("unverified family")
        m = self.graph
        root = m.root(bits)
        state, _ = walk(m, front(m, (root,)), cert[0], cert[2], False)
        width = cert[3]
        if width:
            state = state[:width]
        anchor = state[0]
        for x in state[1:]:
            anchor = m.node(None, (anchor, x))
        # A normalization path from the root demands the anchor. The replay
        # starting at the anchor also proves it diverges independently.
        for i in [root, anchor]:
            if (True, i) in m.known:
                raise ValueError("conflicting proofs")
            m.failed[i] = bits
        if width:
            if (False, anchor) in m.known:
                raise ValueError("conflicting weak results")
            m.head_failed[anchor] = bits
        self.proofs[bits] = list(cert)
        return kind

    def query(self, bits):
        m = self.graph
        before = m.stats["beta"]
        try:
            root = m.root(bits)
            if root not in m.failed and (True, root) not in m.known:
                proof = search(bits)
                if proof:
                    return {
                        "status": "diverges",
                        "rule": self.learn(bits, proof[1]),
                        "certificate": proof[1],
                    }
            size, depth, cost = m.run(root)
            return {
                "status": "normal",
                "syntax": size,
                "depth": depth,
                "steps": cost,
                "performed": m.stats["beta"] - before,
            }
        except Refuted as err:
            return {"status": "diverges", "uses": err.args[0]}
        except Cycle:
            return {"status": "diverges", "rule": "cycle"}
        except Limit:
            return {"status": "unknown"}

    def save(self, path):
        path = Path(path)
        with NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as f:
            name = f.name
            try:
                json.dump(
                    [self.graph.snapshot(), self.proofs], f, separators=(",", ":")
                )
                f.flush()
                os.replace(name, path)
            finally:
                Path(name).unlink(missing_ok=True)

    @classmethod
    def load(cls, path, limit=300000):
        with open(path) as f:
            snapshot, certs = json.load(f)
        bank = cls(limit)
        bank.graph = Graph.restore(snapshot, limit)
        for bits, cert in certs.items():
            bank.learn(bits, cert)
        bank.graph.stats.clear()
        return bank


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bank", type=Path)
    cli.add_argument("bits", nargs="+")
    cli.add_argument("--limit", type=int, default=300000)
    args = cli.parse_args()
    db = Bank.load(args.bank, args.limit) if args.bank.exists() else Bank(args.limit)
    for bits in args.bits:
        print(bits, json.dumps(db.query(bits)))
    db.save(args.bank)
