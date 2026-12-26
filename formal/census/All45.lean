import All44
import Supplement
import New1
import New3
import New5
import New7
import New9
import New11
import New13
import New15
import New17
import New19
import New21
import New23
import New25
import New27
import New29
import New31
import New33
import New35
import New37
import New39
import New41
import New43
import New45

namespace Scan.Next
def extra : Nat → String
  | 1 => more1
  | 3 => more3
  | 5 => more5
  | 7 => more7
  | 9 => more9
  | 11 => more11
  | 13 => more13
  | 15 => more15
  | 17 => more17
  | 19 => more19
  | 21 => more21
  | 23 => more23
  | 25 => more25
  | 27 => more27
  | 29 => more29
  | 31 => more31
  | 33 => more33
  | 35 => more35
  | 37 => more37
  | 39 => more39
  | 41 => more41
  | 43 => more43
  | 45 => more45
  | _ => ""

def deferred : List String := ["010001011000110100000010110011100010000110110", "010001011000110100000010111010010111011000110", "010001011001101000110000001110011100101101010", "010001011010001100000010111010010111011000110", "010001100110100001100000011110000101110101110", "010001101000010110000000011111001100111101010", "010001101000010110000001011000001001111011010", "010001101000010110000001110000111110011011010", "010001101000010110000001111000011110011101010", "010001101000010110000001111001111000111000110", "010001101000011000010110001110010111010000010", "010001101000011000010111001110011100011000110", "010001101000011000011100000011100111001111010", "010001101000011000011100000011110011100111010", "010001101000011000011100101011100011000001010", "010001101000011000011100111000000111001111010", "010001101000011001011000000001111100111101010", "010001101000011001100000011110000111100110110", "010001101000011001100000011110000111100111010", "010100011001101000011000000111100111010000010", "010100011010000110000001111001011011011100010"]
def frontier : List String := ["010001100110100001100000011110000101110101110", "010001101000010110000001111000011110011101010", "010001101000010110000001111001111000111000110", "010001101000011000010111001110011100011000110", "010001101000011000011100000011100111001111010", "010001101000011000011100000011110011100111010", "010001101000011000011100101011100011000001010", "010001101000011000011100111000000111001111010", "010001101000011001011000000001111100111101010", "010001101000011001100000011110000111100110110", "010001101000011001100000011110000111100111010"]
def lastProofs : String := include_str "cert/final.certs"

set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem even (n : Nat) (he : n % 2 = 0) : checked45 [] n "" := by
  have h : checked 0 "" := part0
  unfold checked at h
  unfold checked45
  cases e : loadDB "" with
  | none => simp [e] at h
  | some db => simp [adds,he]

theorem checks (n : Nat) (hn : n ≤ 45) :
    ∃ xs : List String, (∀ x ∈ xs, x ∈ deferred) ∧ checked45 xs n (extra n) := by
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss1, by decide +kernel, add1⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss3, by decide +kernel, add3⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss5, by decide +kernel, add5⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss7, by decide +kernel, add7⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss9, by decide +kernel, add9⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss11, by decide +kernel, add11⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss13, by decide +kernel, add13⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss15, by decide +kernel, add15⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss17, by decide +kernel, add17⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss19, by decide +kernel, add19⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss21, by decide +kernel, add21⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss23, by decide +kernel, add23⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss25, by decide +kernel, add25⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss27, by decide +kernel, add27⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss29, by decide +kernel, add29⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss31, by decide +kernel, add31⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss33, by decide +kernel, add33⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss35, by decide +kernel, add35⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss37, by decide +kernel, add37⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss39, by decide +kernel, add39⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss41, by decide +kernel, add41⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss43, by decide +kernel, add43⟩
  rcases n with _|n
  · exact ⟨[], by simp, even _ (by decide +kernel)⟩
  rcases n with _|n
  · exact ⟨miss45, by decide +kernel, add45⟩
  omega

theorem lastCheck : verifyExtra deferred frontier lastProofs := by native_decide

def classify45 := finish deferred archive extra lastProofs

theorem exceptions (t : BLC.Term) (hc : BLC.fvb t = 0) (hb : (enc t).length ≤ 45) :
    classify45 (enc t) = none ↔ t = mystery ∨ enc t ∈ frontier :=
  finish_complete (by decide +kernel) allParts checks lastCheck t hc hb

theorem exact45 (t : BLC.Term) (hc : BLC.fvb t = 0) (hb : (enc t).length = 45) :
    classify45 (enc t) = none ↔ enc t ∈ frontier := by
  have ne : t ≠ mystery := by
    intro e
    rw [e,enc_size,input.1] at hb
    contradiction
  simpa [ne] using exceptions t hc (by omega)

theorem sound45 {s : String} {b : Bool} (h : classify45 s = some b) : Claim s b :=
  finish_sound h

theorem panel_included : ∀ p ∈ panel, p.1 ∈ frontier := by decide +kernel

#print axioms sound45
#print axioms exact45
end Scan.Next
