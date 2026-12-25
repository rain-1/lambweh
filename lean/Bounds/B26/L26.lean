import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s144 : all 23 2 2 (pf 23 18 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s145 : all 23 3 2 (pf 23 17 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s146 : all 23 4 2 (pf 23 16 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
