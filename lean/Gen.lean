import BLC.Reg
open BLC Term

/-! Untrusted search and file generator. Everything it emits is checked by the kernel. -/

def evalFuel := 500

/- Guarded copy of chk so the search never builds huge terms. -/
/-- Nodes left in the budget, or none once the term is larger than it. -/
def within : Term → Nat → Option Nat
  | _, 0 => none
  | .var _, n+1 => some n
  | .lam b, n+1 => within b n
  | .app f a, n+1 => (within f n).bind (within a)

def tchk : Nat → Term → Bool
  | 0, _ => false
  | n+1, t =>
    match hs t with
    | some u => (within u 3000).isSome && tchk n u
    | none =>
      match t with
      | var _ => true
      | lam b => tchk n b
      | app f a => tchk n f && tchk n a

def psize : Pat → Nat
  | .lam b => psize b + 1
  | .app f a => psize f + psize a + 1
  | _ => 1

def trunc : Nat → Pat → Pat
  | 0, _ => .var 0
  | _+1, .var i => .var i
  | d+1, .lam b => .lam (trunc d b)
  | d+1, .app f a => .app (trunc d f) (trunc d a)
  | _+1, .ref _ => .ref 0

/-- Depth 10 and above: same truncation, but keep which class each hole holds. -/
def truncK : Nat → Pat → Pat
  | 0, .ref x => .ref x
  | 0, _ => .var 0
  | _+1, .var i => .var i
  | d+1, .lam b => .lam (truncK d b)
  | d+1, .app f a => .app (truncK d f) (truncK d a)
  | _+1, .ref x => .ref x

def key (d : Nat) (q : Pat) : Pat := let d := d % 100; if d < 10 then trunc d q else truncK (d - 10) q

/-- From mode 100 on, tiny closed terms such as identities stay concrete. -/
def keeps (d : Nat) (q : Pat) : Bool := pfv q != 0 || (100 ≤ d && psize q ≤ d / 100 && noRef q)

/-- Modes 20 and up look through holes: shape of the first member of each class. -/
partial def shape (g : Gram) : Nat → Pat → Pat
  | 0, _ => .var 0
  | _+1, .var i => .var i
  | d+1, .lam b => .lam (shape g d b)
  | d+1, .app f a => .app (shape g d f) (shape g d a)
  | d+1, .ref x => match prods g x with | p :: _ => shape g (d+1) p | [] => .var 0

structure St where
  g : Gram := []
  keys : List (Pat × Nat) := []

/-- Evaluation lemmas the current grammar supports, added one at a time. -/
def lemmas (g : Gram) : Lems := Id.run do
  let ids := (g.map (·.1)).eraseDups
  let ground := ids.filter fun w => w != 0 && (prods g w).all (fun p => noRef p && (match p with | .lam _ => true | _ => false))
  let xs := ids.filter fun x => x != 0 && (prods g x).any (fun p => match p with | .app .. => true | _ => false)
  let holds (L : Lems) := L.all fun (x, w) => (prods g x).all fun q => !isRef q && lrun g L w 20 q
  let mut L : Lems := []
  for _ in List.range 4 do
    for x in xs do
      if (target L x).isNone then
        match ground.find? (fun w => holds (L ++ [(x, w)])) with
        | some w => L := L ++ [(x, w)]
        | none => pure ()
  return L

def addProd (x : Nat) (p : Pat) : StateM St Unit :=
  modify fun s => if s.g.contains (x, p) then s else { s with g := s.g ++ [(x, p)] }

def classOf (k : Pat) : StateM St Nat := do
  let s ← get
  match s.keys.find? (·.1 == k) with
  | some (_, i) => pure i
  | none =>
    let i := s.keys.length + 1
    set { s with keys := (k, i) :: s.keys }
    pure i

