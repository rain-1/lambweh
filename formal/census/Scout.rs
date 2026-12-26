//! Run as a limb-ait example. Untrusted fast candidate and proof selector for 45.
use limb_ait::certs::{write_blc_pool, BlcCert};
use limb_codec::{blc, Status};
use limb_eval::machine::Machine;
use limb_prove::fast::{Plan, Scratch};
use limb_prove::routes::{RouteArena, RouteMode, RouteOutcome};
use limb_prove::{tables,tree::TreeCert};
use std::io::{self, BufRead, Write};

fn main() -> io::Result<()> {
    let dir = std::env::args().nth(1).expect("output prefix");
    let file = |suffix: &str| std::fs::File::create(format!("{dir}.{suffix}")).map(io::BufWriter::new);
    let mut norm = file("normal")?;
    let mut todo = file("todo")?;
    let plan = Plan::catalog_default(3, 32);
    let mut scratch = Scratch::default();
    let mut machine = Machine::default();
    let mut arena = RouteArena::default();
    let mut calls = 0;
    let mut found = Vec::new();
    let mut extra = Vec::new();
    for line in io::stdin().lock().lines() {
        let bits = line?;
        assert_eq!(bits.len(),45);
        let tree = blc::parse_blc(&bits).expect("closed BLC");
        if let Some((Status::Normal,_,_)) = machine.run_blc_width(&tree,0,160,2048) {
            writeln!(norm, "{bits}")?;
            continue;
        }
        if let Some(p) = scratch.find_nodes(&tree,&plan,true) {
            found.push(BlcCert{blc:bits, rounds:p.rounds,kind:p.kind,paths:vec![]});
            continue;
        }
        if let Some((Status::Normal,_,_)) = machine.run_blc_width(&tree,0,2048,8192) {
            writeln!(norm, "{bits}")?;
            continue;
        }
        if let Some(p) = scratch.find_tier2_nodes(&tree,&plan) {
            found.push(BlcCert{blc:bits, rounds:p.rounds,kind:p.kind,paths:vec![]});
            continue;
        }
        calls += 1;
        if calls%32==0 {arena=RouteArena::default();}
        let steps = [(RouteMode::HeadLinear,128,512), (RouteMode::BestFirst,96,256),
                     (RouteMode::LightLinear,256,512)];
        match arena.load_nodes(&tree).and_then(|r| arena.find_chain(0,r,&steps,tables::catalog())) {
            Some(RouteOutcome::Table(p)) => found.push(BlcCert{blc:bits,rounds:p.rounds,kind:p.kind,paths:p.paths}),
            Some(RouteOutcome::Route(p)) => extra.push(TreeCert::Route(p).format_blc(&bits)),
            _ => writeln!(todo,"{bits}")?,
        }
    }
    norm.flush()?;
    todo.flush()?;
    let mut out = file("bulk")?;
    write_blc_pool(&mut out,&found,&[],&extra)?;
    out.flush()
}
