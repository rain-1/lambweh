import Delta

namespace Scan.Next
open BLC

/-- The three full questions from the independent exploratory search. -/
def panel : List (String × Nat) := [
  ("010001100110100001100000011110000101110101110", 26),
  ("010001101000010110000001111001111000111000110", 217),
  ("010001101000011001011000000001111100111101010", 16)]

def seen (s : String) (n : Nat) : Bool :=
  match readClosed s with
  | none => false
  | some t => decide (size t = 45) &&
    ((Lambweh.decideHead n (castTerm t)).map Subtype.val == some n)

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
theorem seen_panel : panel.all (fun p => seen p.1 p.2) := by decide +kernel

theorem heads {s : String} {n : Nat} (h : (s,n) ∈ panel) :
    ∃ t, enc t = s ∧ fvb t = 0 ∧ size t = 45 ∧ Lambweh.Halts (castTerm t) n := by
  have d : seen s n := List.all_eq_true.mp seen_panel _ h
  cases e : readClosed s with
  | none => simp [seen,e] at d
  | some t =>
    obtain ⟨hc,he⟩ := exactInput e
    simp only [seen,e,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at d
    obtain ⟨⟨_,p⟩,_,eq⟩ := Option.map_eq_some_iff.mp d.2
    exact ⟨t,he,hc,d.1,eq ▸ p⟩

#print axioms heads
end Scan.Next
