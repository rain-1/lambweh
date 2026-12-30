import Triple
import Readout

/-! From the two binary strings to directed full normalization, exact
    readout and strict size comparisons for all normal reducts. -/
namespace Period
open Square BLC BLC.Term
local infixl:70 " ◇ " => Term.app

def copy50 := lam src
theorem inputs :
    Scan.enc src = "010001011010100000010101110000001110011101010110" ∧
    fvb src = 0 ∧ size src = 48 ∧
    Scan.enc copy50 = "00010001011010100000010101110000001110011101010110" ∧
    fvb copy50 = 0 ∧ size copy50 = 50 := by decide +kernel

theorem block404 : ∃ n, G 32768 2 ≤ n ∧ Conv src (block (x 3) n) := by
  apply launch
  intro t ht
  obtain ⟨b, hb, ge, call⟩ := growth 16384 t ht
  change 2 ≤ t ∧ t%2 = 0 at ht
  exact ⟨b, hb, Nat.le_trans (Growth.G_mono 32768 ht.1) ge, call⟩

/-- Both scores are exact recurrences in the same block length. -/
theorem record :
    ∃ n, G 32768 2 ≤ n ∧ Conv src (block (x 3) n) ∧
      Scores src (score n) ∧ Scores copy50 (score n + 2) := by
  obtain ⟨n, low, c⟩ := block404
  obtain ⟨v, h⟩ := readout c
  exact ⟨n, low, c, h.scores, h.wrap.scores⟩

theorem lower404 {v : Term} (hn : Normal v) (hr : Red src v) :
    G 32768 2 ≤ (Scan.enc v).length := by
  obtain ⟨n, ge, _, h, _⟩ := record
  rw [h.2 _ hr hn]
  exact Nat.le_trans ge (scoreLarge n)

theorem wins48 {v w : Term} (hv : Red src v) (nv : Normal v)
    (hw : Red p48 w ∨ Red pad w) (nw : Normal w) :
    (Scan.enc w).length < (Scan.enc v).length :=
  Nat.lt_of_lt_of_le (Bounds.witnesses nw hw) (lower404 nv hv)

theorem wins50 {v w : Term} (hv : Red copy50 v) (nv : Normal v)
    (hw : Red Triple.program w) (nw : Normal w) :
    (Scan.enc w).length < (Scan.enc v).length ∧
    Triple.J (Scan.enc w).length < (Scan.enc v).length := by
  obtain ⟨n, ge, _, _, h⟩ := record
  rw [h.2 _ hv nv]
  have low := Nat.le_trans ge (Nat.le_trans (scoreLarge n) (Nat.le_add_right _ 2))
  have p := Triple.witness nw hw
  exact ⟨Nat.lt_of_lt_of_le p.1 low, Nat.lt_of_lt_of_le p.2 low⟩

#print axioms inputs
#print axioms record
#print axioms lower404
#print axioms wins48
#print axioms wins50
end Period
