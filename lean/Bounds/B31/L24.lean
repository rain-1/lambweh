import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s1229 : all 28 2 2 (pf 28 23 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1230 : all 28 3 2 (pf 28 22 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s1231 : all 27 2 3 (pl (pf 28 21 2 (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound31
