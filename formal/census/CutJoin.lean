import CutCore
namespace Scan.Cut
open Limb.Trap

abbrev Known := Std.HashSet Word
def Safe (f : Nat → Rel) (s : Known) := ∀ w ∈ s, Good f w

def split0 : Word → Option (Word × Word)
  | [] => none
  | i::w => if i = 0 then some ([],w) else
    (split0 w).map fun (a,b) => (i::a,b)

theorem splitSound (h : split0 w = some (l,r)) : w = l ++ 0 :: r := by
  induction w generalizing l with
  | nil => simp [split0] at h
  | cons i w ih =>
    rw [split0] at h
    split at h
    · simp at h
      obtain ⟨hl,hr⟩ := h; subst_vars; rfl
    · obtain ⟨⟨a,b⟩,e,g⟩ := Option.map_eq_some_iff.mp h
      cases g
      simp [ih e]

def join (s : Known) (u v : Word) : Option Word :=
  match split0 u, split0 v with
  | some (l,a), some (b,r) =>
    if a ++ b ∈ s then some (l ++ 0 :: r) else none
  | _, _ => some (u ++ v)

theorem joined (e : f 0 = bar) (ok : Safe f s) (h : join s u v = some w)
    (q : run f (u ++ v) z x) : run f w z x := by
  unfold join at h
  split at h
  · rename_i l a b r e1 e2
    split at h
    · rename_i g
      cases h
      rw [splitSound e1, splitSound e2,List.append_assoc,List.cons_append,← List.append_assoc a b] at q
      obtain ⟨t,p,k⟩ := (splitRun _ _ _ _ _).mp q
      obtain ⟨t',m,n⟩ := p
      obtain ⟨y,d,o⟩ := (splitRun _ _ _ _ _).mp m
      obtain ⟨v,j,bh⟩ := d
      rw [e] at n bh
      exact (splitRun _ _ _ _ _).mpr ⟨_,⟨v,j,by
        rw [e]
        exact fun av => n (ok _ g y t' (bh av) o)⟩,k⟩
    · contradiction
  · cases h; exact q

def triple (p : Bool) (s : Known) (u v : Word) : Option Word :=
  let (a,b) := if p then (u,v) else (v,u)
  (join s a v).bind fun l => join s l b

theorem tripleRun (e : f 0 = bar) (ok : Safe f s)
    (g : triple p s u v = some w) (a : Represents (run f (order p u v)) t) :
    Represents (run f w) t := by
  have aux {x y : Word} (h : (join s x v).bind (fun l => join s l y) = some w)
      (b : Represents (run f (x ++ v ++ y)) t) : Represents (run f w) t := by
    obtain ⟨_,p1,p2⟩ := Option.bind_eq_some_iff.mp h
    intro z
    obtain ⟨u,d,k⟩ := b z
    obtain ⟨r,h1,h2⟩ := (splitRun _ _ _ _ _).mp k
    exact ⟨u,d,joined e ok p2 ((splitRun _ _ _ _ _).mpr ⟨r,h1,joined e ok p1 h2⟩)⟩
  cases p
  · exact aux (x := v) (y := u) g a
  · exact aux (x := u) (y := v) g a

def done (s : Known) (u : Word) : Bool :=
  match split0 u with
  | none => s.contains u
  | some (l,r) => s.contains l && s.contains r

theorem doneSound (e : f 0 = bar) (ok : Safe f s) (h : done s u) : Good f u := by
  unfold done at h
  split at h
  · exact ok u (by simpa using h)
  · rename_i l r eq
    simp at h
    rw [splitSound eq]
    intro z x n a
    obtain ⟨y,d,o⟩ := (splitRun _ _ _ _ _).mp a
    obtain ⟨v,j,bh⟩ := d
    rw [e] at bh
    exact ok _ h.1 y x (bh (ok _ h.2 z v n j)) o
end Scan.Cut
