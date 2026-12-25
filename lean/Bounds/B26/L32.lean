import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s169 : all 24 9 1 (pf 24 13 1 (good 200 cert)) = true := by decide +kernel
theorem s170 : all 24 10 1 (pf 24 12 1 (good 200 cert)) = true := by decide +kernel
theorem s171 : all 24 11 1 (pf 24 11 1 (good 200 cert)) = true := by decide +kernel
theorem s172 : all 24 12 1 (pf 24 10 1 (good 200 cert)) = true := by decide +kernel
theorem s173 : all 24 13 1 (pf 24 9 1 (good 200 cert)) = true := by decide +kernel
theorem s174 : all 24 14 1 (pf 24 8 1 (good 200 cert)) = true := by decide +kernel
theorem s175 : all 24 15 1 (pf 24 7 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
