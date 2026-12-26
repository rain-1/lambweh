import Binary
import Inverse

/-! Extend a certified search by one bit, reusing every old core. -/
namespace Scan.Next
open BLC BLC.Term

def cost (t : Term) := size t + 2 * fvb t
def key (t : Term) := enc (close (fvb t) t)

theorem close_size (n : Nat) (t : Term) : size (close n t) = size t + 2*n := by
  induction n with
  | zero => simp [close]
  | succ n ih => simp only [close,size,ih]; omega

theorem key_length (t : Term) : (key t).length = cost t := by
  rw [key,enc_size,close_size,cost]

theorem close_lam (n : Nat) (t : Term) : close n (lam t) = close (n+1) t := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg lam ih

def adds (bad : List String) (q : Oracle) (n : Nat) : Bool :=
  if n % 2 = 0 then true else
    visit (n+1) n ((45-n)/2) 2
      (fun t z => z && (decide (n + 2 * fvb t < 45) ||
        (q t).isSome || bad.contains (key t))) true

def checked45 (bad : List String) (n : Nat) (text : String) : Bool :=
  match loadDB text with
  | none => false
  | some db => adds bad (resolve db) n

def combine (old fresh : Nat → Oracle) (n : Nat) : Oracle := fun t =>
  if cost t < 45 then old n t else fresh n t

theorem old_core (s : Nat → String) (ok : ∀ n ≤ 44, checked n (s n))
    {t u : Term} (hc : cost t < 45) (no : t ≠ mystery)
    (e : shrink t = none) (hu : hs t = some u) : (portfolio s (size t) t).isSome := by
  unfold cost at hc
  have h := ok (size t) (by omega)
  unfold checked at h
  unfold portfolio
  cases hd : loadDB (s (size t)) with
  | none => simp [hd] at h
  | some db =>
    rw [hd] at h
    change covered (resolve db) mystery 44 (size t) = true at h
    unfold covered at h
    have p := (complete _ _ _ _ _ _ (by
      intro t z h; exact (by simpa only [Bool.and_eq_true] using h : z = true ∧ _).1) h).2
      t rfl (by omega) (by omega) (head_shape hu 2) e
    simpa [no] using p

theorem fresh_core (bad : List String) (s : Nat → String)
    (ok : ∀ n ≤ 45, ∃ xs : List String, (∀ x ∈ xs, x ∈ bad) ∧ checked45 xs n (s n))
    {t u : Term} (hc : cost t = 45) (no : key t ∉ bad)
    (e : shrink t = none) (hu : hs t = some u) : (portfolio s (size t) t).isSome := by
  unfold cost at hc
  obtain ⟨xs,sub,h⟩ := ok (size t) (by omega)
  have nx : key t ∉ xs := fun hx => no (sub _ hx)
  unfold checked45 at h
  unfold portfolio
  cases hd : loadDB (s (size t)) with
  | none => simp [hd] at h
  | some db =>
    rw [hd] at h
    change adds xs (resolve db) (size t) = true at h
    rw [adds, ite_eq_right (by omega)] at h
    have p := (complete _ _ _ _ _ _ (by
      intro t z h; exact (by simpa only [Bool.and_eq_true] using h : z = true ∧ _).1) h).2
      t rfl (by omega) (by omega) (head_shape hu 2) e
    simpa [hc,nx] using p

def Good (bad : List String) (t : Term) := t ≠ mystery ∧ key t ∉ bad

theorem below {bad : List String} (width : ∀ x ∈ bad, String.length x = 45)
    {t : Term} (h : cost t < 45) (ne : t ≠ mystery) : Good bad t := by
  refine ⟨ne, fun hm => ?_⟩
  have := width _ hm
  rw [key_length] at this
  omega

