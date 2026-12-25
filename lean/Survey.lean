import BLC.Decide
open BLC Term

/- Untrusted survey tool: lists hard terms that neither certificate settles. -/
partial def gen (n d : Nat) (k : Term → IO Unit) : IO Unit := do
  if 2 ≤ n && n - 2 < d then k (var (n - 2))
  if 4 ≤ n then
    gen (n - 2) (d + 1) (fun b => k (lam b))
    for i in List.range (n - 5) do
      gen (i + 2) d (fun f => gen (n - 4 - i) d (fun a => if shrinks f a then pure () else k (app f a)))

def enc : Term → String
  | var i => String.ofList (List.replicate (i+1) '1') ++ "0"
  | lam b => "00" ++ enc b
  | app f a => "01" ++ enc f ++ enc a

def main (args : List String) : IO Unit := do
  let B := args[0]!.toNat!
  let F := args[1]!.toNat!
  let D := args[2]!.toNat!
  let hard ← IO.mkRef 0
  let halt ← IO.mkRef 0
  let loop ← IO.mkRef 0
  let open_ ← IO.mkRef (#[] : Array (Nat × String))
  for n in List.range (B+1) do
    let t0 ← IO.monoMsNow
    gen n ((B - n) / 2) (fun t => do
      if (hs t).isSome then
        hard.modify (·+1)
        if chk F t then halt.modify (·+1)
        else if cyc D [] t || walk F (args[3]!.toNat!) t then loop.modify (·+1)
        else do
          open_.modify (·.push (n, enc t))
          if (← open_.get).size ≤ 12 then IO.println s!"  open {n} {enc t}")
    if n ≥ 20 then
      IO.println s!"n={n} hard={← hard.get} loop={← loop.get} open={(← open_.get).size} ms={(← IO.monoMsNow) - t0}"
      (← IO.getStdout).flush
  let o ← open_.get
  IO.println s!"B={B} hard={← hard.get} halt={← halt.get} loop={← loop.get} open={o.size}"
  for x in o.toList.take 25 do IO.println s!"  {x.1} {x.2}"