/-- Replace closed subterms by grammar classes, classes keyed by their top d levels. -/
def abs (d : Nat) : Pat → StateM St Pat
  | .ref x => pure (.ref x)
  | .var i => pure (.var i)
  | .lam b => do
    let q := Pat.lam (← abs d b)
    if keeps d q then pure q else
      let gg := (← get).g
      let c ← classOf (if 20 ≤ d % 100 then shape gg (d % 100 - 20) q else key d q); addProd c q; pure (.ref c)
  | .app f a => do
    let q := Pat.app (← abs d f) (← abs d a)
    if keeps d q then pure q else
      let gg := (← get).g
      let c ← classOf (if 20 ≤ d % 100 then shape gg (d % 100 - 20) q else key d q); addProd c q; pure (.ref c)

/-- Abstract a state: keep its head spine. -/
def norm (d : Nat) (deep : Bool) : Pat → StateM St Pat
  | .app f a => do pure (.app (← norm d deep f) (← abs d a))
  | .lam b => do if deep then pure (.lam (← abs d b)) else pure (.lam b)
  | p => pure p

partial def explore (sp : Bool) (d : Nat) (deep : Bool) (L : Lems) (fuel : Nat) (moved : Bool) (p : Pat) : StateM St Bool := do
  if fuel == 0 then return false
  if moved then
    let q ← norm d deep p
    if incl (← get).g 8 q (.ref 0) then return true
    let g := (← get).g
    if sp && (pspine q).any (fun r => incl g 8 r (.ref 0)) then return true
    if psize q > 80 then return false
    addProd 0 q
    return true
  let s ← get
  match hstep s.g L p with
  | some (real, qs) =>
    if qs.length > 20 then return false
    for q in qs do
      unless ← explore sp d deep L (fuel-1) real q do return false
    return true
  | none =>
    match p with
    | .ref x =>
      for q in prods s.g x do
        unless ← explore sp d deep L (fuel-1) false q do return false
      return true
    | _ => return false

