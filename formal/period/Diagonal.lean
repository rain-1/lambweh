import Bounds
import Readout

/-!
A Church constructor that uses its first argument at two different levels.
The seed is any binary application tree on the second argument.
The only operational judgments used here are directed full beta reductions.
-/
namespace Period.Feedback
open Square BLC BLC.Term Bounds Growth
local infixl:70 " ◇ " => Term.app

inductive Tree where
  | leaf
  | join (l r : Tree)

def Tree.atTerm : Tree → Term → Term
  | .leaf, x => x
  | .join l r, x => l.atTerm x ◇ r.atTerm x

def Tree.leaves : Tree → Nat
  | .leaf => 1
  | .join l r => l.leaves + r.leaves

def Tree.eval : Tree → Nat → Nat
  | .leaf, n => n
  | .join l r, n => r.eval n ^ l.eval n

def Tree.strict : Tree → Bool
  | .leaf => false
  | .join l r => !l.strict || r.strict

def V (q : Tree) := lam (lam (var 0 ◇ var 1 ◇ q.atTerm (var 0) ◇ var 0))
def prog (q : Tree) (k : Nat) := lam (nest (var 0) (k+1) (var 0)) ◇ V q

theorem lengths (q : Tree) (k : Nat) :
    size (prog q k) = 25 + 4*q.leaves + 4*k := by
  have a : size (q.atTerm (var 0)) + 2 = 4*q.leaves := by
    induction q <;> simp only [Tree.atTerm, Tree.leaves, size] <;> omega
  unfold prog V
  simp only [size, nestBits]
  omega

def pair := Tree.join .leaf .leaf
theorem examples :
    Scan.enc (prog .leaf 0) = "01000110100000010101101101010" ∧
    Scan.enc (prog .leaf 1) = "010001100110100000010101101101010" ∧
    Scan.enc (prog pair 1) = "0100011001101000000101011011001101010" ∧
    fvb (prog .leaf 1) = 0 ∧ fvb (prog pair 1) = 0 := by decide +kernel

theorem share (q : Tree) (k : Nat) :
    Red (prog q k) (nest (V q) (k+1) (V q)) := by
  refine .step (.root _ _) ?_
  rw [inst, sub_nest]
  exact .refl _

theorem unfoldV (q : Tree) (t a : Term) :
    Red (V q ◇ t ◇ a) (a ◇ t ◇ q.atTerm a ◇ a) := by
  have substTree (s : Nat → Term) (x : Term) :
      sub s (q.atTerm x) = q.atTerm (sub s x) := by
    induction q <;> simp_all only [Tree.atTerm, sub]
  have cancel : sub (scons a var) (ren Nat.succ t) = t := by
    rw [sub_ren]
    exact sub_var _
  refine .step (.fn (.root _ _)) (.step (.root _ _) ?_)
  simp only [inst, sub, up, scons, cancel, substTree]
  exact .refl _

def unitTerm := lam (var 0)
def bit (b : Bool) := if b then unitTerm else C 0

theorem zero (q : Tree) (k : Nat) :
    Red (prog q k ◇ C 0) (bit (!q.strict)) := by
  have I (t : Term) : Red (unitTerm ◇ t) t := .step (.root _ _) (.refl _)
  have Z (t : Term) : Red (C 0 ◇ t) unitTerm := .step (.root _ _) (.refl _)
  have seed : Red (q.atTerm (C 0)) (bit q.strict) := by
    induction q with
    | leaf => exact .refl _
    | join l r hl hr =>
      refine (hl.app hr).trans ?_
      rw [Tree.strict]
      cases l.strict <;> cases r.strict
      · exact Z _
      · exact Z _
      · exact I _
      · exact I _
  refine ((share q k).app (.refl _)).trans ((unfoldV q _ _).trans ?_)
  refine (((church_apply 0 _ _).app (.refl _)).trans (seed.app (.refl _))).trans ?_
  cases q.strict
  · exact Z _
  · exact I _

def step (q : Tree) (f : Nat → Nat) (x : Nat) :=
  x ^ iter f x (q.eval x)

def rows (q : Tree) (n : Nat) : Nat → Nat → Nat
  | 0 => fun x => x ^ q.eval n
  | i+1 => step q (rows q n i)

def answer (q : Tree) : Nat → Nat → Nat
  | 0 => fun n => rows q n n n
  | k+1 => step q (answer q k)

