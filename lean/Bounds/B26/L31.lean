import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s164 : all 24 4 1 (pf 24 18 1 (good 200 cert)) = true := by decide +kernel
theorem s165 : all 24 5 1 (pf 24 17 1 (good 200 cert)) = true := by decide +kernel
theorem s166 : all 24 6 1 (pf 24 16 1 (good 200 cert)) = true := by decide +kernel
theorem s167 : all 24 7 1 (pf 24 15 1 (good 200 cert)) = true := by decide +kernel
theorem s168 : all 24 8 1 (pf 24 14 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
