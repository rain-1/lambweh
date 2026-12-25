import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s142 : all 22 16 2 (pf 22 2 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s144 : all 23 2 1 (pf 23 18 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s145 : all 23 3 1 (pf 23 17 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
