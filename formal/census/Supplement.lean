import Forward
import Parity
import Swap
import Kinds
import Frontier

/-! A small final proof layer. Adding a proof here never invalidates a bulk check. -/
namespace Scan.Next
open BLC

def bespoke := [Delay.src, Kinds.src, Forward.src, Swap.src, Parity.src]

private theorem fixed {s : String} {x : BLC.Term} (p : readClosed s = some x)
    {t : BLC.Term} (hc : fvb t = 0) (e : enc t = s) : t = x := by
  rw [← e,roundTrip hc] at p
  exact Option.some.inj p

theorem special {t : BLC.Term} (hc : fvb t = 0) (ok : enc t ∈ bespoke) : ¬WN t := by
  simp only [bespoke,List.mem_cons,List.not_mem_nil,or_false] at ok
  rcases ok with e|e|e|e|e
  · have p : (readClosed Delay.src).map castTerm = some Delay.program := by decide +kernel
    obtain ⟨x,eq,ex⟩ := Option.map_eq_some_iff.mp p
    rw [fixed eq hc e,bridge,ex]
    exact Delay.divergent
  · have p : (readClosed Kinds.src).map castTerm = some Kinds.program := by decide +kernel
    obtain ⟨x,eq,ex⟩ := Option.map_eq_some_iff.mp p
    rw [fixed eq hc e,bridge,ex]
    exact Kinds.divergent
  · have p : (readClosed Forward.src).map castTerm = some Forward.program := by decide +kernel
    obtain ⟨x,eq,ex⟩ := Option.map_eq_some_iff.mp p
    rw [fixed eq hc e,bridge,ex]
    exact Forward.divergent
  · have p : (readClosed Swap.src).map castTerm = some Swap.program := by decide +kernel
    obtain ⟨x,eq,ex⟩ := Option.map_eq_some_iff.mp p
    rw [fixed eq hc e,bridge,ex]
    exact Swap.divergent
  · have p : (readClosed Parity.src).map castTerm = some Parity.program := by decide +kernel
    obtain ⟨x,eq,ex⟩ := Option.map_eq_some_iff.mp p
    rw [fixed eq hc e,bridge,ex]
    exact Parity.divergent

def applyExtra (db : DB) (s : String) : Option Bool := do
  let t ← readClosed s
  if size t = 45 then
    if enc t ∈ bespoke then some false else (fetch db 0 t).map Subtype.val
  else none

def Claim (s : String) (b : Bool) :=
  ∃ t, enc t = s ∧ fvb t = 0 ∧ size t ≤ 45 ∧ (b = true ↔ WN t)

theorem extra_sound {s : String} {b : Bool} {db : DB} (h : applyExtra db s = some b) :
    Claim s b := by
  cases e : readClosed s with
  | none => simp [applyExtra,e] at h
  | some t =>
    obtain ⟨hc,he⟩ := exactInput e
    by_cases w : size t = 45
    · refine ⟨t,he,hc,by omega,?_⟩
      by_cases ok : enc t ∈ bespoke
      · have hb : false = b := by simpa [applyExtra,e,w,ok] using h
        simp [← hb,special hc ok]
      · have p : (fetch db 0 t).map Subtype.val = some b := by
          simpa [applyExtra,e,w,ok] using h
        obtain ⟨⟨_,proof⟩,_,eq⟩ := Option.map_eq_some_iff.mp p
        rw [wn_iff_N, ← eq]
        exact proof
    · simp [applyExtra,e,w] at h

def verifyExtra (raw final : List String) (text : String) : Bool :=
  match loadDB text with
  | none => false
  | some db =>
    raw.all (fun s => (applyExtra db s).isNone == final.contains s) &&
    final.all (fun s => raw.contains s && (readClosed s).isSome)

def finish (raw : List String) (old fresh : Nat → String) (text s : String) : Option Bool :=
  if s ∈ raw then applyExtra ((loadDB text).getD {}) s else classify raw old fresh s

theorem finish_sound {raw old fresh text s b} (h : finish raw old fresh text s = some b) :
    Claim s b := by
  unfold finish at h
  split at h
  · exact extra_sound h
  · obtain ⟨t,e,hc,hb,_,_,hp⟩ := correct h
    exact ⟨t,e,hc,hb,hp⟩

theorem finish_complete {raw final old fresh text}
    (width : ∀ s ∈ raw, String.length s = 45)
    (prior : ∀ n ≤ 44, checked n (old n))
    (checks : ∀ n ≤ 45, ∃ xs : List String, (∀ x ∈ xs, x ∈ raw) ∧ checked45 xs n (fresh n))
    (extra : verifyExtra raw final text)
    (t : BLC.Term) (hc : fvb t = 0) (hb : (enc t).length ≤ 45) :
    finish raw old fresh text (enc t) = none ↔ t = mystery ∨ enc t ∈ final := by
  cases e : loadDB text with
  | none => simp [verifyExtra,e] at extra
  | some db =>
    simp only [verifyExtra,e,Bool.and_eq_true,List.all_eq_true] at extra
    by_cases ha : enc t ∈ raw
    · have h := extra.1 _ ha
      have ne : t ≠ mystery := by
        have := width _ ha
        intro eq
        rw [eq,enc_size,input.1] at this
        contradiction
      simp only [finish,ha,ite_true,e,Option.getD_some,ne,false_or]
      cases hq : applyExtra db (enc t) <;> simp_all
    · have hf : enc t ∉ final := by
        intro hf
        have := (extra.2 _ hf).1
        exact ha (by simpa using this)
      simpa [finish,ha,hf] using all45 raw width old fresh prior checks t hc hb

#print axioms finish_sound
#print axioms finish_complete
end Scan.Next
