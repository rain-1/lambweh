"""Compile the six learned tables with Mix and compare every first-match decision."""

import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

import blc
import probe_order
import single_probe
from cross_bench import populations
from specialize.replay import sexp


def generate(lab):
    scheme = os.getenv("SCHEME", "scheme")
    model_path = ROOT / "results/probes"
    data = json.loads((model_path / "bench.json").read_text())
    assert data["policy"] == [probe_order.certificate(a) for a in probe_order.SHORTLIST]
    code = []
    for i, table in enumerate(probe_order.SHORTLIST, 1):
        source = subprocess.run(
            [scheme, "--script", "specialize/compile.ss", lab],
            cwd=ROOT,
            input=sexp(table, True),
            text=True,
            capture_output=True,
            check=True,
        ).stdout
        code.append(
            f"    [(zero? ({source.strip().replace(chr(10), chr(10) + '             ')} term)) {i}]"
        )
    bundle = (
        ";; First matching table in bench.json (one-based), or #f. Closed trees only.\n(lambda (term)\n  (cond\n"
        + "\n".join(code)
        + "\n    [else #f]))\n"
    )
    driver = """
(import (chezscheme))
(define check (eval (call-with-input-file "policy.scm" read)))
(call-with-input-file "cases"
  (lambda (in)
    (let loop ()
      (let ([entry (read in)])
        (unless (eof-object? entry)
          (assert (eqv? (car entry) (check (cadr entry))))
          (loop))))))
"""
    with tempfile.TemporaryDirectory() as work:
        d = Path(work)
        (d / "policy.scm").write_text(bundle)
        (d / "check.ss").write_text(driver)
        with (d / "cases").open("w") as out:
            for name, xs, ys in populations():
                hist = [0] * len(code)
                for b in xs + ys:
                    t = blc.parse(b)
                    i = next(
                        (
                            j
                            for j, a in enumerate(probe_order.SHORTLIST, 1)
                            if probe_order.value(t, a) == 0
                        ),
                        None,
                    )
                    if i and not single_probe.spectrum(t):
                        hist[i - 1] += 1
                    print(f"({i or '#f'} {sexp(t)})", file=out)
                assert hist == data[name]["schedule"]
                print(name, len(xs) + len(ys), hist)
        subprocess.run([scheme, "--script", "check.ss"], cwd=work, check=True)
    (model_path / "policy.scm").write_text(bundle)


if __name__ == "__main__":
    generate(Path(sys.argv[1]).resolve())
