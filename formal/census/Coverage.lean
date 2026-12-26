import Longer

/-! No assumption that the generator or the supplied certificate index is complete. -/
namespace Scan
open BLC BLC.Term

def shape (m : Nat) : Term → Prop
  | var _ => m = 0
  | lam _ => m < 2
  | app f _ => shape (min m 1) f

theorem any_shape (t : Term) : shape 0 t := by
  induction t <;> simp_all [shape]

theorem head_shape {t u : Term} (e : hs t = some u) (m : Nat) : shape m t := by
  induction t generalizing m u with
  | var => cases e
  | lam => cases e
  | app f a ih _ =>
    rw [shape]
    cases f with
    | var => cases e
    | lam => simp [shape]; omega
    | app f a =>
      simp only [hs, Option.map_eq_some_iff] at e
      exact ih e.choose_spec.1 _

theorem unshrunk {f a} (e : shrink (app f a) = none) :
    shrinks f a = false ∧ shrink f = none ∧ shrink a = none := by
  simp only [shrink] at e
  split at e
  · rename_i c
    split at e
    · cases e
    · rename_i nl
      cases f with
      | lam b => exact absurd rfl (nl b)
      | var => cases c
      | app => cases c
  · rename_i c
    split at e
    · cases e
    · rename_i hf
      exact ⟨by simpa using c, hf, Option.map_eq_none_iff.mp e⟩

def keeps (k : α → Bool → Bool) := ∀ t z, k t z = true → z = true

theorem folds (k : Nat → Bool → Bool) (p : keeps k) (ns : List Nat) (z : Bool)
    (h : ns.foldl (fun x n => k n x) z = true) :
    z = true ∧ ∀ n ∈ ns, k n true = true := by
  induction ns generalizing z with
  | nil => exact ⟨h, by simp⟩
  | cons n ns ih =>
    obtain ⟨h1,h2⟩ := ih _ h
    obtain rfl := p _ _ h1
    exact ⟨rfl, by simpa [h1] using h2⟩

theorem complete (g : Nat) (n d m : Nat) (k : Term → Bool → Bool) (z : Bool)
    (hk : keeps k) (h : visit g n d m k z = true) :
    z = true ∧ ∀ t, size t = n → n < g → fvb t ≤ d → shape m t →
      shrink t = none → k t true = true := by
  induction g generalizing n d m k z with
  | zero => exact ⟨h, fun _ _ h => by omega⟩
  | succ g ih =>
    let args (i : Nat) (f : Term) := visit g (n-4-i) d 0
      (fun a z => if shrinks f a then z else k (app f a) z)
    have ak (i : Nat) (f : Term) : keeps (fun a z => if shrinks f a then z else k (app f a) z) := by
      intro a z
      dsimp only
      split
      · exact id
      · exact hk _ _
    have af (i : Nat) : keeps (args i) :=
      fun f z h => (ih _ _ _ _ z (ak i f) h).1
    let ops (i : Nat) := visit g (i+2) d (min m 1) (args i)
    have ao : keeps ops := fun i z h => (ih _ _ _ _ z (af i) h).1
    let v := if m == 0 && 2 ≤ n && n - 2 < d then k (var (n-2)) z else z
    let l := if m < 2 && 4 ≤ n then visit g (n-2) (d+1) 0 (fun b => k (lam b)) v else v
    rw [visit] at h
    obtain ⟨hl,ha⟩ := folds ops ao (List.range (n-5)) l h
    have kl : keeps (fun b => k (lam b)) := fun b => hk _
    have hv : v = true := by
      unfold l at hl
      split at hl
      · exact (ih _ _ _ _ _ kl hl).1
      · exact hl
    have hz : z = true := by
      unfold v at hv
      split at hv
      · exact hk _ _ hv
      · exact hv
    refine ⟨hz, ?_⟩
    intro t hn hg hd hm he
    cases t with
    | var i =>
      simp only [size, fvb, shape] at hn hd hm
      subst n m z
      simpa [v, show i < d by omega] using hv
    | lam b =>
      have := two_le_size b
      simp only [size, fvb, shape] at hn hd hm
      have le : 4 ≤ n := by omega
      simp only [l, hm, le, decide_true, Bool.and_self, ite_true] at hl
      exact (ih _ _ _ _ _ kl hl).2 b (by omega) (by omega) (by omega)
        (any_shape _) (by simpa [shrink] using he)
    | app f a =>
      have := two_le_size f
      have := two_le_size a
      simp only [size, fvb, shape] at hn hd hm
      obtain ⟨hsf,hf,ha'⟩ := unshrunk he
      let i := size f - 2
      have h1 := ha i (List.mem_range.mpr (by unfold i; omega))
      have h2 := (ih _ _ _ _ _ (af i) h1).2 f (by unfold i; omega)
        (by unfold i; omega) (by omega) hm hf
      have h3 := (ih _ _ _ _ _ (ak i f) h2).2 a (by unfold i; omega)
        (by unfold i; omega) (by omega) (any_shape _) ha'
      simpa [hsf] using h3
