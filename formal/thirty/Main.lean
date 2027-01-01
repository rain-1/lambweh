import Return
namespace Thirty
open Church.Beta Church.Beta.T
local infixl:70 " ⬝ " => T.app

theorem rounds (n s : Nat) (hs : s ≤ 4*n) (hn : 2 ≤ n) (en : n%2=0) (k : Nat) :
    ∃ z, Red (iter L (2*(k+1)) (C n)) (C z) ∧ z%2 = 0 ∧ 6 ≤ z ∧
      6 * it A s k + 6 ≤ z := by
  induction k with
  | zero =>
    obtain ⟨z,h,e,b,_⟩ := twice hn en
    exact ⟨z,h,e,by omega,by rw [it]; omega⟩
  | succ k ih =>
    obtain ⟨y,h,e,l,b⟩ := ih
    obtain ⟨z,g,f,c,p⟩ := twice (by omega) e
    rw [show 2*(k+1+1)=2*(k+1)+1+1 by omega,iter,iter,it]
    exact ⟨z,(Red.right L (.right L h)).trans g,f,by omega,p _ (by omega)⟩

theorem finish {n z : Nat} (hn : 2 ≤ n) (en : n%2=0) (hz : 2 ≤ z) (ez : z%2=0) :
    ∃ w, Red (chain n (C z) (n-1)) (lam w) ∧ Rigid w ∧ z ≤ bits (lam w) := by
  by_cases small : n = 2
  · subst n
    exact readout (by decide) (by decide) (pack 2 1 z)
  have hn' : 2 ≤ n := by omega
  obtain ⟨c,e,s,_,w,_⟩ := many (i:=1) (a:=z) hn' (fun j _ => works hn' en _ j)
    (base n 2) (by decide) hz ez
  have init : Track n 2 z (C z) 2 :=
    ⟨c,by omega,by omega,e,w.pre (C_iter z (X n 1) (X n 2))⟩
  obtain ⟨a,p,_,_,r⟩ := track hn' en 2 z (by decide) init (n-1) (by omega)
  have hi : phase 2 (n-1) > 0 := by
    unfold phase
    repeat' first | omega | split
  obtain ⟨v,h,l,b⟩ := readout (by omega) hi r
  exact ⟨_,h,l,by omega⟩

/-- A directed reduction to a closed, one-binder full normal form.
The cost excludes the free Church input. -/
theorem extended (n s : Nat) (hs : s ≤ 4*n) (hn : 2 ≤ n) (en : n%2 = 0) :
    Closed P ∧ bits P = 30 ∧
    encode P = "010001100110100000010111010110".toList.map (· == '1') ∧
    ∃ w, Red (P ⬝ C n) (lam w) ∧ Closed (lam w) ∧ Normal (lam w) ∧
      (∀ y, w ≠ lam y) ∧ 6 * it A s (n/2-1) + 6 ≤ bits (lam w) := by
  obtain ⟨z,h,e,l,b⟩ := rounds n s hs hn en (n/2-1)
  rw [show 2*(n/2-1+1) = n by omega] at h
  obtain ⟨w,r,⟨a,c,d⟩,s⟩ := finish hn en (by omega) e
  exact ⟨literal.1,literal.2.1,literal.2.2,w,
    (launch n (by omega)).trans ((inside h _ _).trans r),c,a,d,by omega⟩

theorem general (n s : Nat) (hs : s ≤ 2*n) (hn : 2 ≤ n) (en : n%2 = 0) :
    Closed P ∧ bits P = 30 ∧
    encode P = "010001100110100000010111010110".toList.map (· == '1') ∧
    ∃ w, Red (P ⬝ C n) (lam w) ∧ Closed (lam w) ∧ Normal (lam w) ∧
      (∀ y, w ≠ lam y) ∧ 6 * it A s (n/2-1) + 6 ≤ bits (lam w) := by
  exact extended n s (by omega) hn en

theorem thirty (n : Nat) (hn : 2 ≤ n) (en : n%2 = 0) :
    Closed P ∧ bits P = 30 ∧
    encode P = "010001100110100000010111010110".toList.map (· == '1') ∧
    ∃ w, Red (P ⬝ C n) (lam w) ∧ Closed (lam w) ∧ Normal (lam w) ∧
      (∀ y, w ≠ lam y) ∧ 6 * it A n (n/2-1) + 6 ≤ bits (lam w) := by
  exact general n n (by omega) hn en

/-- At every cutoff the previous even input suffices. -/
theorem record (N : Nat) (hN : 2 ≤ N) :
    ∃ n w, n ≤ N ∧ N ≤ n+1 ∧ Red (P ⬝ C n) w ∧ Closed w ∧ Normal w ∧
      6 * it A N (N/2-1) + 6 ≤ bits w := by
  let n := 2*(N/2)
  obtain ⟨_,_,_,w,r,c,f,_,b⟩ := general n N (by omega) (by omega) (by omega)
  rw [show n/2=N/2 by omega] at b
  exact ⟨n,_,by omega,by omega,r,c,f,b⟩

#print axioms Thirty.extended
#print axioms Thirty.thirty
#print axioms Thirty.general
#print axioms Thirty.record
