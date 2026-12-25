import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s1149 : all 28 2 2 (pf 28 24 2 (good 500 cert)) = true := by decide +kernel
theorem s1150 : all 28 3 2 (pf 28 23 2 (good 500 cert)) = true := by decide +kernel
theorem s1151 : all 27 2 3 (pl (pf 28 22 2 (good 500 cert))) = true := by decide +kernel
end BLC.Bound32
