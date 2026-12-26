import All45
import Bottom
import Interval
import Letter
import ReturnData
import CutData

/-! The second supplement is deliberately independent of the old packet folds. -/
namespace Scan.Next.Eight
open BLC

set_option maxHeartbeats 0
set_option maxRecDepth 8192

def negative := [Returns.src2, Bottom.src, Interval.src, Letter.src, Returns.src10, Returns.src11]
def positive := [Cut.src5,Cut.src6]
def remaining := panel.map Prod.fst

private theorem bindSource {s : String} {x : Limb.Trap.Term} {b : Bool}
    (p : (readClosed s).map castTerm = some x ∧ s.length = 45)
    (q : b = true ↔ Limb.Trap.HasNormalForm x) : Claim s b := by
  obtain ⟨t,eq,h⟩ := Option.map_eq_some_iff.mp p.1
  obtain ⟨hc,he⟩ := exactInput eq
  have n := p.2
  rw [← he,enc_size] at n
  exact ⟨t,he,hc,Nat.le_of_eq n,by rw [bridge,h]; exact q⟩

private theorem neg {s : String} {x : Limb.Trap.Term} (hn : ¬ Limb.Trap.HasNormalForm x)
    (p : (readClosed s).map castTerm = some x ∧ s.length = 45) : Claim s false :=
  bindSource p (by simp [hn])
private theorem pos {s : String} {x : Limb.Trap.Term} (hn : Limb.Trap.HasNormalForm x)
    (p : (readClosed s).map castTerm = some x ∧ s.length = 45) : Claim s true :=
  bindSource p (by simp [hn])

def negGate (s : String) :=
  (s = Returns.src2 → Returns.ready Returns.fanDB) ∧
  (s = Bottom.src → Bottom.ready Bottom.db) ∧
  (s = Returns.src10 → Returns.ready Returns.concrete) ∧
  (s = Returns.src11 → Returns.ready Returns.abstractDB)
def posGate (s : String) :=
  (s = Cut.src5 → Cut.replay false Cut.data5 = true) ∧
  (s = Cut.src6 → Cut.replay true Cut.data6 = true)
instance (s) : Decidable (negGate s) := by unfold negGate; infer_instance
instance (s) : Decidable (posGate s) := by unfold posGate; infer_instance

theorem negative_ok (s) (v : negGate s) (h : s ∈ negative) : Claim s false := by
  simp only [negative,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact neg (Returns.sound Returns.fanDB (v.1 rfl)) (by decide +kernel)
  · exact neg (Bottom.sound Bottom.db (v.2.1 rfl).1 (v.2.1 rfl).2.1 (v.2.1 rfl).2.2) (by decide +kernel)
  · exact neg Interval.divergent (by decide +kernel)
  · exact neg Letter.divergent (by decide +kernel)
  · exact neg (Returns.sound Returns.concrete (v.2.2.1 rfl)) (by decide +kernel)
  · exact neg (Returns.sound Returns.abstractDB (v.2.2.2 rfl)) (by decide +kernel)

theorem positive_ok (s) (v : posGate s) (h : s ∈ positive) : Claim s true := by
  simp only [positive,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl
  · exact pos (Cut.replaySound false Cut.data5 (v.1 rfl)) (by decide +kernel)
  · exact pos (Cut.replaySound true Cut.data6 (v.2 rfl)) (by decide +kernel)

def classify (s : String) : Option Bool :=
  if s ∈ negative then (if negGate s then some false else none)
  else if s ∈ positive then (if posGate s then some true else none)
  else classify45 s

theorem sound {s : String} {b : Bool} (h : classify s = some b) : Claim s b := by
  unfold classify at h
  split at h
  · rename_i m
    split at h
    · rename_i v
      cases h
      exact negative_ok _ v m
    · contradiction
  split at h
  · rename_i m
    split at h
    · rename_i v
      cases h
      exact positive_ok _ v m
    · contradiction
  exact sound45 h

theorem partition : frontier.filter (fun s => decide (s ∉ negative ∧ s ∉ positive)) = remaining ∧
    negative.length = 6 ∧ positive.length = 2 ∧ remaining.length = 3 ∧
    (negative ++ positive ++ remaining).Nodup ∧
    (∀ s ∈ negative ++ positive, s ∈ frontier) := by decide +kernel

theorem leftover (s : String) :
    s ∈ remaining ↔ s ∈ frontier ∧ s ∉ negative ∧ s ∉ positive := by
  rw [← partition.1]
  simp only [List.mem_filter,decide_eq_true_eq]

theorem accepted (s) : negGate s ∧ posGate s :=
  ⟨⟨fun _ => Returns.check2,fun _ => Bottom.checked,
    fun _ => Returns.check10,fun _ => Returns.check11⟩,
   ⟨fun _ => Cut.check5,fun _ => Cut.check6⟩⟩

theorem all (t : BLC.Term) (hc : fvb t = 0) (hb : (enc t).length ≤ 45) :
    classify (enc t) = none ↔ t = mystery ∨ enc t ∈ remaining := by
  have h := exceptions t hc hb
  have old : t = mystery → enc t ∉ negative ∧ enc t ∉ positive := by
    intro e
    subst t
    decide +kernel
  rw [leftover]
  unfold classify
  rw [ite_eq_left (accepted _).1,ite_eq_left (accepted _).2]
  split <;> try split
  all_goals grind

theorem exact45 (t : BLC.Term) (hc : fvb t = 0) (hb : (enc t).length = 45) :
    classify (enc t) = none ↔ enc t ∈ remaining := by
  have ne : t ≠ mystery := by
    intro e
    rw [e,enc_size,input.1] at hb
    contradiction
  simpa [ne] using all t hc (by omega)

#print axioms negative_ok
#print axioms positive_ok
#print axioms sound
#print axioms exact45
end Scan.Next.Eight
