import Scan
open Scan BLC

def main (args : List String) : IO Unit := do
  let [maxBits, lo, hi] := args.map String.toNat! | throw (IO.userError "maxBits lo hi")
  let out ← IO.getStdout
  for n in [lo:hi+1] do
    let start ← IO.monoMsNow
    let (nHard, rest) := visit (α := Nat × Array String) (n+1) n ((maxBits-n)/2) 2 (fun t (k, xs) =>
      (k+1, if quick 32 t then xs else xs.push (enc (close (fvb t) t))))
      (0, #[])
    for s in rest do out.putStrLn s
    out.flush
    IO.eprintln s!"{n} {nHard} {rest.size} {(← IO.monoMsNow) - start}"
