import Bridge
import Coverage
import Head

namespace Scan
open BLC BLC.Term
def mystery : Term :=
  app (lam (app (var 0) (var 0)))
      (lam (app (var 0)
        (app (var 0)
          (lam (app (var 1)
            (lam (lam (app (var 2) (app (var 1) (var 0))))))))))

theorem input : size mystery = 44 ∧ fvb mystery = 0 ∧
    enc mystery = "01000110100001100110000111000000111100111010" := by decide +kernel

set_option maxRecDepth 8192 in
theorem head16 : Lambweh.Halts (castTerm mystery) 16 := by
  have h : (Lambweh.decideHead 16 (castTerm mystery)).map Subtype.val = some 16 := by
    decide +kernel
  obtain ⟨⟨_,p⟩,_,e⟩ := Option.map_eq_some_iff.mp h
  exact e ▸ p

theorem through44 (q : Nat → Oracle) (checks : ∀ n ≤ 44, covered (q n) mystery 44 n = true)
    (t : Term) (hc : fvb t = 0) (hb : size t ≤ 44) (hne : t ≠ mystery) :
    ∃ b, answer q t = some b ∧ (b = true ↔ WN t) := by
  obtain ⟨b,h⟩ := Option.isSome_iff_exists.mp (census q mystery 44 input.1 checks t (by omega) hne)
  exact ⟨b,h,sound q h⟩

#print axioms head16
#print axioms through44
end Scan
