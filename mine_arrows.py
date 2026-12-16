"""Propose strict head tables for arbitrary closed BLC inputs using a scratch Limb build.

Usage: python3 mine_arrows.py ../Limb < inputs.txt > candidates.txt
No changes to the Limb checkout. Only Python-checked tables are printed.
"""

import argparse
import json
import subprocess
import sys
import tempfile
from pathlib import Path

import arrows
from blc import parse
from verify_joint43 import LIMB_REV

SEARCH = """
fn find_im(lid: u64, root: SchemeTerm) -> Option<IndexedMarkCert> {
    let mut pre = vec![];
    let mut cur = root;
    for _ in 0..6 {
        for n in [16, 24, 36, 48, 64, 90, 118] {
            for abs in [true, false] {
                if let Some(c) = try_strip(lid, &cur, &pre, 0, 0, |ce,l,e|
                    gfp::sub_gfp(ce, l, e, false, abs, n)) {
                    return Some(c)
                }
            }
        }
        let (p,next) = leftmost_step(&cur)?;
        pre.push(p);
        cur = next;
    }
    None
}
"""

DRIVER = """
use std::io::{self, BufRead};
fn main() {
    for line in io::stdin().lock().lines() {
        let bits = line.unwrap();
        if let Some(t) = limb_codec::blc::parse_blc(&bits) {
            if let Some(p) = limb_prove::indexed_marks::find_indexed_mark_nodes(&t) {
                println!("{}", p.format_blc(&bits));
            }
        }
    }
}
"""


def build(limb, out):
    # Generator only. See results/Limb-LICENSE-MIT for the upstream license.
    with tempfile.TemporaryFile() as archive:
        subprocess.run(
            ["git", "-C", limb, "archive", LIMB_REV], stdout=archive, check=True
        )
        archive.seek(0)
        subprocess.run(["tar", "xf", "-"], cwd=out, stdin=archive, check=True)
    crate = out / "crates/limb-prove"
    marks = crate / "src/indexed_marks.rs"
    gfp = crate / "src/indexed_marks/gfp.rs"
    text = gfp.read_text()
    i = text.index("let mut out = if (self.ev(tab, &nx")
    j = text.index("if let Some((sid, pe))", i)
    text = text[:i] + "let mut out = 0u128;\n                " + text[j:]
    text = text.replace("fn sub_gfp(", "pub(super) fn sub_gfp(")
    text = text.replace("w, false) & bad;", "w, false) & 2;")
    gfp.write_text(text)
    text = marks.read_text()
    marks.write_text(
        text[: text.index("fn find_im(")]
        + SEARCH
        + text[
            text.index(
                "/// Search for a `Tag R` or `Tag I` indexed-mark divergence certificate on a closed `Node` slice."
            ) :
        ]
    )
    (crate / "examples").mkdir(exist_ok=True)
    (crate / "examples/strict.rs").write_text(DRIVER)
    subprocess.run(
        [
            "cargo",
            "build",
            "--locked",
            "--release",
            "-p",
            "limb-prove",
            "--example",
            "strict",
        ],
        cwd=out,
        check=True,
    )
    return out / "target/release/examples/strict"


def candidates(limb, driver, bits):
    run = subprocess.run(
        [driver], input=bits + "\n", text=True, capture_output=True, check=True
    )
    if run.stdout.strip():
        yield run.stdout.split()[-1]
    # A standard counter certificate can also supply indexed rules.
    raw = subprocess.check_output(
        [limb / "target/release/limb", "prove", "--blc", bits, "--deep", "--json"]
    )
    fields = (json.loads(raw).get("cert") or "").split()
    if fields[:2] in (["BC", "P"], ["BIx", "I"]):
        yield fields[-1]


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "limb", type=Path, help="Limb checkout with the pinned release CLI"
    )
    limb = cli.parse_args().limb.resolve()
    with tempfile.TemporaryDirectory() as tmp:
        driver = build(limb, Path(tmp))
        for line in sys.stdin:
            bits = line.strip()
            t = parse(bits)
            for table in candidates(limb, driver, bits):
                try:
                    p = arrows.search_table(t, table)
                except (ValueError, IndexError):
                    continue
                if p:
                    print(table, flush=True)
                    break


if __name__ == "__main__":
    main()
