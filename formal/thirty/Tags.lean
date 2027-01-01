import Core
namespace Thirty
set_option maxHeartbeats 2000000
def E (j : Nat) : Bool := decide (0 < j ∧ j%2 = 0)
def D (i j : Nat) : Nat :=
  if i = 0 then j else if i = 1 then 0 else
  if i%4 = 0 then i-1 else if i%4 = 2 then 1 else if E j then 2 else 0
def d (i j : Nat) : Nat :=
  if i = 0 then j else if i = 1 then D j 0 else
  if i%4 = 0 then (if E j then 1 else i-1) else
  if i%4 = 1 then (if E j then 0 else 2) else
  if i%4 = 2 then (if E j then (if i=2 then 0 else i-1) else 1) else
  if E j then 2 else 0

theorem recur (i j : Nat) (hi : 1 ≤ i) : d (i+1) j = D (d i j) i := by
  generalize he : d i j = t
  simp only [d,D,E,decide_eq_true_eq] at he ⊢
  repeat' first | omega | split at he | split

theorem bounded (i j : Nat) (hi : i > 0) : d i j < max i j := by
  simp only [d,D,E,decide_eq_true_eq]
  repeat' first | omega | split

theorem pair (i j : Nat) : d i (d i j) = D i j := by
  generalize he : d i j = t
  simp only [d,D,E,decide_eq_true_eq] at he ⊢
  repeat' first | omega | split at he | split

theorem stable (i j : Nat) : D i (D i j) = D i j := by
  simp only [D,E,decide_eq_true_eq]
  repeat' first | omega | split

theorem window (i j : Nat) (hi : 6 ≤ i) :
    ∃ k, i-5 ≤ k ∧ k+2 ≤ i ∧ d k j = 0 := by
  by_cases e : E j = true
  · have h : ∃ k, i-5 ≤ k ∧ k+2 ≤ i ∧ (k%4 = 1 ∨ k = 2) := by
      by_cases a : (i-5)%4 = 1
      · exact ⟨i-5, by omega⟩
      by_cases b : (i-4)%4 = 1
      · exact ⟨i-4, by omega⟩
      by_cases c : (i-3)%4 = 1
      · exact ⟨i-3, by omega⟩
      exact ⟨i-2, by omega⟩
    obtain ⟨k,a,b,c⟩ := h
    by_cases q : k = 1
    · exact ⟨2, by omega, by omega, by simp [d,e]⟩
    exact ⟨k,a,b,by simp [d,e]; repeat' first | omega | split⟩
  · have h : ∃ k, i-5 ≤ k ∧ k+2 ≤ i ∧ k%4 = 3 := by
      by_cases a : (i-5)%4 = 3
      · exact ⟨i-5, by omega⟩
      by_cases b : (i-4)%4 = 3
      · exact ⟨i-4, by omega⟩
      by_cases c : (i-3)%4 = 3
      · exact ⟨i-3, by omega⟩
      exact ⟨i-2, by omega⟩
    obtain ⟨k,a,b,c⟩ := h
    exact ⟨k,a,b,by simp [d,e,c]; repeat' first | omega | split⟩
