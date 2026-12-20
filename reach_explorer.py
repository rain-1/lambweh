"""Bundle the published pair counts into a single offline HTML explorer."""

import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def read(stem, repo=ROOT):
    base = repo / "results" / "reach"
    data = json.loads((base / (stem + ".json")).read_text())
    for panel in data.values():
        panel["pairs"] = {}
    with (base / (stem + "_pairs.csv")).open() as f:
        for s, a, b, _, n, _, unclear, witness in list(csv.reader(f))[1:]:
            if int(n):
                data[s]["pairs"][a + "/" + b] = [int(n), int(unclear), witness]
    return data


if __name__ == "__main__":
    data = {
        "WHNF · divergence": read("head"),
        "WHNF · specialist sample": read("deep_head"),
        "Full normal form · specialist sample": read("deep_full"),
        "Church · every input numerical": read("church", ROOT.parent / "church-growth"),
    }
    out = ROOT / "build" / "reach.html"
    out.parent.mkdir(exist_ok=True)
    js = json.dumps(data, separators=(",", ":")).replace("<", "\\u003c")
    out.write_text((ROOT / "reach.html.in").read_text().replace("/*DATA*/", js))
    print(out)
