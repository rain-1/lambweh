import Eight
open Scan Scan.Next
namespace Scan.Next.Eight

-- Exercise the classifier itself, including an old answer and a malformed source.
#guard negative.all (fun s => classify s == some false)
#guard positive.all (fun s => classify s == some true)
#guard remaining.all (fun s => (classify s).isNone)
#guard (classify (enc mystery)).isNone
#guard (classify "10").isNone
#guard classify "0010" == some true

-- A bare cyclic claim, an omitted call and a changed evaluation rule.
#guard !decide (Bottom.ready {Bottom.db with rows := [⟨1,1,0,2,0,0,0⟩]})
#guard !decide (Returns.ready {Returns.concrete with cs := Returns.concrete.cs.erase (2,2)})
#guard !decide (Returns.ready {Returns.abstractDB with fan := true})

-- Keep every fan call except the empty quotation bound for the actual root result.
def brokenFan :=
  let d := Returns.fanDB
  {d with cs := d.cs.erase (1,(Returns.get d 2 2).headD 0)}
#guard !decide (Returns.ready brokenFan)

-- Each individual deletion in each non-singleton row should break this witness.
def branches := Returns.fanDB.cs.toList.filter fun (_,r) => 1 < r.length
#guard branches.length == 5 && (branches.map (·.2.length)).sum == 19
#guard branches.all fun (k,r) => r.all fun i =>
  let d := Returns.fanDB
  !decide (Returns.ready {d with cs := d.cs.insert k (r.erase i)})

-- Remove only the final root goal. Even a table for the opposite word order must fail.
def missingRoot (p : Bool) (s : String) : Bool :=
  let (d,ws) := Cut.read p s
  Cut.check d (ws.filter (· != Cut.order p [1] [5]))
#guard !missingRoot true Cut.data6
#guard !Cut.replay false Cut.data6
#guard !Cut.replay true ""

def verdict : Option Bool → String
  | none => "unknown"
  | some true => "halt"
  | some false => "diverge"

#eval do
  let rows := frontier.zipIdx.map fun (s,i) =>
    s ++ "," ++ toString (i+1) ++ "," ++ verdict (classify s) ++ "\n"
  IO.FS.writeFile "ledger.csv" ("bits,old_row,lean_full\n" ++ String.join rows)
  let rest := Scan.Next.panel.map fun (p : String × Nat) => p.1 ++ ",unknown," ++ toString p.2 ++ "\n"
  IO.FS.writeFile "remaining.csv" ("bits,lean_full,weak_head_steps\n" ++ String.join rest)
end Scan.Next.Eight
