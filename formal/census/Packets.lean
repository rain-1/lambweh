import FortyFour
import BlcVerify

namespace Scan
open Limb.Trap Limb.BlcVerify
open Limb.Verify (parsePath)
open Limb.Theory.Church (num)
open Limb.Theory.DecoratedChurch (ClsN cls_NN cls_norm_N)

/-- A finite tree of Church twos can be normalized without constructing its value. -/
def twos : (t : Term) → Option (PLift (ClsN t))
  | .app f a => do
    let ⟨p⟩ ← twos f
    let ⟨q⟩ ← twos a
    return ⟨cls_NN f a p q⟩
  | t =>
    if h : t = num 2 then some ⟨2, by decide, h ▸ Limb.Theory.DecoratedChurch.BetaConv.refl _⟩
    else none

structure Entry where
  t : Term
  b : Bool
  ok : b = true ↔ HasNormalForm t

abbrev DB := Std.HashMap String Entry

def accept (t : Term) (h : HasNormalForm t) : Entry := ⟨t, true, iff_of_true rfl h⟩

def tower (bits paths : String) : Option Entry := do
  let t ← parseBlc bits
  let ⟨u, h⟩ ← Limb.Verify.walk t (← parseFlexSteps paths)
  let ⟨p⟩ ← twos u
  return accept t (by
    obtain ⟨v,q,r⟩ := cls_norm_N u p
    exact ⟨v,h.trans q,r⟩)


def typed {α} (parse : String → Option Term) (parts : Option (String × α))
    (h : ∃ bits spec t, parts = some (bits,spec) ∧ parse bits = some t ∧ HasNormalForm t) :
    Option (String × Entry) := do
  match e : parts with
  | none => none
  | some (bits, _) =>
    match f : parse bits with
    | none => none
    | some t => return (bits, accept t (by
      obtain ⟨_,_,_,hp,ht,hn⟩ := h
      rw [e] at hp
      cases hp
      rw [f] at ht
      cases ht
      exact hn))

def packet (tables : Array Limb.Verify.Batch.Table) (tokens : List String) :
    Option (String × Entry) := do
  match tokens with
  | ["Twos",bits,paths] => return (bits, ← tower bits paths)
  | "BN" :: bits :: target :: rest =>
    let paths ← rest.mapM parsePath
    if h : verifyBlcNormal bits (if target == "-" then none else some target) paths = true then
      match e : parseBlc bits with
      | none => none
      | some t => return (bits, accept t (by
          obtain ⟨_,u,p,q,r,_⟩ := blcNormalVerified h
          rw [e] at p
          cases p
          exact ⟨u,q,r⟩))
    else none
  | "BT" :: _ =>
    if h : verifyBlcSimpleType tokens = true then
      typed _ _ (blcSimpleTypeVerified h)
    else none
  | "BE" :: _ =>
    if h : verifyBlcEvenBlock tokens = true then
      typed _ _ (blcEvenBlockVerified h)
    else none
  | "BDem" :: _ | "BExp" :: _ | "BEndo" :: _ | "BSF" :: _ | "BDN" :: _ | "BKAlg" :: _ =>
    let ⟨bits, ⟨t,h⟩⟩ ← Limb.BlcVerifyExt.verifyNormV12 tokens
    return (bits, accept t h.2)
  | _ =>
    match h : verifyBlcLine tables tokens with
    | some (.divergent bits) =>
      match e : parseBlc bits with
      | none => none
      | some t => return (bits, ⟨t, false, iff_of_false (by decide) (by
          obtain ⟨_,p,q⟩ := blcLineDivergentVerified h
          rw [e] at p
          cases p
          exact q)⟩)
    | _ => none

/-- Lookups are hints. Only exact AST equality transports the stored theorem. -/
def fetch (db : DB) (d : Nat) (t : BLC.Term) : Option (Judged t) := do
  let x := close d t
  let p ← db[enc x]?
  if e : p.t = castTerm x then
    return ⟨p.b, p.ok.trans (by
      rw [e, ← bridge]
      exact (close_iff d t).trans (BLC.wn_iff_N t))⟩
  else none

def resolve (db : DB) : Oracle := fun t =>
  if h : quick 32 t = true then some ⟨true,iff_of_true rfl (quick_sound h)⟩
  else
    match fetch db (BLC.fvb t) t with
    | some x => some x
    | none =>
      match h : walk 500 4096 (close (BLC.fvb t) t) with
      | some _ =>
        some ⟨true, iff_of_true rfl (by
          rw [← BLC.wn_iff_N, ← close_iff (BLC.fvb t), BLC.wn_iff_N]
          exact walk_sound h)⟩
      | none => fetch db ((44-BLC.size t)/2) t
end Scan

namespace Scan

/-- Each size shard starts with its own pooled table dictionary. -/
def loadDB (text : String) : Option DB := do
  let mut tables : Array Limb.Verify.Batch.Table := #[]
  let mut db : DB := {}
  for line in text.splitOn "\n" do
    match line.splitOn " " with
    | [""] => continue
    | ["Reset"] => tables := #[]
    | "T" :: data =>
      let rows ← Limb.Verify.parseRows data
      tables := tables.push (Limb.Verify.Batch.prepareTable rows)
    | toks =>
      let (bits,p) ← packet tables toks
      if db.contains bits then return ← none
      db := db.insert bits p
  return db

def checked (n : Nat) (text : String) : Bool :=
  match loadDB text with
  | none => false
  | some db => covered (resolve db) mystery 44 n

def portfolio (s : Nat → String) (n : Nat) := resolve ((loadDB (s n)).getD {})

theorem certified (s : Nat → String) (checks : ∀ n ≤ 44, checked n (s n) = true)
    (t : BLC.Term) (hc : BLC.fvb t = 0) (hb : BLC.size t ≤ 44) (hne : t ≠ mystery) :
    ∃ b, answer (portfolio s) t = some b ∧ (b = true ↔ BLC.WN t) := by
  apply through44 _ _ t hc hb hne
  intro n hn
  have h := checks n hn
  unfold checked at h
  unfold portfolio
  cases e : loadDB (s n) <;> simp_all only [Bool.false_eq_true, Option.getD_some]

#print axioms certified
end Scan