def infer (sp : Bool) (d : Nat) (deep : Bool) (t : Term) : Option (Gram × Lems) := Id.run do
  let mut s : St := {}
  let (p, s') := (norm d deep (embed t)).run s
  s := s'
  s := (addProd 0 p).run s |>.2
  for _ in List.range 25 do
    let before := s.g.length
    for r in prods s.g 0 do
      let (ok, s2) := (explore sp d deep (lemmas s.g) 12 false r).run s
      s := s2
      if !ok || s.g.length > 40 then return none
    if s.g.length == before then
      let L := lemmas s.g
      return if regCheck s.g L 0 && incl s.g 20 (embed t) (.ref 0) then some (s.g, L) else none
  return none

partial def findLoop (n : Nat) (t : Term) : Option (List Nat) :=
  if hloop 30 [] t then some [] else
  if n == 0 || bigger 60 t then none else
  (succs t).zipIdx.findSome? fun (u, i) => (findLoop (n-1) u).map (i :: ·)

partial def findSpine (n : Nat) (t : Term) : Option (List Nat × Nat) :=
  match (spine t).zipIdx.findSome? (fun (x, k) => if k != 0 && !(bigger 60 x) && hloop 30 [] x then some k else none) with
  | some k => some ([], k)
  | none =>
    if n == 0 || bigger 60 t then none else
    (succs t).zipIdx.findSome? fun (u, i) => (findSpine (n-1) u).map (fun r => (i :: r.1, r.2))

/-- Free variable correspondence turning a into b, if b looks like a renaming of a. -/
def matchRen : Nat → Term → Term → List (Nat × Nat) → Option (List (Nat × Nat))
  | k, var i, var j, m =>
    if i < k then (if i == j then some m else none)
    else if j < k then none
    else match m.find? (·.1 == i - k) with
      | some x => if x.2 == j - k then some m else none
      | none => some ((i - k, j - k) :: m)
  | k, lam a, lam b, m => matchRen (k+1) a b m
  | k, app f a, app g b, m => (matchRen k f g m).bind (matchRen k a b)
  | _, _, _, _ => none

def renList (m : List (Nat × Nat)) : List Nat :=
  let top := m.foldl (fun a x => max a (x.1 + 1)) 0
  (List.range top).map fun i => ((m.find? (·.1 == i)).map (·.2)).getD i

/-- Walk the graph looking for a node that renames one of its ancestors. -/
partial def findRcyc (depth : Nat) (hist : List (Term × List Nat)) (path : List Nat) (t : Term) (budget : Nat) : Option (List Nat × List Nat × List Nat) × Nat := Id.run do
  if budget == 0 || bigger 60 t then return (none, budget)
  -- hist holds ancestors with their depth in path
  for (a, pre) in hist do
    if let some m := matchRen 0 a t [] then
      let r := renList m
      let p := path.drop pre.length
      if !p.isEmpty && walkPath p a == some (ren (renOf r) a) then return (some (pre, p, r), budget)
  if depth == 0 then return (none, budget)
  let mut b := budget - 1
  for (u, i) in (succs t).zipIdx do
    let (res, b') := findRcyc (depth-1) ((t, path) :: hist) (path ++ [i]) u b
    b := b'
    if res.isSome then return (res, b)
  return (none, b)

/-- Close a single nonterminal under: lambdas applied to members give applications of members. -/
partial def addT : Pat → StateM Gram Bool
  | .ref 0 => pure true
  | .lam b => do
    if pfv (.lam b) != 0 then return false
    modify fun g => if g.contains (0, .lam b) then g else g ++ [(0, .lam b)]
    pure true
  | .app f a => do
    modify fun g => if g.contains (0, .app (.ref 0) (.ref 0)) then g else g ++ [(0, .app (.ref 0) (.ref 0))]
    pure ((← addT f) && (← addT a))
  | _ => pure false

def inferApps (t : Term) : Option Gram := Id.run do
  let (ok, g0) := (addT (embed t)).run []
  if !ok then return none
  let mut g := g0
  for _ in List.range 20 do
    let before := g.length
    for p in prods g 0 do
      if let .lam b := p then
        let q := pinst b (.ref 0)
        let rec strip : Pat → Pat
          | .lam c => strip c
          | c => c
        match strip q with
        | .app .. =>
          let (ok, g') := (addT q).run g
          if !ok then return none
          g := g'
        | _ => return none
    if g.length > 30 then return none
    if g.length == before then
      return if appsCheck g 0 && incl g 20 (embed t) (.app (.ref 0) (.ref 0)) then some g else none
  return none

partial def findApps (n : Nat) (t : Term) : Option (List Nat × Gram) :=
  match inferApps t with
  | some g => some ([], g)
  | none =>
    if n == 0 || bigger 60 t then none else
    (succs t).zipIdx.findSome? fun (u, i) => (findApps (n-1) u).map (fun r => (i :: r.1, r.2))

/-- Hand-designed family: values reduce to A; K forgets its argument. -/
def family (A : Term) : Gram × Lems :=
  let a := embed A
  ([(0, .app (.ref 1) (.ref 1)), (0, .app (.ref 1) (.ref 0)), (1, a), (1, .app (.ref 1) (.ref 3)),
    (1, .app (.ref 3) (.ref 3)), (3, .lam (.ref 1)), (4, a)], [(1, 4)])

def family2 (A : Term) : Gram × Lems :=
  let a := embed A
  ([(0, .app (.ref 1) (.ref 1)), (1, a), (1, .app (.ref 3) (.ref 3)), (3, .lam (.ref 1)), (4, a)], [(1, 4)])

def inferFamily (t : Term) : Option (Gram × Lems) :=
  let cands := match t with
    | .app _ (.lam b) => [Term.lam b]
    | _ => []
  cands.findSome? fun A =>
    [family A, family2 A].findSome? fun (g, L) =>
      if regCheck g L 0 && incl g 20 (embed t) (.ref 0) then some (g, L) else none

/-- Value families: two classes, states "value applied to value", values grown by one extra shape. -/
def valueGrams (X : Term) : List (Gram × Lems) :=
  let x := embed X
  let v : Pat := .ref 1
  let exts : List (List Pat) :=
    [[], [.lam (.app v (.var 0))], [.lam (.app (.app v (.var 0)) (.lam (.var 0)))],
     [.app (.lam v) (.lam (.var 0))], [.app (.lam v) (.lam (.lam v))], [.app v (.lam v)],
     [.lam (.app (.app v (.var 0)) (.lam (.var 1)))], [.lam (.app v (.var 0)), .lam (.lam (.app v (.var 0))), .app v v]]
  let tops : List (List Pat) := [[.app v v], [.app v v, .app v (.lam v)]]
  let gs := exts.flatMap fun e => tops.map fun s => s.map (Prod.mk 0) ++ (x :: e).map (Prod.mk 1)
  -- second pass: with the lemma that every value evaluates to X itself
  gs.map (·, []) ++ gs.map fun g => (g ++ [(2, x)], [(1, 2)])

def inferValues (t : Term) : Option (Gram × Lems) :=
  match t with
  | .app _ (.lam b) =>
    (valueGrams (.lam b)).findSome? fun (g, L) =>
      if incl g 20 (embed t) (.ref 0) && regCheck g L 0 then some (g, L) else none
  | _ => none

/-- A spine element that lies in a value family. -/
def findSValues (t : Term) : Option (Nat × Gram × Lems) :=
  (spine t).zipIdx.findSome? fun (x, k) =>
    if k == 0 then none else (inferValues x).map fun r => (k, r.1, r.2)

/-- A loop once internal redexes are simplified away, possibly further along the graph. -/
partial def findSim (n : Nat) (t : Term) : Option (List Nat × Nat) :=
  match [1, 2, 3].find? (fun d => sloop d 16 [] t) with
  | some d => some ([], d)
  | none =>
    if n == 0 || bigger 40 t then none else
    (succs t).zipIdx.findSome? fun (u, i) => (findSim (n-1) u).map (fun r => (i :: r.1, r.2))

partial def findCyc (n : Nat) (t : Term) : Option (List Nat) :=
  if cyc 10 [] t then some [] else
  if n == 0 || bigger 40 t then none else
  (succs t).zipIdx.findSome? fun (u, i) => (findCyc (n-1) u).map (i :: ·)

partial def findReg (sp : Bool) (n : Nat) (t : Term) : Option (List Nat × Gram × Lems) :=
  if tchk 60 t then none else
  match [2,1,3,23,24,22,25,323,0,302,702,802,303,4,12,13,312,712,11,14,6].findSome? (fun d => (infer sp d false t).orElse (fun _ => infer sp d true t)) with
  | some g => some ([], g)
  | none =>
    if n == 0 || bigger 60 t then none else
    (succs t).zipIdx.findSome? fun (u, i) => (findReg sp (n-1) u).map (fun r => (i :: r.1, r.2))

inductive GCert where
  | loop (path : List Nat)
  | reg (path : List Nat) (g : Gram) (L : Lems)
  | cyc (path : List Nat)
  | apps (path : List Nat) (g : Gram)
  | rcyc (path p r : List Nat)
  | spn (path : List Nat) (k : Nat)
  | sreg (path : List Nat) (k : Nat) (g : Gram) (L : Lems)
  | sim (path : List Nat) (d : Nat)
  | hand (path : List Nat) (i : Nat)
  deriving Inhabited
deriving instance Inhabited for BLC.Term

def search (t : Term) : Option GCert :=
  -- hand-proved families (BLC/Open.lean, BLC/Open33.lean)
  if hs t == some (.app (X1 0) (X1 0)) then some (.hand [0] 1) else
  if hs t == some (.app X2 X2) then some (.hand [0] 2) else
  if hs t == some (.app (X3 0) (X3 0)) then some (.hand [0] 3) else
  if hs t == some (.app (X4 0) (X4 0)) then some (.hand [0] 4) else
  if hs t == some (.app X5 X5) then some (.hand [0] 5) else
  if hs t == some (.app X6 X6) then some (.hand [0] 6) else
  if hs t == some (.app Z (.app Z Z)) then some (.hand [0] 7) else
  if hs t == some (.app (.app Z Z) Z) then some (.hand [0] 8) else
  match findLoop 12 t with
  | some p => some (.loop p)
  | none =>
    match findSpine 12 t with
    | some r => some (.spn r.1 r.2)
    | none =>
    match (findRcyc 30 [] [] t 3000).1 with
    | some r => some (.rcyc r.1 r.2.1 r.2.2)
    | none =>
    if let some r := (hs t).bind (fun u => match u with | .app _ (.lam b) => inferFamily (.app (.lam b) (.lam b)) |>.filter (fun c => incl c.1 20 (embed u) (.ref 0)) | _ => none) then some (.reg [0] r.1 r.2) else
    if let some r := (hs t).bind inferValues then some (.reg [0] r.1 r.2) else
    if let some r := (hs t).bind findSValues then some (.sreg [0] r.1 r.2.1 r.2.2) else
    if let some r := findSim 4 t then some (.sim r.1 r.2) else
    match findApps 8 t with
    | some r => some (.apps r.1 r.2)
    | none =>
    match findCyc 8 t with
    | some p => some (.cyc p)
    | none => ((findReg false 8 t).orElse fun _ => findReg true 4 t).map (fun r => .reg r.1 r.2.1 r.2.2)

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

def tm : Term → String
  | var i => s!"(.var {i})"
  | lam b => s!"(.lam {tm b})"
  | app f a => s!"(.app {tm f} {tm a})"
def pt : Pat → String
  | .var i => s!"(.var {i})"
  | .lam b => s!"(.lam {pt b})"
  | .app f a => s!"(.app {pt f} {pt a})"
  | .ref x => s!"(.ref {x})"
def lst (l : List String) : String := "[" ++ ", ".intercalate l ++ "]"

def GCert.print : GCert → String
  | .loop p => s!"{lst (p.map toString)} (.loop 30)"
  | .reg p g L => s!"{lst (p.map toString)} (.reg {lst (g.map fun r => s!"({r.1}, {pt r.2})")} {lst (L.map fun r => s!"({r.1}, {r.2})")} 0)"
  | .cyc p => s!"{lst (p.map toString)} (.cyc 10)"
  | .sreg p k g L => s!"{lst (p.map toString)} (.sreg {k} {lst (g.map fun r => s!"({r.1}, {pt r.2})")} {lst (L.map fun r => s!"({r.1}, {r.2})")} 0)"
  | .hand p i => s!"{lst (p.map toString)} .open{i}"
  | .sim p d => s!"{lst (p.map toString)} (.sloop {d} 16)"
  | .spn p k => s!"{lst (p.map toString)} (.spine {k} 30)"
  | .apps p g => s!"{lst (p.map toString)} (.apps {lst (g.map fun r => s!"({r.1}, {pt r.2})")} 0)"
  | .rcyc p q r => s!"{lst (p.map toString)} (.rcyc {lst (q.map toString)} {lst (r.map toString)})"

/- Balanced search tree; one theorem per node. -/
partial def emitTree (es : Array (Nat × Term × GCert)) (lo hi : Nat) (out : IO.FS.Stream) : IO String := do
  if lo ≥ hi then return "Tree.nil"
  let mid := (lo + hi) / 2
  let l ← emitTree es lo mid out
  let r ← emitTree es (mid+1) hi out
  let (k, t, c) := es[mid]!
  out.putStrLn s!"noncomputable def t{mid} : Tree := .node {l} {k} {tm t} {c.print} {r}"
  let ok (s : String) := if s == "Tree.nil" then "rfl" else s ++ "_ok"
  out.putStrLn s!"theorem t{mid}_ok : t{mid}.ok = true := Tree.ok_node (by decide +kernel) {ok l} {ok r}"
  return s!"t{mid}"

inductive Pr where
  | good
  | pl (p : Pr)
  | pf (g m d : Nat) (p : Pr)
  | pa (f : Term) (p : Pr)

def Pr.print : Pr → String
  | .good => s!"(good {evalFuel} cert)"
  | .pl p => s!"(pl {p.print})"
  | .pf g m d p => s!"(pf {g} {m} {d} {p.print})"
  | .pa f p => s!"(pa {tm f} {p.print})"

abbrev Memo := List ((Nat × Nat) × Nat)

partial def count (n d : Nat) : StateM Memo Nat := do
  match (← get).find? (·.1 == (n,d)) with
  | some x => pure x.2
  | none =>
    let mut c := if 2 ≤ n && n - 2 < d then 1 else 0
    if 4 ≤ n then
      c := c + (← count (n-2) (d+1))
      for i in List.range (n - 5) do
        c := c + (← count (i+2) d) * (← count (n-4-i) d)
    modify (((n,d), c) :: ·)
    pure c

def cnt (n d : Nat) : Nat := (count n d).run' []

def Pr.weight : Pr → Nat
  | .good => 1
  | .pl p => p.weight
  | .pf _ m d p => cnt m d * p.weight
  | .pa _ p => p.weight

structure Out where
  leaves : Array (Nat × String) := #[]
  joins : Array String := #[]
  next : Nat := 0

def fresh : StateM Out String := do
  let s ← get; set { s with next := s.next + 1 }; pure s!"s{s.next}"

def limit := 4000

mutual
partial def goal (g n d : Nat) (p : Pr) : StateM Out String := do
  let w := cnt n d * p.weight
  let stmt := s!"all {g} {n} {d} {p.print} = true"
  if w ≤ limit || n < 4 then
    let nm ← fresh
    modify fun s => { s with leaves := s.leaves.push (w + 20, s!"theorem {nm} : {stmt} := by decide +kernel") }
    return nm
  let g' := g - 1
  let hv ← if n - 2 < d then do
      let r ← app1 p (var (n-2))
      match r with
      | some nm => pure s!"(fun _ => {nm})"
      | none => pure "(fun _ => by decide +kernel)"
    else pure "(fun h => absurd h (by decide))"
  let hl ← goal g' (n-2) (d+1) (.pl p)
  let mut ks : Array String := #[]
  for k in List.range (n - 5) do
    ks := ks.push (← goal g' (k+2) d (.pf g' (n-4-k) d p))
  let nm ← fresh
  let arms := String.join ((List.range ks.size).map fun k => s!"\n    | {k}, _ => {ks[k]!}")
  let ha := s!"(fun k h => match k, h with{arms}\n    | j+{ks.size}, h => absurd h (by omega))"
  modify fun s => { s with joins := s.joins.push s!"theorem {nm} : {stmt} :=\n  all_split {g'} {n} {d} _ (by omega)\n  {hv}\n  {hl}\n  {ha}" }
  return nm
/-- Prove p t = true: by a further enumeration goal (some name), or directly (none). -/
partial def app1 (p : Pr) (t : Term) : StateM Out (Option String) := do
  match p with
  | .good => pure none
  | .pl p => pure ((← app1 p (lam t)).map fun nm => s!"(of_pl {nm})")
  | .pa f p => if shrinks f t then pure none else pure ((← app1 p (app f t)).map fun nm => s!"(of_pa {nm})")
  | .pf g m d p => pure (some s!"(of_pf {← goal g m d (.pa t p)})")
end

partial def decode : List Char → Option (Term × List Char)
  | '0' :: '0' :: r => (decode r).map fun (b, r) => (lam b, r)
  | '0' :: '1' :: r => (decode r).bind fun (f, r) => (decode r).map fun (a, r) => (app f a, r)
  | '1' :: r =>
    let n := (r.takeWhile (· == '1')).length
    some (var n, (r.drop n).drop 1)
  | _ => none

def main (args : List String) : IO Unit := do
  if let ["one", bits] := args then
    let some (t, _) := decode bits.toList | return
    IO.println (match search t with | some c => s!"{bits} {c.print}" | none => s!"{bits} NONE")
    return
  let B := args[0]!.toNat!
  let openRef ← IO.mkRef (#[] : Array String)
  let ents ← IO.mkRef (#[] : Array (Nat × Term × GCert))
  let hard ← IO.mkRef 0
  let t0 ← IO.monoMsNow
  for n in List.range (B+1) do
    gen n ((B - n) / 2) (fun t => do
      if (hs t).isSome then
        hard.modify (·+1)
        if !(tchk evalFuel t) then
          match search t with
          | some c => ents.modify (·.push (code t 1, t, c))
          | none =>
            openRef.modify (·.push s!"{n} {enc t}")
            IO.println s!"OPEN {n} {enc t}"
            (← IO.getStdout).flush)
  let es := (← ents.get).qsort (fun a b => a.1 < b.1)
  let regs := es.filter (fun e => match e.2.2 with | .reg .. => true | _ => false)
  IO.println s!"B={B} hard={← hard.get} divergers={es.size} grammar={regs.size} open={(← openRef.get).size} searchMs={(← IO.monoMsNow) - t0}"
  unless (← openRef.get).isEmpty do return
  let dirp := s!"Bounds/B{B}"
  IO.FS.createDirAll dirp
  let h ← IO.FS.Handle.mk s!"{dirp}/Table.lean" .write
  let out := IO.FS.Stream.ofHandle h
  out.putStrLn s!"import BLC.Reg\nnamespace BLC.Bound{B}\nopen Term\nset_option maxRecDepth 100000"
  let root ← emitTree es 0 es.size out
  let rootOk := if root == "Tree.nil" then "rfl" else root ++ "_ok"
  out.putStrLn s!"noncomputable def table : Tree := {root}\ntheorem table_ok : table.ok = true := {rootOk}\nnoncomputable def cert : Term → Bool := table.cert\nend BLC.Bound{B}"
  h.flush
  let (roots, o) := ((List.range (B+1)).mapM (fun n => goal (n+1) n ((B - n) / 2) .good)).run {}
  let total := o.leaves.foldl (fun a l => a + l.1) 0
  let target := total / 48 + 1
  let mut files : Array (Array String) := #[#[]]
  let mut acc := 0
  for (w, s) in o.leaves do
    if acc + w > target && !files.back!.isEmpty then
      files := files.push #[]; acc := 0
    files := files.modify (files.size - 1) (·.push s)
    acc := acc + w
  let header := s!"namespace BLC.Bound{B}\nopen Term\nset_option maxRecDepth 100000\n"
  for i in List.range files.size do
    IO.FS.writeFile s!"{dirp}/L{i}.lean" (s!"import Bounds.B{B}.Table\n" ++ header ++ "\n".intercalate files[i]!.toList ++ s!"\nend BLC.Bound{B}\n")
  let imports := String.join ((List.range files.size).map fun i => s!"import Bounds.B{B}.L{i}\n")
  let arms := String.join ((List.range (B+1)).map fun n => s!"\n  | {n}, _ => {roots[n]!}")
  IO.FS.writeFile s!"{dirp}/Main.lean" (imports ++ header ++ "\n".intercalate o.joins.toList ++ s!"

theorem checked (n : Nat) (h : n ≤ {B}) : checkLen {evalFuel} cert {B} n = true :=
  match n, h with{arms}
  | k+{B+1}, h => absurd h (by omega)

/-- Every closed program of at most {B} bits: the verdict is exactly existence of a beta-normal form. -/
theorem closed (t : Term) (hc : fvb t = 0) (h : size t ≤ {B}) : diverges {evalFuel} t = false ↔ WN t :=
  verdict {evalFuel} {B} cert (fun _ h => Tree.sound table table_ok _ _ h) checked t (by omega)

#print axioms closed

end BLC.Bound{B}
")
  IO.println s!"files={files.size} leafTheorems={o.leaves.size} joins={o.joins.size} weight={total}"
