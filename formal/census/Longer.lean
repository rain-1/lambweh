import Scan
open BLC BLC.Term
namespace Scan

/-- Count total visits as well as depth. The returned number is unused fuel. -/
def walk : Nat → Nat → Term → Option Nat
  | 0, _, _ | _, 0, _ => none
  | n+1, fuel+1, t =>
    match hs t with
    | some u => if (room u 1024).isSome then walk n fuel u else none
    | none =>
      match t with
      | var _ => some fuel
      | lam b => walk n fuel b
      | app f a => (walk n fuel f).bind (fun r => walk n r a)

def longer (t : Term) := (walk 500 4096 t).isSome

theorem walk_sound {n m t r} (h : walk n m t = some r) : N t := by
  induction n generalizing m t r with
  | zero => simp [walk] at h
  | succ n ih =>
    cases m with
    | zero => simp [walk] at h
    | succ m =>
      simp only [walk] at h
      split at h
      · rename_i u e
        split at h
        · exact N.head e (ih h)
        · cases h
      · rename_i e
        split at h
        · exact N.var _
        · exact N.lam (ih h)
        · rename_i f a
          cases hf : walk n m f with
          | none => simp [hf] at h
          | some x =>
            simp only [hf, Option.bind_some] at h
            exact N.ne (neutral_of_hs_none f a e) (ih hf) (ih h)
end Scan
