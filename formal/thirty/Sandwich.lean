import EvenUpper
import Unique
import Parity

/-! The two bounds hold for the same normal form. All positive even
inputs, including two and four, are covered without a finite search. -/
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app

theorem zero : Red (P ⬝ C 0) (lam (var 0)) := by
  have p : Red P (B ⬝ L) := Red.beta _ _
  exact ((p.left _).trans ((Bact _ _).trans ((first 0).left L))).trans (C_one_arg 0 L)

/-- Each bound refers to the same full, normal-order result. -/
theorem evenBounds (n : Nat) (hn : 2 ≤ n) (en : n%2=0) :
    Closed P ∧ bits P = 30 ∧
    encode P = "010001100110100000010111010110".toList.map (· == '1') ∧
    ∃ w, Standard.Eval (P ⬝ C n) (lam w) ∧ Red (P ⬝ C n) (lam w) ∧
      Closed (lam w) ∧ Normal (lam w) ∧ (∀ y, w ≠ lam y) ∧
      (∀ t, Red (P ⬝ C n) t → Normal t → t = lam w) ∧
      (∀ v, v ≤ 4*n → 6 * it A v (n/2-1) + 6 ≤ bits (lam w)) ∧
      bits (lam w) < it A (n+5) (n/2) ∧
      it A (n+5) (n/2) < it A n (n/2+1) ∧
      it A n (n/2+1) < it A n (n/2+2) := by
  obtain ⟨w,r,c,f,q,b⟩ := Upper.upper hn en
  refine ⟨literal.1,literal.2.1,literal.2.2,w,Standard.evaluate r f,r,c,f,q,
    fun _ s g => Standard.same s g r f,?_,b,Upper.belowNext hn _,?_⟩
  · intro v hv
    obtain ⟨_,_,_,y,s,_,g,_,l⟩ := extended n v hv hn en
    rwa [Standard.same s g r f] at l
  · have l := Odd.climbs A Upper.diagonalGrows (by omega : 0 < n) (n/2+1)
    exact Upper.diagonalGrows _ (by omega)

/-- The shifted upper bound includes zero, whose answer costs four bits. -/
theorem evenUpper (n : Nat) (en : n%2=0) :
    ∃ w, Standard.Eval (P ⬝ C n) w ∧ Closed w ∧ Normal w ∧
      bits w < it A (n+5) (n/2) := by
  by_cases h : n=0
  · subst n
    exact ⟨_,Standard.evaluate zero trivial,by simp [Closed,Scoped],trivial,
      by change 4 < 5; decide⟩
  obtain ⟨w,r,c,f,_,b⟩ := Upper.upper (by omega) en
  exact ⟨_,Standard.evaluate r f,c,f,b⟩

theorem paperUpper (n : Nat) (hn : 2 ≤ n) (en : n%2=0) {w : T}
    (r : Red (P ⬝ C n) w) (f : Normal w) : bits w < it A n (n/2+2) := by
  obtain ⟨_,_,_,_,_,_,_,_,_,uniq,_,a,b,c⟩ := evenBounds n hn en
  rw [uniq w r f]
  exact Nat.lt_trans a (Nat.lt_trans b c)

/-- Totality includes the exceptional odd arguments and the empty iterator. -/
theorem total (n : Nat) : ∃ w, Red (P ⬝ C n) w ∧ Standard.Eval (P ⬝ C n) w ∧
    Closed w ∧ Normal w := by
  suffices g : ∃ w, Red (P ⬝ C n) w ∧ Closed w ∧ Normal w by
    obtain ⟨w,r,c,f⟩ := g
    exact ⟨w,r,Standard.evaluate r f,c,f⟩
  by_cases en : n%2=0
  · by_cases h : n=0
    · subst n
      exact ⟨_,zero,by simp [Closed,Scoped],trivial⟩
    obtain ⟨_,r,c,f,_⟩ := Upper.upper (by omega) en
    exact ⟨_,r,c,f⟩
  by_cases small : n<5
  · rcases (show n=1 ∨ n=3 by omega) with rfl|rfl
    · exact ⟨_,Odd.one⟩
    obtain ⟨_,r,c,f,_⟩ := Odd.three
    exact ⟨_,r,c,f⟩
  obtain ⟨_,_,_,r,c,f,_⟩ := Odd.numerical (u:=n) (by omega) (by omega)
  exact ⟨_,r,c,f⟩

/-- Two more input units buy the entire next diagonal. -/
theorem consecutive (n : Nat) (hn : 2 ≤ n) (en : n%2=0)
    {w v : T} (rw' : Red (P ⬝ C n) w) (fw : Normal w)
    (rv : Red (P ⬝ C (n+2)) v) (fv : Normal v) : 6 * bits w < bits v := by
  obtain ⟨_,s,_,f,_,hi⟩ := Upper.upper hn en
  obtain ⟨_,_,_,_,r,_,g,_,lo⟩ := general (n+2) (n+5) (by omega) (by omega) (by omega)
  rw [Standard.same s f rw' fw] at hi
  rw [Standard.same r g rv fv,show (n+2)/2-1=n/2 by omega] at lo
  omega

#print axioms Thirty.evenUpper
#print axioms Thirty.evenBounds
#print axioms Thirty.paperUpper
#print axioms Thirty.total
#print axioms Thirty.consecutive