theorem step45 {bad : List String} (width : ∀ x ∈ bad, String.length x = 45)
    {q : Nat → Oracle}
    (cores : ∀ t u, cost t ≤ 45 → Good bad t → shrink t = none → hs t = some u →
      (q (size t) t).isSome)
    (g : Nat) (t : Term) (hg : size t ≤ g) (hc : cost t ≤ 45) (ok : Good bad t) :
    (judge q g t).isSome := by
  induction g generalizing t with
  | zero => have := two_le_size t; omega
  | succ g ih =>
    rw [judge]
    unfold cost at hc
    split
    · rename_i u e
      obtain ⟨beta,hsz,hf⟩ := shrink_spec _ _ e
      have low : cost u < 45 := by unfold cost; omega
      simp only [Option.isSome_map]
      apply ih u (by omega) (by omega) (below width low ?_)
      intro h; subst u
      have := Inverse.minimum beta
      omega
    · rename_i e
      split
      · rfl
      · rename_i b _
        simp only [size, fvb] at hc hg
        simp only [Option.isSome_map]
        apply ih b (by omega) (by unfold cost; omega)
        have ne : b ≠ mystery := by intro h; subst b; have := input.1; omega
        cases hk : fvb b with
        | zero => exact below width (by unfold cost; omega) ne
        | succ k =>
          have he : key (lam b) = key b := by simp [key,fvb,hk,close_lam]
          exact ⟨ne, he ▸ ok.2⟩
      · rename_i f a _
        split
        · exact cores _ _ hc ok e (by assumption)
        · have := two_le_size f
          have := two_le_size a
          simp only [size, fvb] at hc hg
          have lf : cost f < 45 := by unfold cost; omega
          have la : cost a < 45 := by unfold cost; omega
          have hm := input.1
          have left := ih f (by omega) (by omega) (below width lf (by intro h; subst f; omega))
          have right := ih a (by omega) (by omega) (below width la (by intro h; subst a; omega))
          obtain ⟨x,hx⟩ := Option.isSome_iff_exists.mp left
          obtain ⟨y,hy⟩ := Option.isSome_iff_exists.mp right
          simp [hx,hy]

def classify (bad : List String) (old fresh : Nat → String) (bits : String) : Option Bool := do
  let t ← readClosed bits
  if size t ≤ 45 ∧ t ≠ mystery ∧ bits ∉ bad then
    answer (combine (portfolio old) (portfolio fresh)) t
  else none

theorem correct {bad old fresh s b} (h : classify bad old fresh s = some b) :
    ∃ t, enc t = s ∧ fvb t = 0 ∧ size t ≤ 45 ∧ t ≠ mystery ∧ s ∉ bad ∧
      (b = true ↔ WN t) := by
  cases e : readClosed s with
  | none => simp [classify,e] at h
  | some t =>
    obtain ⟨hc,he⟩ := exactInput e
    by_cases ok : size t ≤ 45 ∧ t ≠ mystery ∧ s ∉ bad
    · simp [classify,e,ok] at h
      exact ⟨_,he,hc,ok.1,ok.2.1,ok.2.2,sound _ h⟩
    · simp [classify,e,ok] at h

theorem all45 (bad : List String) (width : ∀ x ∈ bad, String.length x = 45)
    (old fresh : Nat → String)
    (prior : ∀ n ≤ 44, checked n (old n))
    (checks : ∀ n ≤ 45, ∃ xs : List String, (∀ x ∈ xs, x ∈ bad) ∧ checked45 xs n (fresh n))
    (t : Term) (hc : fvb t = 0) (hb : (enc t).length ≤ 45) :
    classify bad old fresh (enc t) = none ↔ t = mystery ∨ enc t ∈ bad := by
  rw [enc_size] at hb
  by_cases ok : t ≠ mystery ∧ enc t ∉ bad
  · have cores : ∀ v u, cost v ≤ 45 → Good bad v → shrink v = none → hs v = some u →
        (combine (portfolio old) (portfolio fresh) (size v) v).isSome := by
      intro v u h g e hu
      unfold combine
      split
      · exact old_core _ prior (by assumption) g.1 e hu
      · exact fresh_core bad _ checks (by omega) g.2 e hu
    have good : Good bad t := ⟨ok.1, by simpa [key,hc,close] using ok.2⟩
    have p := step45 width cores (size t) t (Nat.le_refl _) (by simp [cost,hc,hb]) good
    obtain ⟨x,hx⟩ := Option.isSome_iff_exists.mp p
    simp [classify,roundTrip hc,hb,ok.1,ok.2,answer,hx]
  · have h : t = mystery ∨ enc t ∈ bad := by
      by_cases e : t = mystery
      · exact .inl e
      · exact .inr (Classical.byContradiction (fun f => ok ⟨e,f⟩))
    simp [classify,roundTrip hc,hb,ok,h]

#print axioms correct
#print axioms all45
end Scan.Next
