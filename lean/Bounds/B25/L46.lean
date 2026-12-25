import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s207 : all 24 9 1 (pf 24 12 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s208 : all 24 10 1 (pf 24 11 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s209 : all 24 11 1 (pf 24 10 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s210 : all 24 12 1 (pf 24 9 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s211 : all 24 13 1 (pf 24 8 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s212 : all 24 14 1 (pf 24 7 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s213 : all 24 15 1 (pf 24 6 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
