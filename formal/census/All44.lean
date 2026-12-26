import Binary
import Part0
import Part1
import Part2
import Part3
import Part4
import Part5
import Part6
import Part7
import Part8
import Part9
import Part10
import Part11
import Part12
import Part13
import Part14
import Part15
import Part16
import Part17
import Part18
import Part19
import Part20
import Part21
import Part22
import Part23
import Part24
import Part25
import Part26
import Part27
import Part28
import Part29
import Part30
import Part31
import Part32
import Part33
import Part34
import Part35
import Part36
import Part37
import Part38
import Part39
import Part40
import Part41
import Part42
import Part43
import Part44

namespace Scan
def archive : Nat → String
  | 0 => data0
  | 1 => data1
  | 2 => data2
  | 3 => data3
  | 4 => data4
  | 5 => data5
  | 6 => data6
  | 7 => data7
  | 8 => data8
  | 9 => data9
  | 10 => data10
  | 11 => data11
  | 12 => data12
  | 13 => data13
  | 14 => data14
  | 15 => data15
  | 16 => data16
  | 17 => data17
  | 18 => data18
  | 19 => data19
  | 20 => data20
  | 21 => data21
  | 22 => data22
  | 23 => data23
  | 24 => data24
  | 25 => data25
  | 26 => data26
  | 27 => data27
  | 28 => data28
  | 29 => data29
  | 30 => data30
  | 31 => data31
  | 32 => data32
  | 33 => data33
  | 34 => data34
  | 35 => data35
  | 36 => data36
  | 37 => data37
  | 38 => data38
  | 39 => data39
  | 40 => data40
  | 41 => data41
  | 42 => data42
  | 43 => data43
  | 44 => data44
  | _ => ""

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem allParts (n : Nat) (hn : n ≤ 44) : checked n (archive n) = true := by
  rcases n with _|n
  · exact part0
  rcases n with _|n
  · exact part1
  rcases n with _|n
  · exact part2
  rcases n with _|n
  · exact part3
  rcases n with _|n
  · exact part4
  rcases n with _|n
  · exact part5
  rcases n with _|n
  · exact part6
  rcases n with _|n
  · exact part7
  rcases n with _|n
  · exact part8
  rcases n with _|n
  · exact part9
  rcases n with _|n
  · exact part10
  rcases n with _|n
  · exact part11
  rcases n with _|n
  · exact part12
  rcases n with _|n
  · exact part13
  rcases n with _|n
  · exact part14
  rcases n with _|n
  · exact part15
  rcases n with _|n
  · exact part16
  rcases n with _|n
  · exact part17
  rcases n with _|n
  · exact part18
  rcases n with _|n
  · exact part19
  rcases n with _|n
  · exact part20
  rcases n with _|n
  · exact part21
  rcases n with _|n
  · exact part22
  rcases n with _|n
  · exact part23
  rcases n with _|n
  · exact part24
  rcases n with _|n
  · exact part25
  rcases n with _|n
  · exact part26
  rcases n with _|n
  · exact part27
  rcases n with _|n
  · exact part28
  rcases n with _|n
  · exact part29
  rcases n with _|n
  · exact part30
  rcases n with _|n
  · exact part31
  rcases n with _|n
  · exact part32
  rcases n with _|n
  · exact part33
  rcases n with _|n
  · exact part34
  rcases n with _|n
  · exact part35
  rcases n with _|n
  · exact part36
  rcases n with _|n
  · exact part37
  rcases n with _|n
  · exact part38
  rcases n with _|n
  · exact part39
  rcases n with _|n
  · exact part40
  rcases n with _|n
  · exact part41
  rcases n with _|n
  · exact part42
  rcases n with _|n
  · exact part43
  rcases n with _|n
  · exact part44
  omega

theorem classification (t : BLC.Term) (hc : BLC.fvb t = 0)
    (hb : BLC.size t ≤ 44) (hne : t ≠ mystery) :
    ∃ b, answer (portfolio archive) t = some b ∧ (b = true ↔ BLC.WN t) :=
  certified archive allParts t hc hb hne

def classify := binary (portfolio archive)

theorem only_exception (t : BLC.Term) (hc : BLC.fvb t = 0) (hb : (enc t).length ≤ 44) :
    classify (enc t) = none ↔ t = mystery :=
  bit_complete archive allParts t hc hb

theorem correct {s : String} {b : Bool} (h : classify s = some b) :
    ∃ t, enc t = s ∧ BLC.fvb t = 0 ∧ BLC.size t ≤ 44 ∧ t ≠ mystery ∧ (b = true ↔ BLC.WN t) :=
  bit_sound h

#print axioms correct
#print axioms only_exception
#print axioms classification
end Scan
