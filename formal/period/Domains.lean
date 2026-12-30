import MultipleSix
import OddOrbit

/-! Exact numerical domains, including the two original source terms.
    A miss includes existence of a full normal form. No comparison to
    programs in the separate finite census is assumed here. -/
namespace Period.Credit
open Square BLC BLC.Term Reversal
local infixl:70 " ◇ " => Term.app

private theorem score {t : Term} {z : Nat} (a : Red t (C z)) :
    (∃ v, Red t v ∧ Normal v) ∧ ∀ k, Red t (C k) ↔ k = z := by
  obtain ⟨_,h,l⟩ := Feedback.numeral a
  refine ⟨⟨_,a,h⟩,fun k => ⟨fun b => ?_,by rintro rfl; exact a⟩⟩
  obtain ⟨_,g,m⟩ := Feedback.numeral b
  rw [Conv.unique b a g h] at m
  omega

private theorem elsewhere {n : Nat} (h : n ≠ 3) (g : n%6 ≠ 0) :
    Miss (prog ◇ C n) ∧ Miss (swapped ◇ C n) := by
  by_cases a : n = 1
  · subst n; exact oneBoth
  by_cases b : n = 2
  · subst n; exact twoBoth
  by_cases c : n%2 = 1
  · exact oddMiss (by omega) c
  exact evenMiss ⟨by omega,by omega,by omega⟩

/-- Both normalize everywhere. J scores exactly at three and the
    multiples of six. The only score of S is zero at input zero. -/
theorem domains (n : Nat) :
    (∃ v, Red (prog ◇ C n) v ∧ Normal v) ∧
    (∃ v, Red (swapped ◇ C n) v ∧ Normal v) ∧
    ((∃ z, Red (prog ◇ C n) (C z)) ↔ n = 3 ∨ n%6 = 0) ∧
    (∀ z, Red (swapped ◇ C n) (C z) ↔ n = 0 ∧ z = 0) := by
  by_cases e : n = 0
  · subst n
    exact ⟨(score zeroBoth.1).1,(score zeroBoth.2).1,
      ⟨fun _ => .inr rfl,fun _ => ⟨0,zeroBoth.1⟩⟩,fun z => by rw [(score zeroBoth.2).2]; simp⟩
  by_cases hit : n = 3 ∨ n%6 = 0
  · have hits : (∃ z, Red (prog ◇ C n) (C z)) ∧ Miss (swapped ◇ C n) := by
      rcases hit with rfl|g
      · exact three
      have hn : Reversal.Big n := ⟨by omega,g⟩
      obtain ⟨z,_,_,a⟩ := Reversal.witness hn
      exact ⟨⟨z,a.1⟩,sixSwap hn⟩
    obtain ⟨⟨z,r⟩,w,s⟩ := hits
    exact ⟨(score r).1,w,⟨fun _ => hit,fun _ => ⟨z,r⟩⟩,fun z => by simp [e,s z]⟩
  obtain ⟨⟨v,j⟩,w,s⟩ := elsewhere (n:=n) (by omega) (by omega)
  exact ⟨v,w,⟨by rintro ⟨z,r⟩; exact False.elim (j z r),fun a => False.elim (hit a)⟩,
    fun z => by simp [e,s z]⟩

/-- Through any cutoff from three onward, one numerical result of J
    strictly exceeds every numerical result of S. Below three they tie. -/
theorem beatsSwap (N : Nat) :
    (∃ n z, n ≤ N ∧ Red (prog ◇ C n) (C z) ∧
      ∀ m y, m ≤ N → Red (swapped ◇ C m) (C y) → y < z) ↔ 3 ≤ N := by
  constructor
  · rintro ⟨n,z,le,r,win⟩
    have := (domains n).2.2.1.mp ⟨z,r⟩
    by_cases h : n = 0
    · subst n
      have := (score zeroBoth.1).2 z |>.mp r
      have := win 0 0 (by omega) zeroBoth.2
      omega
    omega
  · intro hn
    obtain ⟨z,h,r⟩ := Odd.back (n:=3) ⟨by decide,by decide⟩
    refine ⟨3,z,hn,(init 3).trans r,?_⟩
    intro m y _ s
    have := ((domains m).2.2.2 y).mp s
    have := h.1
    omega

#print axioms domains
#print axioms beatsSwap
end Period.Credit
