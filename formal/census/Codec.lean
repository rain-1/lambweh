import Scan

namespace Scan
open BLC BLC.Term

def ones : List Char → Option (Nat × List Char)
  | '0' :: xs => some (0,xs)
  | '1' :: xs => do
    let (i,r) ← ones xs
    return (i+1, r)
  | _ => none

def decode : Nat → List Char → Option (Term × List Char)
  | 0, _ => none
  | n+1, '0' :: '0' :: xs => do
    let (b, r) ← decode n xs
    return (lam b, r)
  | n+1, '0' :: '1' :: xs => do
    let (b, ys) ← decode n xs
    let (a, r) ← decode n ys
    return (app b a, r)
  | _+1, '1' :: xs => do
    let (i, r) ← ones xs
    return (var i, r)
  | _, _ => none

theorem ones_read (n : Nat) (r : List Char) :
    ones (List.replicate n '1' ++ '0' :: r) = some (n,r) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ones, ih]

theorem enc_size (t : Term) : (enc t).length = size t := by
  have a : "0".length = 1 := rfl
  have b : "00".length = 2 := rfl
  have c : "01".length = 2 := rfl
  induction t <;> simp_all [size, enc, String.length_ofList] <;> omega

theorem read_suffix (t : Term) (n) (xs : List Char) (h : size t ≤ n) :
    decode n ((enc t).toList ++ xs) = some (t, xs) := by
  induction t generalizing n xs with
  | var i =>
    cases n with
    | zero => simp [size] at h
    | succ n => simp [enc, List.replicate_succ, decode, ones_read]
  | lam b ih =>
    simp only [size] at h
    cases n with
    | zero => omega
    | succ n => simp [enc, decode, ih n xs (by omega)]
  | app f a i j =>
    simp only [size] at h
    cases n with
    | zero => omega
    | succ n => simp [enc, decode, i n _ (by omega), j n xs (by omega)]

def readClosed (s : String) : Option Term := do
  let (t, []) ← decode s.length s.toList | none
  if fvb t = 0 ∧ enc t = s then return t else none

theorem roundTrip {t : Term} (hc : fvb t = 0) : readClosed (enc t) = some t := by
  have e := read_suffix t (size t) [] (Nat.le_refl _)
  simp only [List.append_nil] at e
  simp [readClosed, enc_size, e, hc]

theorem exactInput {s : String} {t : Term} (h : readClosed s = some t) : fvb t = 0 ∧ enc t = s := by
  unfold readClosed at h

  cases e : decode s.length s.toList with
  | none => simp [e] at h
  | some p =>
    obtain ⟨a,r⟩ := p
    cases r with
    | cons => simp [e] at h
    | nil =>
      by_cases good : fvb a = 0 ∧ enc a = s
      · simp [e,good] at h
        exact h ▸ good
      · simp [e,good] at h
end Scan
