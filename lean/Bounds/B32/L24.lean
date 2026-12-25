import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s2252 : all 29 2 2 (pf 29 24 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s2253 : all 29 3 2 (pf 29 23 2 (pl (good 500 cert))) = true := by decide +kernel
theorem s2254 : all 28 2 3 (pl (pf 29 22 2 (pl (good 500 cert)))) = true := by decide +kernel
end BLC.Bound32
