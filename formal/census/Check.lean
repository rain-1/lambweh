import Packets
import Five

open Scan
def main (args : List String) : IO Unit := do
  let [folder,lo,hi] := args | throw (IO.userError "data_dir low_size high_size")
  if lo.toNat! > hi.toNat! || hi.toNat! > 44 then throw (IO.userError "invalid range")
  for n in [lo.toNat!:hi.toNat!+1] do
    let text ← IO.FS.readFile s!"{folder}/{n}.certs"
    let start ← IO.monoMsNow
    let some db := loadDB text | throw (IO.userError s!"size {n} has an invalid packet")
    let ms := (← IO.monoMsNow) - start
    IO.eprintln s!"size {n} accepted {db.size} in {ms} ms"
    unless covered (resolve db) mystery 44 n do
      throw (IO.userError s!"size {n} has uncovered cases")
    IO.println s!"{n} {db.size} {ms} {(← IO.monoMsNow) - start - ms} OK"
    (← IO.getStdout).flush
