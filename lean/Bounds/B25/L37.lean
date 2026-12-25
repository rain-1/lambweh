import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s160 : all 23 18 1 (pf 23 2 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s162 : all 24 2 0 (pf 24 20 0 (good 200 cert)) = true := by decide +kernel
theorem s163 : all 24 3 0 (pf 24 19 0 (good 200 cert)) = true := by decide +kernel
theorem s164 : all 24 4 0 (pf 24 18 0 (good 200 cert)) = true := by decide +kernel
theorem s165 : all 24 5 0 (pf 24 17 0 (good 200 cert)) = true := by decide +kernel
theorem s166 : all 24 6 0 (pf 24 16 0 (good 200 cert)) = true := by decide +kernel
theorem s167 : all 24 7 0 (pf 24 15 0 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
