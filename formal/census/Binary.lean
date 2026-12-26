import Packets
import Codec

namespace Scan
open BLC

/-- Only supported closed encodings can receive an answer. -/
def binary (q : Nat → Oracle) (s : String) : Option Bool := do
  let t ← readClosed s
  if size t ≤ 44 ∧ t ≠ mystery then answer q t else none

theorem bit_sound {q s b} (h : binary q s = some b) :
    ∃ t, enc t = s ∧ fvb t = 0 ∧ size t ≤ 44 ∧ t ≠ mystery ∧ (b = true ↔ WN t) := by
  cases e : readClosed s with
  | none => simp [binary, e] at h
  | some t =>
    obtain ⟨hc,he⟩ := exactInput e
    by_cases ok : size t ≤ 44 ∧ t ≠ mystery
    · simp [binary,e,ok] at h
      exact ⟨_,he,hc,ok.1,ok.2,sound q h⟩
    · simp [binary,e,ok] at h

theorem bit_complete (s : Nat → String) (checks : ∀ n ≤ 44, checked n (s n) = true)
    (t : Term) (hc : fvb t = 0) (hb : (enc t).length ≤ 44) :
    binary (portfolio s) (enc t) = none ↔ t = mystery := by
  rw [enc_size] at hb
  by_cases e : t = mystery
  · simp [binary, e, roundTrip input.2.1]
  · obtain ⟨b,h,_⟩ := certified s checks t hc hb e
    simp [binary, roundTrip hc, hb, e, h]

#print axioms bit_complete
#print axioms bit_sound
end Scan
