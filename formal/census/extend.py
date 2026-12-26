"""Generate one Lean module per odd length. The optional exceptions are explicit lists."""
from pathlib import Path
import json

ODD = range(1, 46, 2)


def emit():
    all_keys = []
    for n in ODD:
        missing = Path(f"cert/{n}.open")
        keys = missing.read_text().split()
        if not all(len(k) == 45 and not set(k) - set("01") for k in keys):
            raise ValueError(keys)
        all_keys.extend(keys)
        Path(f"New{n}.lean").write_text(f"""import Delta

namespace Scan.Next
def more{n} : String := include_str "cert/{n}.certs"
def miss{n} : List String := {json.dumps(keys)}

set_option maxHeartbeats 0 in
theorem add{n} : checked45 miss{n} {n} more{n} = true := by native_decide
end Scan.Next
""")
    if len(all_keys) != len(set(all_keys)):
        raise ValueError("duplicate exception")
    imports = "\n".join(f"import New{n}" for n in ODD)
    records = "\n".join(f"  | {n} => more{n}" for n in ODD)
    checks = []
    for n in range(46):
        checks.append("  rcases n with _|n")
        if n % 2:
            checks.append(f"  · exact ⟨miss{n}, by decide +kernel, add{n}⟩")
        else:
            checks.append("  · exact ⟨[], by simp, even _ (by decide +kernel)⟩")
    proof = "\n".join(checks)
    final = Path("cert/final.bits").read_text().split()
    if final != sorted(set(final)) or not set(final) <= set(all_keys):
        raise ValueError("invalid final list")
    Path("All45.lean").write_text(f"""import All44
import Supplement
{imports}

namespace Scan.Next
def extra : Nat → String
{records}
  | _ => ""

def deferred : List String := {json.dumps(sorted(all_keys))}
def frontier : List String := {json.dumps(final)}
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
{proof}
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

theorem sound45 {{s : String}} {{b : Bool}} (h : classify45 s = some b) : Claim s b :=
  finish_sound h

theorem panel_included : ∀ p ∈ panel, p.1 ∈ frontier := by decide +kernel

#print axioms sound45
#print axioms exact45
end Scan.Next
""")
    Path("Bind45.lean").write_text(
        "import All45\nopen Scan.Next\n" +
        "".join(f'#guard more{n} == (include_str "cert/{n}.certs")\n'
                f'#guard miss{n} == (((include_str "cert/{n}.open").splitOn "\\n").filter (· != ""))\n'
                for n in ODD) +
        '#guard lastProofs == (include_str "cert/final.certs")\n'
        '#guard frontier == (((include_str "cert/final.bits").splitOn "\\n").filter (· != ""))\n'
    )


if __name__ == "__main__":
    emit()