end Scan

namespace Scan
open BLC BLC.Term

theorem quick_sound {n t} (h : quick n t = true) : N t := by
  induction n generalizing t with
  | zero => cases h
  | succ n ih =>
    simp only [quick] at h
    split at h
    · rename_i u e
      rw [Bool.and_eq_true] at h
      exact N.head e (ih h.2)
    · rename_i e
      split at h
      · exact N.var _
      · exact N.lam (ih h)
      · rename_i f a
        rw [Bool.and_eq_true] at h
        obtain ⟨h1,h2⟩ := h
        exact N.ne (neutral_of_hs_none f a e) (ih h1) (ih h2)

abbrev Judged (t : Term) := { b : Bool // (b = true ↔ N t) }
abbrev Oracle := (t : Term) → Option (Judged t)

def transport {t u : Term} (e : N t ↔ N u) (p : Judged u) : Judged t :=
  ⟨p.val, p.property.trans e.symm⟩

theorem lam_iff (t) : N (lam t) ↔ N t := by
  refine ⟨?_, .lam⟩
  intro h
  cases h with
  | lam h => exact h
  | head e => cases e

theorem rigid_iff (f a) (e : hs (app f a) = none) : N (app f a) ↔ N f ∧ N a := by
  refine ⟨?_, fun h => N.ne (neutral_of_hs_none f a e) h.1 h.2⟩
  intro h
  cases h with
  | ne _ p q => exact ⟨p,q⟩
  | head he => rw [e] at he; cases he

def judge (q : Nat → Oracle) : Nat → Oracle
  | 0, _ => none
  | g+1, t =>
    match e : shrink t with
    | some u =>
      let equiv : N t ↔ N u := by
        rw [← wn_iff_N, ← wn_iff_N]
        exact WN.beta_iff (shrink_spec _ _ e).1
      (judge q g u).map (transport equiv)
    | none =>
      match t with
      | var _ => some ⟨true, iff_of_true rfl (.var _)⟩
      | lam b => (judge q g b).map (transport (lam_iff b))
      | app f a =>
        match h : hs (app f a) with
        | some _ => q (size (app f a)) (app f a)
        | none => do
          let p ← judge q g f
          let r ← judge q g a
          return ⟨p.val && r.val, by rw [Bool.and_eq_true, p.property, r.property, rigid_iff _ _ h]⟩

def answer (q : Nat → Oracle) (t : Term) : Option Bool := (judge q (size t) t).map Subtype.val

theorem sound (q : Nat → Oracle) {t b} (h : answer q t = some b) : b = true ↔ WN t := by
  obtain ⟨j,_,rfl⟩ := Option.map_eq_some_iff.mp h
  exact j.property.trans (wn_iff_N t).symm

def covered (q : Oracle) (exc : Term) (bound n : Nat) : Bool :=
  visit (n+1) n ((bound-n)/2) 2
    (fun t z => z && (decide (t = exc) || (q t).isSome)) true

theorem census (q : Nat → Oracle) (exc : Term) (bound : Nat) (hexc : size exc = bound)
    (checks : ∀ n ≤ bound, covered (q n) exc bound n = true) (t : Term)
    (hb : size t + 2 * fvb t ≤ bound) (ne : t ≠ exc) : (answer q t).isSome := by
  suffices ∀ g t, size t ≤ g → size t + 2 * fvb t ≤ bound → t ≠ exc →
      (judge q g t).isSome by
    simpa [answer] using this (size t) t (Nat.le_refl _) hb ne
  intro g
  induction g with
  | zero => intro t; have := two_le_size t; omega
  | succ g ih =>
    intro t hg hB hne
    rw [judge]
    split
    · rename_i u e
      obtain ⟨_,hsz,hf⟩ := shrink_spec _ _ e
      simp only [Option.isSome_map]
      exact ih u (by omega) (by omega) (by intro h; subst u; omega)
    · rename_i e
      split
      · rfl
      · rename_i b _
        simp only [size, fvb] at hB hg
        simp only [Option.isSome_map]
        exact ih b (by omega) (by omega) (by intro h; subst b; omega)
      · rename_i f a _
        split
        · rename_i u hu
          have ok := checks (size (app f a)) (by omega)
          unfold covered at ok
          have p := (complete _ _ _ _ _ _ (by
            intro t z h; exact (by simpa only [Bool.and_eq_true] using h : z = true ∧ _).1) ok).2
            (app f a) rfl (by omega) (by omega) (head_shape hu 2) e
          simpa [hne] using p
        · have := two_le_size f
          have := two_le_size a
          simp only [size, fvb] at hB hg
          have left := ih f (by omega) (by omega) (by intro h; subst f; omega)
          have right := ih a (by omega) (by omega) (by intro h; subst a; omega)
          obtain ⟨x,hx⟩ := Option.isSome_iff_exists.mp left
          obtain ⟨y,hy⟩ := Option.isSome_iff_exists.mp right
          simp [hx,hy]
end Scan
