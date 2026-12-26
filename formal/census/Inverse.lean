import FortyFour

/-! A lower bound for the size of *any* one-step beta predecessor of a given tree. -/
namespace Scan.Inverse
open BLC BLC.Term

def down (k : Nat) (u : Term) := ren (fun i => i - k) u

theorem undo (k : Nat) (a : Term) : down k (ren (fun i => i+k) a) = a := by
  simp only [down, ren_ren, Nat.add_sub_cancel]
  exact ren_fix' a

def guesses (k : Nat) (u : Term) : List Term :=
  down k u :: match u with
    | var _ => []
    | lam v => guesses (k+1) v
    | app f x => guesses k f ++ guesses k x

def saved (a : Term) (k : Nat) (u : Term) : Nat :=
  if u = ren (fun i => i+k) a then size u - (k+2) else 0

def gain (a : Term) (k : Nat) (u : Term) : Nat :=
  max (saved a k u) (match u with
    | var _ => 0
    | lam v => gain a (k+1) v
    | app f x => gain a k f + gain a k x)

theorem at_root (a : Term) (k : Nat) (u : Term) : saved a k u ≤ gain a k u := by
  rw [gain.eq_def]; exact Nat.le_max_left _ _

theorem bound (a b : Term) (k : Nat) :
    size (sub (atk a k) b) ≤ size b + gain a k (sub (atk a k) b) := by
  induction b generalizing k with
  | var i =>
    simp only [sub, atk_eq, size]
    split
    · simp [size]
    · split
      · subst i
        have h := at_root a k (ren (fun i => i+k) a)
        simp only [saved, ite_true] at h
        omega
      · rw [size]; omega
  | lam b ih =>
    change size (sub (atk a (k+1)) b) + 2 ≤ size b + 2 +
      gain a k (lam (sub (atk a (k+1)) b))
    rw [gain]
    have := ih (k+1)
    omega
  | app f x i j =>
    simp only [size,sub]
    rw [gain]
    have := i k
    have := j k
    omega

theorem absent {a : Term} (k : Nat) (u : Term) (h : a ∉ guesses k u) : gain a k u = 0 := by
  induction u generalizing k with
  | var i =>
    simp only [guesses, List.mem_cons, not_or] at h
    have ne : var i ≠ ren (fun i => i+k) a := by
      intro e; exact h.1 (by rw [e, undo])
    simp [gain,saved,ne]
  | lam b ih =>
    simp only [guesses, List.mem_cons, not_or] at h
    have ne : lam b ≠ ren (fun i => i+k) a := by
      intro e; exact h.1 (by rw [e, undo])
    simp [gain,saved,ne,ih _ h.2]
  | app f x i j =>
    simp only [guesses, List.mem_cons, List.mem_append, not_or] at h
    have ne : app f x ≠ ren (fun i => i+k) a := by
      intro e; exact h.1 (by rw [e, undo])
    simp [gain,saved,ne,i _ h.2.1,j _ h.2.2]

def rootOK (gap : Nat) (u : Term) :=
  (guesses 0 u).all (fun a => decide (gain a 0 u + gap ≤ size a + 4))

def check (gap : Nat) (u : Term) : Bool :=
  rootOK gap u && match u with
    | var _ => true
    | lam b => check gap b
    | app f x => check gap f && check gap x

theorem predecessor {gap : Nat} (small : gap ≤ 6) {t u : Term}
    (st : Beta t u) (h : check gap u) : size u + gap ≤ size t := by
  induction st with
  | root b a =>
    let u := inst b a
    rw [check.eq_def] at h
    rw [Bool.and_eq_true] at h
    have x : rootOK gap u := h.1
    have h1 : gain a 0 u + gap ≤ size a + 4 := by
      by_cases m : a ∈ guesses 0 u
      · exact of_decide_eq_true (List.all_eq_true.mp x _ m)
      · rw [absent _ _ m]; have := two_le_size a; omega
    have bnd : size u ≤ size b + gain a 0 u := bound a b 0
    change size u + gap ≤ size b + 2 + size a + 2
    omega
  | lam st ih =>
    simp only [check, Bool.and_eq_true] at h
    have := ih h.2
    simp only [size]; omega
  | fn st ih =>
    simp only [check, Bool.and_eq_true] at h
    have := ih h.2.1
    simp only [size]; omega
  | arg st ih =>
    simp only [check, Bool.and_eq_true] at h
    have := ih h.2.2
    simp only [size]; omega

set_option maxRecDepth 8192 in
set_option maxHeartbeats 1500000 in
theorem test : check 6 mystery = true := by decide +kernel

theorem minimum {t : Term} (h : Beta t mystery) : 50 ≤ size t := by
  have := predecessor (by decide : 6 ≤ 6) h test
  rw [input.1] at this
  exact this


theorem sharp : ∃ t, size t = 50 ∧ Beta t mystery := by
  refine ⟨app (lam (var 0)) mystery, by decide +kernel, ?_⟩
  exact Beta.root (var 0) mystery

#print axioms minimum
#print axioms sharp
end Scan.Inverse