theorem power {x y : Nat} (hx : 1 ≤ x) (hy : 1 ≤ y) : x ≤ x^y := by
  simpa only [Nat.pow_one] using Nat.pow_le_pow_right hx hy

theorem seed (q : Tree) (n : Nat) (hn : 1 ≤ n) :
    n ≤ q.eval n ∧ Red (q.atTerm (C n)) (C (q.eval n)) := by
  induction q with
  | leaf => exact ⟨Nat.le_refl _, .refl _⟩
  | join l r hl hr =>
    have a := Nat.le_trans hn hl.1
    have b := Nat.le_trans hn hr.1
    exact ⟨Nat.le_trans hr.1 (power b a),
      (hl.2.app hr.2).trans (church_pow _ _ a b)⟩

def Acts (t : Term) (f : Nat → Nat) : Prop :=
  ∀ n, 1 ≤ n → 1 ≤ f n ∧ Red (t ◇ C n) (C (f n))

theorem lift {t : Term} {f : Nat → Nat} (q : Tree) (h : Acts t f) :
    Acts (V q ◇ t) (step q f) := by
  intro n hn
  have hs := seed q n hn
  have run (k : Nat) : 1 ≤ iter f k (q.eval n) ∧
      Red (nest t k (C (q.eval n))) (C (iter f k (q.eval n))) := by
    induction k with
    | zero => exact ⟨Nat.le_trans hn hs.1, .refl _⟩
    | succ k ih =>
      have a := h _ ih.1
      exact ⟨a.1, ((Red.refl t).app ih.2).trans a.2⟩
  have a := run n
  have hred := ((Red.refl (C n ◇ t)).app hs.2).trans ((church_apply _ _ _).trans a.2)
  exact ⟨Nat.le_trans hn (power hn a.1),
    (unfoldV q t _).trans ((hred.app (.refl _)).trans (church_pow _ _ a.1 hn))⟩

theorem compile (q : Tree) (k : Nat) : Acts (prog q k) (answer q k) := by
  suffices h : Acts (nest (V q) (k+1) (V q)) (answer q k) by
    exact fun n hn => ⟨(h n hn).1, ((share q k).app (.refl _)).trans (h n hn).2⟩
  induction k with
  | succ k ih => exact lift q ih
  | zero =>
    intro n hn
    have hs := seed q n hn
    have a := Nat.le_trans hn hs.1
    have levels (i : Nat) : Acts (nest (V q) i (C (q.eval n))) (rows q n i) := by
      induction i with
      | zero => exact fun m hm => ⟨Nat.le_trans hm (power hm a), church_pow _ _ a hm⟩
      | succ i ih => exact lift q ih
    have r := levels n n hn
    have hred := ((Red.refl (C n ◇ V q)).app hs.2).trans (church_apply _ _ _)
    exact ⟨r.1, (unfoldV q _ _).trans ((hred.app (.refl _)).trans r.2)⟩

theorem numeral {t : Term} {n : Nat} (h : Red t (C n)) : Result t (C n) (5*n+6) := by
  have v (i : Nat) : Normal (var i) := by intro u hu; cases hu
  have l {b : Term} (hn : Normal b) : Normal (lam b) := by
    intro u hu
    cases hu with
    | lam r => exact hn _ r
  refine ⟨h, l (l (nestNorm rfl (v 1) (v 0) n)), ?_⟩
  simp only [C, size, nestBits]
  omega

theorem positive (q : Tree) (k n : Nat) (hn : 1 ≤ n) :
    Result (prog q k ◇ C n) (C (answer q k n)) (5*answer q k n+6) :=
  numeral (compile q k n hn).2

theorem numerical (q : Tree) (k n : Nat) (hq : q.strict = true) :
    ∃ z, Result (prog q k ◇ C n) (C z) (5*z+6) := by
  cases n with
  | zero =>
    have r := zero q k
    rw [hq] at r
    exact ⟨0, numeral r⟩
  | succ n => exact ⟨_, positive q k _ (by omega)⟩

theorem strict37 (n : Nat) :
    ∃ z, Result (prog pair 1 ◇ C n) (C z) (5*z+6) :=
  numerical pair 1 n rfl

#print axioms strict37
#print axioms examples
#print axioms lengths
#print axioms positive
#print axioms zero
end Period.Feedback
