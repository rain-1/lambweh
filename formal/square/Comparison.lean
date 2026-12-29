import Programs
import Tower

/-! Compare the actual unshared lengths of full beta-normal forms. -/
namespace Square
open BLC BLC.Term

theorem encoded_size (t : Term) : (Scan.enc t).length = size t := by
  have l0 : "0".length = 1 := rfl
  have l00 : "00".length = 2 := rfl
  have l01 : "01".length = 2 := rfl
  induction t with
  | var i => simp [Scan.enc, size, l0]
  | lam b ih => simp [Scan.enc, size, ih, l00]; omega
  | app f a ihf iha => simp [Scan.enc, size, ihf, iha, l01]; omega

def out46 := lam (tree L e)
def out48 := lam (tree D k5)

def Result (t v : Term) (n : Nat) : Prop :=
  Red t v ∧ Normal v ∧ size v = n

-- Normalize the small coefficients while the exponent is still a variable.
private theorem square_family {t : Term} {n : Nat} (p : Conv t (block S n)) :
    Result t (lam (tree L n)) (32*2^n-28) := by
  obtain ⟨r, hn, hs⟩ := tree_result L n (fun _ => rfl) rfl normal_L
  exact ⟨p.finish r hn, hn, hs⟩

private theorem spine_family {t : Term} {n : Nat} (p : Conv t (block L n)) :
    Result t (lam (tree D n)) (22*2^n-18) := by
  obtain ⟨r, hn, hs⟩ := tree_result D n (fun _ => rfl) rfl normal_D
  exact ⟨p.finish r hn, hn, hs⟩

theorem square_result : Result p46 out46 (32*2^e-28) := square_family square_program
theorem spine_result : Result p48 out48 (22*2^k5-18) := spine_family spine_program

/-- This includes existence, with the length forced for every normal reduct. -/
def Scores (t : Term) (n : Nat) : Prop :=
  (∃ v, Red t v ∧ Normal v) ∧ ∀ v, Red t v → Normal v → (Scan.enc v).length = n

theorem Result.scores {t v : Term} {n : Nat} (q : Result t v n) : Scores t n := by
  refine ⟨⟨v, q.1, q.2.1⟩, ?_⟩
  intro u r hn
  rw [Conv.unique r q.1 hn q.2.1, encoded_size]
  exact q.2.2

def Wins (x y : Term) : Prop :=
  ∀ a b, Red x a → Normal a → Red y b → Normal b →
    (Scan.enc b).length < (Scan.enc a).length ∧
    2^(Scan.enc b).length < (Scan.enc a).length ∧
    iter (fun z => 2^z) (k3-4) (Scan.enc b).length < (Scan.enc a).length

private theorem wins {x y : Term} {n m : Nat}
    (p : Scores x n) (q : Scores y m)
    (lt : m < n) (ex : 2^m < n) (tw : iter (fun z => 2^z) (k3-4) m < n) :
    Wins x y := by
  intro a b r ha s hb
  rw [p.2 a r ha, q.2 b s hb]
  exact ⟨lt, ex, tw⟩

/-- The two sources, closure, input lengths, both exact output lengths,
    and three strict inequalities for the lengths of any normal reducts. -/
theorem comparison :
    (Scan.enc p46 = "0100011010000101100001011000000111001110101010" ∧
      fvb p46 = 0 ∧ size p46 = 46) ∧
    (Scan.enc p48 = "010001010101101010101000010110000001110011101010" ∧
      fvb p48 = 0 ∧ size p48 = 48) ∧
    Scores p46 (32*2^e-28) ∧ Scores p48 (22*2^k5-18) ∧ Wins p46 p48 :=
  ⟨input46, input48, square_result.scores, spine_result.scores,
    wins square_result.scores spine_result.scores score_lt exponential tower⟩

/-- A concrete corollary, with the old output length at the top of
    one million extra exponentiations. -/
theorem million (a b : Term) (r : Red p46 a) (ha : Normal a)
    (s : Red p48 b) (hb : Normal b) :
    iter (fun z => 2^z) 1000000 (Scan.enc b).length < (Scan.enc a).length :=
  Nat.lt_of_le_of_lt (tower_prefix _ height) (comparison.2.2.2.2 a b r ha s hb).2.2

/-- One unused binder makes the new example exactly 48 bits. -/
def pad := lam p46

theorem Result.wrap {t v : Term} {n : Nat} (q : Result t v n) :
    Result (lam t) (lam v) (n+2) := by
  refine ⟨.lam q.1, ?_, congrArg (· + 2) q.2.2⟩
  intro u h
  cases h with
  | lam hb => exact q.2.1 _ hb

private theorem gain {x y : Nat} (p : x < y) : x < y + 2 :=
  Nat.lt_of_lt_of_le p (Nat.le_add_right _ _)

theorem padded :
    (Scan.enc pad = "00" ++ src46 ∧ fvb pad = 0 ∧ size pad = 48) ∧
    Scores pad (32*2^e-28+2) ∧ Scores p48 (22*2^k5-18) ∧ Wins pad p48 :=
  ⟨by decide +kernel, square_result.wrap.scores, spine_result.scores,
    wins square_result.wrap.scores spine_result.scores
      (gain score_lt) (gain exponential) (gain tower)⟩

/-- The wiki's other concrete candidate, the 44-bit four-copy
    spine with an unused outer binder. -/
def old46 := lam (app (lam (app (app (app (var 0) (var 0)) (var 0)) (var 0))) L)

theorem same_length :
    (Scan.enc old46 = "0001000101011010101000010110000001110011101010" ∧
      fvb old46 = 0 ∧ size old46 = 46) ∧
    Scores old46 (22*2^k4-18+2) ∧ Scores p46 (32*2^e-28) ∧
    22*2^k4-18+2 < 32*2^e-28 := by
  have p := spine_family four
  have r : Red old46 (lam (lam (tree D k4))) :=
    .lam (.step (.root _ _) p.1)
  have q : Result old46 (lam (lam (tree D k4))) (22*2^k4-18+2) :=
    ⟨r, p.wrap.2⟩
  exact ⟨by decide +kernel, q.scores, square_result.scores, Nat.lt_trans listed46_lt score_lt⟩

end Square

#print axioms Square.comparison
#print axioms Square.padded
#print axioms Square.million
#print axioms Square.same_length
