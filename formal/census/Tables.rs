//! Optional fast pass over only the queries selected by Lean.
//! Use as a limb-ait example with the pinned Limb source.
use limb_ait::certs::{write_blc_pool, BlcCert};
use limb_codec::blc;
use limb_prove::fast::{Plan, Scratch};
use std::io::{self, BufRead, Write};

fn main() -> io::Result<()> {
    let plan = Plan::catalog_default(3, 32);
    let mut scratch = Scratch::default();
    let mut found = Vec::new();
    let mut rest = io::BufWriter::new(std::fs::File::create(
        std::env::args().nth(1).expect("residual output path"),
    )?);
    for line in io::stdin().lock().lines() {
        let bits = line?.trim().to_owned();
        let tree = blc::parse_blc(&bits).expect("closed BLC");
        let proof = scratch
            .find_nodes(&tree, &plan, true)
            .or_else(|| scratch.find_tier2_nodes(&tree, &plan));
        match proof {
            Some(p) => found.push(BlcCert {
                blc: bits,
                rounds: p.rounds,
                kind: p.kind,
                paths: vec![],
            }),
            None => writeln!(rest, "{bits}")?,
        }
    }
    rest.flush()?;
    let mut out = io::BufWriter::new(io::stdout().lock());
    write_blc_pool(&mut out, &found, &[], &[])?;
    out.flush()
}
