import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s72 : all 22 2 2 (pf 22 18 2 (good 200 cert)) = true := by decide +kernel
theorem s73 : all 22 3 2 (pf 22 17 2 (good 200 cert)) = true := by decide +kernel
theorem s74 : all 22 4 2 (pf 22 16 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
